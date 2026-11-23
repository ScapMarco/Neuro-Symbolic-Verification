source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

%_IO_FILE = type { i32 }

@global_var_4010 = global i64 0
@global_var_2004 = constant [23 x i8] c"Bad session token: %d\0A\00"
@global_var_201d = constant [13 x i8] c"/dev/urandom\00"
@global_var_202a = constant [24 x i8] c"Good session token: %d\0A\00"
@0 = external global i32
@global_var_3e8 = global i32 0
@1 = internal constant [2 x i8] c"r\00"
@2 = constant i8* getelementptr inbounds ([2 x i8], [2 x i8]* @1, i64 0, i64 0)
@global_var_201b = constant [2 x i8] c"r\00"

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
  %3 = call i32 @__libc_start_main(i64 4892, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !13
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

define i64 @my_random() local_unnamed_addr {
dec_label_pc_11e9:
  %0 = call i32 @rand(), !insn.addr !28
  %1 = sdiv i32 %0, 1000, !insn.addr !29
  %2 = mul i32 %1, ptrtoint (i32* @global_var_3e8 to i32), !insn.addr !30
  %3 = sub i32 %0, %2, !insn.addr !31
  %4 = zext i32 %3 to i64, !insn.addr !32
  ret i64 %4, !insn.addr !33

; uselistorder directives
  uselistorder i32 %0, { 1, 0 }
}

define i64 @function_bad() local_unnamed_addr {
dec_label_pc_121c:
  %0 = call i64 @my_random(), !insn.addr !34
  %1 = and i64 %0, 4294967295, !insn.addr !35
  %2 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([23 x i8], [23 x i8]* @global_var_2004, i64 0, i64 0), i64 %1), !insn.addr !36
  %3 = sext i32 %2 to i64, !insn.addr !36
  ret i64 %3, !insn.addr !37
}

define i64 @function_good() local_unnamed_addr {
dec_label_pc_1251:
  %rax.0.reg2mem = alloca i64, !insn.addr !38
  %.reg2mem = alloca i32, !insn.addr !38
  %stack_var_-28 = alloca i32, align 4
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !39
  store i32 0, i32* %stack_var_-28, align 4, !insn.addr !40
  %1 = call %_IO_FILE* @fopen(i8* getelementptr inbounds ([13 x i8], [13 x i8]* @global_var_201d, i64 0, i64 0), i8* getelementptr inbounds ([2 x i8], [2 x i8]* @global_var_201b, i64 0, i64 0)), !insn.addr !41
  %2 = icmp eq %_IO_FILE* %1, null, !insn.addr !42
  br i1 %2, label %dec_label_pc_12c2, label %dec_label_pc_1297, !insn.addr !43

dec_label_pc_1297:                                ; preds = %dec_label_pc_1251
  %3 = bitcast i32* %stack_var_-28 to i64*, !insn.addr !44
  %4 = call i32 @fread(i64* nonnull %3, i32 4, i32 1, %_IO_FILE* nonnull %1), !insn.addr !44
  %5 = call i32 @fclose(%_IO_FILE* nonnull %1), !insn.addr !45
  %.pre = load i32, i32* %stack_var_-28, align 4
  store i32 %.pre, i32* %.reg2mem, !insn.addr !46
  br label %dec_label_pc_12ec, !insn.addr !46

dec_label_pc_12c2:                                ; preds = %dec_label_pc_1251
  %6 = call i32 @rand(), !insn.addr !47
  %7 = sdiv i32 %6, 1000, !insn.addr !48
  %8 = mul i32 %7, ptrtoint (i32* @global_var_3e8 to i32), !insn.addr !49
  %9 = sub i32 %6, %8, !insn.addr !50
  store i32 %9, i32* %stack_var_-28, align 4, !insn.addr !51
  store i32 %9, i32* %.reg2mem, !insn.addr !51
  br label %dec_label_pc_12ec, !insn.addr !51

dec_label_pc_12ec:                                ; preds = %dec_label_pc_12c2, %dec_label_pc_1297
  %.reload = load i32, i32* %.reg2mem, !insn.addr !52
  %10 = zext i32 %.reload to i64, !insn.addr !53
  %11 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([24 x i8], [24 x i8]* @global_var_202a, i64 0, i64 0), i64 %10), !insn.addr !54
  %12 = call i64 @__readfsqword(i64 40), !insn.addr !55
  %13 = icmp eq i64 %0, %12, !insn.addr !55
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !56
  br i1 %13, label %dec_label_pc_131a, label %dec_label_pc_1315, !insn.addr !56

dec_label_pc_1315:                                ; preds = %dec_label_pc_12ec
  call void @__stack_chk_fail(), !insn.addr !57
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !57
  br label %dec_label_pc_131a, !insn.addr !57

dec_label_pc_131a:                                ; preds = %dec_label_pc_1315, %dec_label_pc_12ec
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !58

; uselistorder directives
  uselistorder i32 %6, { 1, 0 }
  uselistorder %_IO_FILE* %1, { 1, 0, 2 }
  uselistorder i32* %stack_var_-28, { 2, 0, 1, 3 }
  uselistorder i32* %.reg2mem, { 0, 2, 1 }
  uselistorder i32 ()* @rand, { 1, 0, 2 }
  uselistorder i32 0, { 1, 0 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_131c:
  %0 = call i64 @function_bad(), !insn.addr !59
  %1 = call i64 @function_good(), !insn.addr !60
  ret i64 0, !insn.addr !61

; uselistorder directives
  uselistorder i64 0, { 2, 0, 8, 9, 3, 4, 10, 11, 12, 13, 15, 5, 1, 16, 6, 7, 14 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_1340:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !62

; uselistorder directives
  uselistorder i32 1, { 1, 5, 6, 3, 2, 0, 7, 4 }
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
!28 = !{i64 4593}
!29 = !{i64 4620}
!30 = !{i64 4622}
!31 = !{i64 4628}
!32 = !{i64 4632}
!33 = !{i64 4635}
!34 = !{i64 4653}
!35 = !{i64 4664}
!36 = !{i64 4681}
!37 = !{i64 4688}
!38 = !{i64 4689}
!39 = !{i64 4701}
!40 = !{i64 4716}
!41 = !{i64 4743}
!42 = !{i64 4752}
!43 = !{i64 4757}
!44 = !{i64 4783}
!45 = !{i64 4795}
!46 = !{i64 4800}
!47 = !{i64 4802}
!48 = !{i64 4829}
!49 = !{i64 4831}
!50 = !{i64 4837}
!51 = !{i64 4841}
!52 = !{i64 4844}
!53 = !{i64 4847}
!54 = !{i64 4864}
!55 = !{i64 4874}
!56 = !{i64 4883}
!57 = !{i64 4885}
!58 = !{i64 4891}
!59 = !{i64 4905}
!60 = !{i64 4915}
!61 = !{i64 4926}
!62 = !{i64 4940}
