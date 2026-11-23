source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

%_IO_FILE = type { i32 }

@global_var_4010 = global i64 0
@global_var_2008 = constant [25 x i8] c"Weak token: %d %d %d %d\0A\00"
@global_var_2023 = constant [13 x i8] c"/dev/urandom\00"
@global_var_2030 = constant [27 x i8] c"Strong token: %d %d %d %d\0A\00"
@global_var_2050 = constant [34 x i8] c"Fallback weak token: %d %d %d %d\0A\00"
@0 = external global i32
@1 = internal constant [2 x i8] c"r\00"
@2 = constant i8* getelementptr inbounds ([2 x i8], [2 x i8]* @1, i64 0, i64 0)
@global_var_2021 = constant [2 x i8] c"r\00"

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

define i32 @function_10a0(i64* %ptr, i32 %size, i32 %n, %_IO_FILE* %stream) local_unnamed_addr {
dec_label_pc_10a0:
  %0 = call i32 @fread(i64* %ptr, i32 %size, i32 %n, %_IO_FILE* %stream), !insn.addr !7
  ret i32 %0, !insn.addr !7
}

define i32 @function_10b0(%_IO_FILE* %stream) local_unnamed_addr {
dec_label_pc_10b0:
  %0 = call i32 @fclose(%_IO_FILE* %stream), !insn.addr !8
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

define %_IO_FILE* @function_10e0(i8* %filename, i8* %modes) local_unnamed_addr {
dec_label_pc_10e0:
  %0 = call %_IO_FILE* @fopen(i8* %filename, i8* %modes), !insn.addr !11
  ret %_IO_FILE* %0, !insn.addr !11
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
  %3 = call i32 @__libc_start_main(i64 4939, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !13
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

define i64 @function_bad() local_unnamed_addr {
dec_label_pc_11e9:
  %rax.0.reg2mem = alloca i64, !insn.addr !28
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !29
  %1 = call i32 @rand(), !insn.addr !30
  %2 = call i32 @rand(), !insn.addr !31
  %3 = call i32 @rand(), !insn.addr !32
  %4 = call i32 @rand(), !insn.addr !33
  %5 = zext i32 %3 to i64, !insn.addr !34
  %6 = zext i32 %2 to i64, !insn.addr !35
  %7 = zext i32 %4 to i64, !insn.addr !36
  %8 = zext i32 %1 to i64, !insn.addr !37
  %9 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([25 x i8], [25 x i8]* @global_var_2008, i64 0, i64 0), i64 %8, i64 %6, i64 %5, i64 %7), !insn.addr !38
  %10 = call i64 @__readfsqword(i64 40), !insn.addr !39
  %11 = icmp eq i64 %0, %10, !insn.addr !39
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !40
  br i1 %11, label %dec_label_pc_125e, label %dec_label_pc_1259, !insn.addr !40

dec_label_pc_1259:                                ; preds = %dec_label_pc_11e9
  call void @__stack_chk_fail(), !insn.addr !41
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !41
  br label %dec_label_pc_125e, !insn.addr !41

dec_label_pc_125e:                                ; preds = %dec_label_pc_1259, %dec_label_pc_11e9
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !42
}

define i64 @function_good() local_unnamed_addr {
dec_label_pc_1260:
  %0 = alloca i32
  %rax.0.reg2mem = alloca i64, !insn.addr !43
  %1 = load i32, i32* %0
  %2 = load i32, i32* %0
  %3 = load i32, i32* %0
  %stack_var_-40 = alloca i64, align 8
  %4 = call i64 @__readfsqword(i64 40), !insn.addr !44
  %5 = call %_IO_FILE* @fopen(i8* getelementptr inbounds ([13 x i8], [13 x i8]* @global_var_2023, i64 0, i64 0), i8* getelementptr inbounds ([2 x i8], [2 x i8]* @global_var_2021, i64 0, i64 0)), !insn.addr !45
  %6 = icmp eq %_IO_FILE* %5, null, !insn.addr !46
  br i1 %6, label %dec_label_pc_12ef, label %dec_label_pc_129f, !insn.addr !47

dec_label_pc_129f:                                ; preds = %dec_label_pc_1260
  %7 = call i32 @fread(i64* nonnull %stack_var_-40, i32 4, i32 4, %_IO_FILE* nonnull %5), !insn.addr !48
  %8 = call i32 @fclose(%_IO_FILE* nonnull %5), !insn.addr !49
  %9 = zext i32 %2 to i64, !insn.addr !50
  %10 = zext i32 %1 to i64, !insn.addr !51
  %11 = load i64, i64* %stack_var_-40, align 8, !insn.addr !52
  %12 = zext i32 %3 to i64, !insn.addr !53
  %13 = and i64 %11, 4294967295, !insn.addr !54
  %14 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([27 x i8], [27 x i8]* @global_var_2030, i64 0, i64 0), i64 %13, i64 %10, i64 %9, i64 %12), !insn.addr !55
  br label %dec_label_pc_1334, !insn.addr !56

dec_label_pc_12ef:                                ; preds = %dec_label_pc_1260
  %15 = call i32 @rand(), !insn.addr !57
  %16 = sext i32 %15 to i64, !insn.addr !58
  store i64 %16, i64* %stack_var_-40, align 8, !insn.addr !58
  %17 = call i32 @rand(), !insn.addr !59
  %18 = call i32 @rand(), !insn.addr !60
  %19 = call i32 @rand(), !insn.addr !61
  %20 = zext i32 %18 to i64, !insn.addr !62
  %21 = zext i32 %17 to i64, !insn.addr !63
  %22 = load i64, i64* %stack_var_-40, align 8, !insn.addr !64
  %23 = zext i32 %19 to i64, !insn.addr !65
  %24 = and i64 %22, 4294967295, !insn.addr !66
  %25 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([34 x i8], [34 x i8]* @global_var_2050, i64 0, i64 0), i64 %24, i64 %21, i64 %20, i64 %23), !insn.addr !67
  br label %dec_label_pc_1334, !insn.addr !67

dec_label_pc_1334:                                ; preds = %dec_label_pc_12ef, %dec_label_pc_129f
  %26 = call i64 @__readfsqword(i64 40), !insn.addr !68
  %27 = icmp eq i64 %4, %26, !insn.addr !68
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !69
  br i1 %27, label %dec_label_pc_1349, label %dec_label_pc_1344, !insn.addr !69

dec_label_pc_1344:                                ; preds = %dec_label_pc_1334
  call void @__stack_chk_fail(), !insn.addr !70
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !70
  br label %dec_label_pc_1349, !insn.addr !70

dec_label_pc_1349:                                ; preds = %dec_label_pc_1344, %dec_label_pc_1334
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !71

; uselistorder directives
  uselistorder %_IO_FILE* %5, { 1, 0, 2 }
  uselistorder i64* %stack_var_-40, { 1, 2, 3, 0 }
  uselistorder i32* %0, { 2, 1, 0 }
  uselistorder void ()* @__stack_chk_fail, { 1, 0, 2 }
  uselistorder i32 ()* @rand, { 7, 0, 1, 2, 3, 4, 5, 6, 8 }
  uselistorder i32 (i8*, ...)* @printf, { 2, 1, 0, 3 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_134b:
  %0 = call i64 @function_bad(), !insn.addr !72
  %1 = call i64 @function_good(), !insn.addr !73
  ret i64 0, !insn.addr !74

; uselistorder directives
  uselistorder i64 0, { 3, 0, 9, 10, 11, 12, 4, 5, 13, 14, 1, 15, 16, 18, 6, 2, 19, 7, 8, 17 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_1370:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !75

; uselistorder directives
  uselistorder i32 1, { 1, 6, 3, 2, 4, 0, 7, 5 }
}

declare i32 @fread(i64*, i32, i32, %_IO_FILE*) local_unnamed_addr

declare i32 @fclose(%_IO_FILE*) local_unnamed_addr

declare void @__stack_chk_fail() local_unnamed_addr

declare i32 @printf(i8*, ...) local_unnamed_addr

declare %_IO_FILE* @fopen(i8*, i8*) local_unnamed_addr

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
!28 = !{i64 4585}
!29 = !{i64 4597}
!30 = !{i64 4612}
!31 = !{i64 4620}
!32 = !{i64 4628}
!33 = !{i64 4636}
!34 = !{i64 4647}
!35 = !{i64 4650}
!36 = !{i64 4656}
!37 = !{i64 4659}
!38 = !{i64 4676}
!39 = !{i64 4686}
!40 = !{i64 4695}
!41 = !{i64 4697}
!42 = !{i64 4703}
!43 = !{i64 4704}
!44 = !{i64 4716}
!45 = !{i64 4751}
!46 = !{i64 4760}
!47 = !{i64 4765}
!48 = !{i64 4791}
!49 = !{i64 4803}
!50 = !{i64 4811}
!51 = !{i64 4814}
!52 = !{i64 4817}
!53 = !{i64 4820}
!54 = !{i64 4823}
!55 = !{i64 4840}
!56 = !{i64 4845}
!57 = !{i64 4847}
!58 = !{i64 4852}
!59 = !{i64 4855}
!60 = !{i64 4863}
!61 = !{i64 4871}
!62 = !{i64 4882}
!63 = !{i64 4885}
!64 = !{i64 4888}
!65 = !{i64 4891}
!66 = !{i64 4894}
!67 = !{i64 4911}
!68 = !{i64 4921}
!69 = !{i64 4930}
!70 = !{i64 4932}
!71 = !{i64 4938}
!72 = !{i64 4952}
!73 = !{i64 4962}
!74 = !{i64 4973}
!75 = !{i64 4988}
