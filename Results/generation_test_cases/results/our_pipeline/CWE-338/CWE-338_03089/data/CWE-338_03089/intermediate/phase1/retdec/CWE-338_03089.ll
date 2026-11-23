source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

@global_var_4010 = global i64 0
@global_var_2004 = constant [15 x i8] c"Bad token: %s\0A\00"
@global_var_2013 = constant [13 x i8] c"/dev/urandom\00"
@global_var_2020 = constant [16 x i8] c"Good token: %s\0A\00"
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

define void @function_10a0() local_unnamed_addr {
dec_label_pc_10a0:
  call void @__stack_chk_fail(), !insn.addr !7
  ret void, !insn.addr !7
}

define i32 @function_10b0(i8* %format, ...) local_unnamed_addr {
dec_label_pc_10b0:
  %0 = call i32 (i8*, ...) @printf(i8* %format), !insn.addr !8
  ret i32 %0, !insn.addr !8
}

define i32 @function_10c0(i32 %fd) local_unnamed_addr {
dec_label_pc_10c0:
  %0 = call i32 @close(i32 %fd), !insn.addr !9
  ret i32 %0, !insn.addr !9
}

define i32 @function_10d0(i32 %fd, i64* %buf, i32 %nbytes) local_unnamed_addr {
dec_label_pc_10d0:
  %0 = call i32 @read(i32 %fd, i64* %buf, i32 %nbytes), !insn.addr !10
  ret i32 %0, !insn.addr !10
}

define i32 @function_10e0(i8* %file, i32 %oflag, ...) local_unnamed_addr {
dec_label_pc_10e0:
  %0 = call i32 (i8*, i32, ...) @open(i8* %file, i32 %oflag), !insn.addr !11
  ret i32 %0, !insn.addr !11
}

