source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

%_IO_FILE = type { i32 }

@global_var_2008 = constant [25 x i8] c"Calculated Checksum: %u\0A\00"
@global_var_2021 = constant [11 x i8] c"Error: %s\0A\00"
@global_var_2030 = constant [65 x i8] c"Insufficient arguments. Usage: checksum_calculator <data> <size>\00"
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

define void @function_10b0(i64* %ptr) local_unnamed_addr {
dec_label_pc_10b0:
  call void @free(i64* %ptr), !insn.addr !7
  ret void, !insn.addr !7
}

define i32 @function_10c0(i8* %format, ...) local_unnamed_addr {
dec_label_pc_10c0:
  %0 = call i32 (i8*, ...) @printf(i8* %format), !insn.addr !8
  ret i32 %0, !insn.addr !8
}

define i32 @function_10d0(%_IO_FILE* %stream, i8* %format, ...) local_unnamed_addr {
dec_label_pc_10d0:
  %0 = call i32 (%_IO_FILE*, i8*, ...) @fprintf(%_IO_FILE* %stream, i8* %format), !insn.addr !9
  ret i32 %0, !insn.addr !9
}

define i64* @function_10e0(i64* %dest, i64* %src, i32 %n) local_unnamed_addr {
dec_label_pc_10e0:
  %0 = call i64* @memcpy(i64* %dest, i64* %src, i32 %n), !insn.addr !10
  ret i64* %0, !insn.addr !10
}

define i64* @function_10f0(i32 %size) local_unnamed_addr {
dec_label_pc_10f0:
  %0 = call i64* @malloc(i32 %size), !insn.addr !11
  ret i64* %0, !insn.addr !11
}

define i32 @function_1100(i8* %nptr) local_unnamed_addr {
dec_label_pc_1100:
  %0 = call i32 @atoi(i8* %nptr), !insn.addr !12
  ret i32 %0, !insn.addr !12
}