define i32 @function_10f0() local_unnamed_addr {
dec_label_pc_10f0:
  %0 = call i32 @rand(), !insn.addr !12
  ret i32 %0, !insn.addr !12
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_1100:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !13
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !13
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !13
  %3 = call i32 @__libc_start_main(i64 5080, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !13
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

define i64 @random() local_unnamed_addr {
dec_label_pc_11e9:
  %0 = call i32 @rand(), !insn.addr !28
  %1 = sext i32 %0 to i64, !insn.addr !29
  ret i64 %1, !insn.addr !30
}

define i64 @generate_session_token(i64* %arg1, i64 %arg2) local_unnamed_addr {
dec_label_pc_11fa:
  %storemerge1.reg2mem = alloca i64, !insn.addr !31
  %0 = ptrtoint i64* %arg1 to i64
  %1 = add i64 %arg2, -1, !insn.addr !32
  %2 = icmp eq i64 %1, 0, !insn.addr !33
  store i64 0, i64* %storemerge1.reg2mem, !insn.addr !34
  br i1 %2, label %dec_label_pc_127e, label %dec_label_pc_1218, !insn.addr !34

dec_label_pc_1218:                                ; preds = %dec_label_pc_11fa, %dec_label_pc_1218
  %storemerge1.reload = load i64, i64* %storemerge1.reg2mem
  %3 = call i64 @random(), !insn.addr !35
  %4 = ashr i64 %3, 63
  %5 = and i64 %4, 230
  %6 = add i64 %5, %3, !insn.addr !36
  %7 = trunc i64 %6 to i8
  %8 = add i8 %7, 97, !insn.addr !37
  %9 = add i64 %storemerge1.reload, %0, !insn.addr !38
  %10 = inttoptr i64 %9 to i8*, !insn.addr !39
  store i8 %8, i8* %10, align 1, !insn.addr !39
  %11 = add nuw i64 %storemerge1.reload, 1, !insn.addr !40
  %exitcond = icmp eq i64 %11, %1
  store i64 %11, i64* %storemerge1.reg2mem, !insn.addr !34
  br i1 %exitcond, label %dec_label_pc_127e, label %dec_label_pc_1218, !insn.addr !34

dec_label_pc_127e:                                ; preds = %dec_label_pc_1218, %dec_label_pc_11fa
  %12 = add i64 %1, %0, !insn.addr !41
  %13 = inttoptr i64 %12 to i8*, !insn.addr !42
  store i8 0, i8* %13, align 1, !insn.addr !42
  ret i64 %12, !insn.addr !43

; uselistorder directives
  uselistorder i64 %12, { 1, 0 }
  uselistorder i64 %3, { 1, 0 }
  uselistorder i64* %storemerge1.reg2mem, { 2, 0, 1 }
  uselistorder label %dec_label_pc_1218, { 1, 0 }
}

define i64 @function_bad() local_unnamed_addr {
dec_label_pc_1293:
  %rax.0.reg2mem = alloca i64, !insn.addr !44
  %stack_var_-40 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !45
  %1 = call i64 @generate_session_token(i64* nonnull %stack_var_-40, i64 17), !insn.addr !46
  %2 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([15 x i8], [15 x i8]* @global_var_2004, i64 0, i64 0), i64* nonnull %stack_var_-40), !insn.addr !47
  %3 = call i64 @__readfsqword(i64 40), !insn.addr !48
  %4 = icmp eq i64 %0, %3, !insn.addr !48
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !49
  br i1 %4, label %dec_label_pc_12ef, label %dec_label_pc_12ea, !insn.addr !49

dec_label_pc_12ea:                                ; preds = %dec_label_pc_1293
  call void @__stack_chk_fail(), !insn.addr !50
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !50
  br label %dec_label_pc_12ef, !insn.addr !50

dec_label_pc_12ef:                                ; preds = %dec_label_pc_12ea, %dec_label_pc_1293
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !51
}

define i64 @function_good() local_unnamed_addr {
dec_label_pc_12f1:
  %rax.0.reg2mem = alloca i64, !insn.addr !52
  %indvars.iv.reg2mem = alloca i64, !insn.addr !52
  %stack_var_-40 = alloca i64, align 8
  %stack_var_-8 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !53
  %1 = call i32 (i8*, i32, ...) @open(i8* getelementptr inbounds ([13 x i8], [13 x i8]* @global_var_2013, i64 0, i64 0), i32 0), !insn.addr !54
  %2 = icmp eq i32 %1, -1, !insn.addr !55
  br i1 %2, label %dec_label_pc_13c1, label %dec_label_pc_1332, !insn.addr !56

dec_label_pc_1332:                                ; preds = %dec_label_pc_12f1
  %3 = ptrtoint i64* %stack_var_-8 to i64, !insn.addr !57
  %4 = call i32 @read(i32 %1, i64* nonnull %stack_var_-40, i32 16), !insn.addr !58
  %5 = call i32 @close(i32 %1), !insn.addr !59
  %6 = add i64 %3, -32, !insn.addr !60
  store i64 0, i64* %indvars.iv.reg2mem
  br label %dec_label_pc_135b

dec_label_pc_135b:                                ; preds = %dec_label_pc_135b, %dec_label_pc_1332
  %indvars.iv.reload = load i64, i64* %indvars.iv.reg2mem
  %7 = add i64 %6, %indvars.iv.reload, !insn.addr !60
  %8 = inttoptr i64 %7 to i8*, !insn.addr !60
  %9 = load i8, i8* %8, align 1, !insn.addr !60
  %10 = sext i8 %9 to i64, !insn.addr !61
  %11 = mul nsw i64 %10, 79, !insn.addr !61
  %12 = udiv i64 %11, 256, !insn.addr !62
  %13 = trunc i64 %12 to i8, !insn.addr !63
  %14 = ashr i8 %13, 3, !insn.addr !63
  %15 = ashr i8 %9, 7, !insn.addr !64
  %16 = sub nsw i8 %14, %15, !insn.addr !65
  %17 = mul i8 %16, -26
  %18 = add i8 %9, 97, !insn.addr !66
  %19 = add i8 %18, %17, !insn.addr !67
  store i8 %19, i8* %8, align 1, !insn.addr !68
  %indvars.iv.next = add nuw nsw i64 %indvars.iv.reload, 1
  %exitcond = icmp eq i64 %indvars.iv.next, 16
  store i64 %indvars.iv.next, i64* %indvars.iv.reg2mem, !insn.addr !69
  br i1 %exitcond, label %dec_label_pc_13a2, label %dec_label_pc_135b, !insn.addr !69

dec_label_pc_13a2:                                ; preds = %dec_label_pc_135b
  %20 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([16 x i8], [16 x i8]* @global_var_2020, i64 0, i64 0), i64* nonnull %stack_var_-40), !insn.addr !70
  br label %dec_label_pc_13c1, !insn.addr !70

dec_label_pc_13c1:                                ; preds = %dec_label_pc_13a2, %dec_label_pc_12f1
  %21 = call i64 @__readfsqword(i64 40), !insn.addr !71
  %22 = icmp eq i64 %0, %21, !insn.addr !71
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !72
  br i1 %22, label %dec_label_pc_13d6, label %dec_label_pc_13d1, !insn.addr !72

dec_label_pc_13d1:                                ; preds = %dec_label_pc_13c1
  call void @__stack_chk_fail(), !insn.addr !73
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !73
  br label %dec_label_pc_13d6, !insn.addr !73

dec_label_pc_13d6:                                ; preds = %dec_label_pc_13d1, %dec_label_pc_13c1
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !74

; uselistorder directives
  uselistorder i32 %1, { 1, 0, 2 }
  uselistorder i64* %indvars.iv.reg2mem, { 1, 0, 2 }
  uselistorder i32 (i8*, ...)* @printf, { 1, 0, 2 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_13d8:
  %0 = call i64 @function_bad(), !insn.addr !75
  %1 = call i64 @function_good(), !insn.addr !76
  ret i64 0, !insn.addr !77

; uselistorder directives
  uselistorder i64 0, { 5, 0, 8, 9, 1, 10, 11, 2, 12, 13, 3, 7, 15, 6, 4, 16, 14 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_13fc:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !78

; uselistorder directives
  uselistorder i32 1, { 1, 8, 7, 3, 2, 9, 4, 5, 0, 10, 6 }
}

declare void @__stack_chk_fail() local_unnamed_addr

declare i32 @printf(i8*, ...) local_unnamed_addr

declare i32 @close(i32) local_unnamed_addr

declare i32 @read(i32, i64*, i32) local_unnamed_addr

declare i32 @open(i8*, i32, ...) local_unnamed_addr

declare i32 @rand() local_unnamed_addr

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
!28 = !{i64 4593}
!29 = !{i64 4598}
!30 = !{i64 4601}
!31 = !{i64 4602}
!32 = !{i64 4724}
!33 = !{i64 4728}
!34 = !{i64 4732}
!35 = !{i64 4632}
!36 = !{i64 4689}
!37 = !{i64 4697}
!38 = !{i64 4708}
!39 = !{i64 4713}
!40 = !{i64 4715}
!41 = !{i64 4746}
!42 = !{i64 4749}
!43 = !{i64 4754}
!44 = !{i64 4755}
!45 = !{i64 4767}
!46 = !{i64 4794}
!47 = !{i64 4821}
!48 = !{i64 4831}
!49 = !{i64 4840}
!50 = !{i64 4842}
!51 = !{i64 4848}
!52 = !{i64 4849}
!53 = !{i64 4861}
!54 = !{i64 4896}
!55 = !{i64 4904}
!56 = !{i64 4908}
!57 = !{i64 4854}
!58 = !{i64 4931}
!59 = !{i64 4941}
!60 = !{i64 4960}
!61 = !{i64 4972}
!62 = !{i64 4974}
!63 = !{i64 4978}
!64 = !{i64 4983}
!65 = !{i64 4986}
!66 = !{i64 5000}
!67 = !{i64 5002}
!68 = !{i64 5012}
!69 = !{i64 5024}
!70 = !{i64 5052}
!71 = !{i64 5062}
!72 = !{i64 5071}
!73 = !{i64 5073}
!74 = !{i64 5079}
!75 = !{i64 5093}
!76 = !{i64 5103}
!77 = !{i64 5114}
!78 = !{i64 5128}