define void @function_1110(i32 %status) local_unnamed_addr {
dec_label_pc_1110:
  call void @exit(i32 %status), !insn.addr !13
  ret void, !insn.addr !13
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_1120:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !14
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !14
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !14
  %3 = call i32 @__libc_start_main(i64 4914, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !14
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

define i64 @init_checksum(i64 %arg1, i64 %arg2) local_unnamed_addr {
dec_label_pc_1209:
  %0 = trunc i64 %arg2 to i32, !insn.addr !29
  %1 = call i64* @malloc(i32 16), !insn.addr !30
  %2 = ptrtoint i64* %1 to i64, !insn.addr !30
  %3 = call i64* @malloc(i32 %0), !insn.addr !31
  %4 = ptrtoint i64* %3 to i64, !insn.addr !31
  store i64 %4, i64* %1, align 8, !insn.addr !32
  %5 = inttoptr i64 %arg1 to i64*, !insn.addr !33
  %6 = call i64* @memcpy(i64* %3, i64* %5, i32 %0), !insn.addr !33
  %7 = add i64 %2, 8, !insn.addr !34
  %8 = inttoptr i64 %7 to i32*, !insn.addr !34
  store i32 %0, i32* %8, align 4, !insn.addr !34
  %9 = add i64 %2, 12, !insn.addr !35
  %10 = inttoptr i64 %9 to i32*, !insn.addr !35
  store i32 0, i32* %10, align 4, !insn.addr !35
  ret i64 %2, !insn.addr !36
}

define i64 @calculate_checksum(i64 %arg1) local_unnamed_addr {
dec_label_pc_1278:
  %.lcssa.reg2mem = alloca i64, !insn.addr !37
  %storemerge1.reg2mem = alloca i32, !insn.addr !37
  %.reg2mem5 = alloca i64, !insn.addr !37
  %.reg2mem = alloca i32, !insn.addr !37
  %0 = add i64 %arg1, 8, !insn.addr !38
  %1 = inttoptr i64 %0 to i32*, !insn.addr !38
  %2 = load i32, i32* %1, align 4, !insn.addr !38
  %3 = icmp eq i32 %2, 0, !insn.addr !39
  store i64 0, i64* %.lcssa.reg2mem, !insn.addr !39
  br i1 %3, label %dec_label_pc_12c2, label %dec_label_pc_128d.lr.ph, !insn.addr !39

dec_label_pc_128d.lr.ph:                          ; preds = %dec_label_pc_1278
  %4 = add i64 %arg1, 12, !insn.addr !40
  %5 = inttoptr i64 %4 to i32*, !insn.addr !40
  %.pre = load i32, i32* %5, align 4
  store i32 %.pre, i32* %.reg2mem
  store i64 0, i64* %.reg2mem5
  store i32 0, i32* %storemerge1.reg2mem
  br label %dec_label_pc_128d

dec_label_pc_128d:                                ; preds = %dec_label_pc_128d.lr.ph, %dec_label_pc_128d
  %storemerge1.reload = load i32, i32* %storemerge1.reg2mem
  %.reload6 = load i64, i64* %.reg2mem5
  %.reload = load i32, i32* %.reg2mem, !insn.addr !40
  %6 = add i64 %.reload6, %arg1, !insn.addr !41
  %7 = inttoptr i64 %6 to i8*, !insn.addr !42
  %8 = load i8, i8* %7, align 1, !insn.addr !42
  %9 = zext i8 %8 to i32, !insn.addr !43
  %10 = add i32 %.reload, %9, !insn.addr !43
  store i32 %10, i32* %5, align 4, !insn.addr !44
  %11 = add i32 %storemerge1.reload, 1, !insn.addr !45
  %12 = load i32, i32* %1, align 4, !insn.addr !38
  %13 = zext i32 %12 to i64, !insn.addr !38
  %14 = sext i32 %11 to i64, !insn.addr !39
  %15 = icmp slt i64 %14, %13, !insn.addr !39
  store i32 %10, i32* %.reg2mem, !insn.addr !39
  store i64 %14, i64* %.reg2mem5, !insn.addr !39
  store i32 %11, i32* %storemerge1.reg2mem, !insn.addr !39
  store i64 %13, i64* %.lcssa.reg2mem, !insn.addr !39
  br i1 %15, label %dec_label_pc_128d, label %dec_label_pc_12c2, !insn.addr !39

dec_label_pc_12c2:                                ; preds = %dec_label_pc_128d, %dec_label_pc_1278
  %.lcssa.reload = load i64, i64* %.lcssa.reg2mem
  ret i64 %.lcssa.reload, !insn.addr !46

; uselistorder directives
  uselistorder i32* %5, { 1, 0 }
  uselistorder i32* %1, { 1, 0 }
  uselistorder i32* %.reg2mem, { 1, 0, 2 }
  uselistorder i64* %.reg2mem5, { 1, 0, 2 }
  uselistorder i32* %storemerge1.reg2mem, { 1, 0, 2 }
  uselistorder label %dec_label_pc_128d, { 1, 0 }
}

define i64 @print_checksum(i64 %arg1) local_unnamed_addr {
dec_label_pc_12c6:
  %0 = add i64 %arg1, 12, !insn.addr !47
  %1 = inttoptr i64 %0 to i32*, !insn.addr !47
  %2 = load i32, i32* %1, align 4, !insn.addr !47
  %3 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([25 x i8], [25 x i8]* @global_var_2008, i64 0, i64 0), i32 %2), !insn.addr !48
  %4 = sext i32 %3 to i64, !insn.addr !48
  ret i64 %4, !insn.addr !49
}

define i64 @handle_error(i64 %arg1) local_unnamed_addr {
dec_label_pc_12f6:
  %0 = load %_IO_FILE*, %_IO_FILE** @global_var_4020, align 8, !insn.addr !50
  %1 = inttoptr i64 %arg1 to i8*, !insn.addr !51
  %2 = call i32 (%_IO_FILE*, i8*, ...) @fprintf(%_IO_FILE* %0, i8* getelementptr inbounds ([11 x i8], [11 x i8]* @global_var_2021, i64 0, i64 0), i8* %1), !insn.addr !51
  call void @exit(i32 1), !insn.addr !52
  ret i64 ptrtoint (i32* @0 to i64), !insn.addr !52

; uselistorder directives
  uselistorder i64 ptrtoint (i32* @0 to i64), { 1, 0 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_1332:
  %0 = trunc i64 %argc to i32, !insn.addr !53
  %1 = icmp sgt i32 %0, 2, !insn.addr !54
  br i1 %1, label %dec_label_pc_135a, label %dec_label_pc_134b, !insn.addr !54

dec_label_pc_134b:                                ; preds = %dec_label_pc_1332
  %2 = call i64 @handle_error(i64 ptrtoint ([65 x i8]* @global_var_2030 to i64)), !insn.addr !55
  unreachable, !insn.addr !55

dec_label_pc_135a:                                ; preds = %dec_label_pc_1332
  %3 = ptrtoint i8** %argv to i64, !insn.addr !56
  %4 = add i64 %3, 16, !insn.addr !57
  %5 = inttoptr i64 %4 to i64*, !insn.addr !58
  %6 = load i64, i64* %5, align 8, !insn.addr !58
  %7 = inttoptr i64 %6 to i8*, !insn.addr !59
  %8 = call i32 @atoi(i8* %7), !insn.addr !59
  %9 = call i64* @malloc(i32 %8), !insn.addr !60
  %10 = ptrtoint i64* %9 to i64, !insn.addr !60
  %11 = add i64 %3, 8, !insn.addr !61
  %12 = inttoptr i64 %11 to i64*, !insn.addr !62
  %13 = load i64, i64* %12, align 8, !insn.addr !62
  %14 = inttoptr i64 %13 to i64*, !insn.addr !63
  %15 = call i64* @memcpy(i64* %9, i64* %14, i32 %8), !insn.addr !63
  %16 = zext i32 %8 to i64, !insn.addr !64
  %17 = call i64 @init_checksum(i64 %10, i64 %16), !insn.addr !65
  %18 = call i64 @calculate_checksum(i64 %17), !insn.addr !66
  %19 = call i64 @print_checksum(i64 %17), !insn.addr !67
  call void @free(i64* %9), !insn.addr !68
  %20 = inttoptr i64 %17 to i64*, !insn.addr !69
  call void @free(i64* %20), !insn.addr !69
  ret i64 0, !insn.addr !70

; uselistorder directives
  uselistorder i64 0, { 3, 5, 6, 7, 8, 1, 0, 9, 4, 2, 10 }
  uselistorder i64* (i32)* @malloc, { 2, 1, 0, 3 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_13f0:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !71

; uselistorder directives
  uselistorder i32 1, { 1, 7, 9, 5, 4, 3, 2, 0, 8, 6 }
}

declare void @free(i64*) local_unnamed_addr

declare i32 @printf(i8*, ...) local_unnamed_addr

declare i32 @fprintf(%_IO_FILE*, i8*, ...) local_unnamed_addr

declare i64* @memcpy(i64*, i64*, i32) local_unnamed_addr

declare i64* @malloc(i32) local_unnamed_addr

declare i32 @atoi(i8*) local_unnamed_addr

declare void @exit(i32) local_unnamed_addr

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
!29 = !{i64 4633}
!30 = !{i64 4641}
!31 = !{i64 4658}
!32 = !{i64 4670}
!33 = !{i64 4696}
!34 = !{i64 4708}
!35 = !{i64 4715}
!36 = !{i64 4727}
!37 = !{i64 4728}
!38 = !{i64 4794}
!39 = !{i64 4800}
!40 = !{i64 4753}
!41 = !{i64 4768}
!42 = !{i64 4771}
!43 = !{i64 4777}
!44 = !{i64 4783}
!45 = !{i64 4786}
!46 = !{i64 4805}
!47 = !{i64 4826}
!48 = !{i64 4846}
!49 = !{i64 4853}
!50 = !{i64 4870}
!51 = !{i64 4899}
!52 = !{i64 4909}
!53 = !{i64 4926}
!54 = !{i64 4937}
!55 = !{i64 4949}
!56 = !{i64 4954}
!57 = !{i64 4958}
!58 = !{i64 4962}
!59 = !{i64 4968}
!60 = !{i64 4984}
!61 = !{i64 5003}
!62 = !{i64 5007}
!63 = !{i64 5020}
!64 = !{i64 5032}
!65 = !{i64 5037}
!66 = !{i64 5053}
!67 = !{i64 5065}
!68 = !{i64 5077}
!69 = !{i64 5089}
!70 = !{i64 5100}
!71 = !{i64 5116}
