source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

%random_data = type { i32*, i32*, i32*, i32, i32, i32, i32* }

@global_var_4010 = global i64 0
@global_var_450 = local_unnamed_addr global i64 77309411346
@global_var_2004 = constant [13 x i8] c"/dev/urandom\00"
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

define i32 @function_10b0(i32 %fd) local_unnamed_addr {
dec_label_pc_10b0:
  %0 = call i32 @close(i32 %fd), !insn.addr !8
  ret i32 %0, !insn.addr !8
}

define i32 @function_10c0(i32 %fd, i64* %buf, i32 %nbytes) local_unnamed_addr {
dec_label_pc_10c0:
  %0 = call i32 @read(i32 %fd, i64* %buf, i32 %nbytes), !insn.addr !9
  ret i32 %0, !insn.addr !9
}

define i32 @function_10d0(%random_data* %buf, i32* %result) local_unnamed_addr {
dec_label_pc_10d0:
  %0 = call i32 @random_r(%random_data* %buf, i32* %result), !insn.addr !10
  ret i32 %0, !insn.addr !10
}

define i32 @function_10e0(i32 %seed, %random_data* %buf) local_unnamed_addr {
dec_label_pc_10e0:
  %0 = call i32 @srandom_r(i32 %seed, %random_data* %buf), !insn.addr !11
  ret i32 %0, !insn.addr !11
}

define i32 @function_10f0(i8* %file, i32 %oflag, ...) local_unnamed_addr {
dec_label_pc_10f0:
  %0 = call i32 (i8*, i32, ...) @open(i8* %file, i32 %oflag), !insn.addr !12
  ret i32 %0, !insn.addr !12
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_1100:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !13
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !13
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !13
  %3 = call i32 @__libc_start_main(i64 4869, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !13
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
  %stack_var_-1048 = alloca i64, align 8
  %stack_var_-1096 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !29
  %1 = bitcast i64* %stack_var_-1096 to %random_data*, !insn.addr !30
  %2 = call i32 @srandom_r(i32 12345, %random_data* nonnull %1), !insn.addr !30
  %3 = bitcast i64* %stack_var_-1048 to i32*, !insn.addr !31
  %4 = call i32 @random_r(%random_data* nonnull %1, i32* nonnull %3), !insn.addr !31
  %5 = sext i32 %4 to i64, !insn.addr !31
  %6 = call i64 @__readfsqword(i64 40), !insn.addr !32
  %7 = icmp eq i64 %0, %6, !insn.addr !32
  store i64 %5, i64* %rax.0.reg2mem, !insn.addr !33
  br i1 %7, label %dec_label_pc_1255, label %dec_label_pc_1250, !insn.addr !33

dec_label_pc_1250:                                ; preds = %dec_label_pc_11e9
  call void @__stack_chk_fail(), !insn.addr !34
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !34
  br label %dec_label_pc_1255, !insn.addr !34

dec_label_pc_1255:                                ; preds = %dec_label_pc_1250, %dec_label_pc_11e9
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !35
}

define i64 @function_good() local_unnamed_addr {
dec_label_pc_1257:
  %rax.0.reg2mem = alloca i64, !insn.addr !36
  %stack_var_-1048 = alloca i64, align 8
  %stack_var_-1096 = alloca i64, align 8
  %stack_var_-1104 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !37
  %1 = call i32 (i8*, i32, ...) @open(i8* getelementptr inbounds ([13 x i8], [13 x i8]* @global_var_2004, i64 0, i64 0), i32 0), !insn.addr !38
  %2 = call i32 @read(i32 %1, i64* nonnull %stack_var_-1104, i32 4), !insn.addr !39
  %3 = call i32 @close(i32 %1), !insn.addr !40
  %4 = load i64, i64* %stack_var_-1104, align 8, !insn.addr !41
  %5 = trunc i64 %4 to i32, !insn.addr !41
  %6 = bitcast i64* %stack_var_-1096 to %random_data*, !insn.addr !42
  %7 = call i32 @srandom_r(i32 %5, %random_data* nonnull %6), !insn.addr !42
  %8 = bitcast i64* %stack_var_-1048 to i32*, !insn.addr !43
  %9 = call i32 @random_r(%random_data* nonnull %6, i32* nonnull %8), !insn.addr !43
  %10 = sext i32 %9 to i64, !insn.addr !43
  %11 = call i64 @__readfsqword(i64 40), !insn.addr !44
  %12 = icmp eq i64 %0, %11, !insn.addr !44
  store i64 %10, i64* %rax.0.reg2mem, !insn.addr !45
  br i1 %12, label %dec_label_pc_1303, label %dec_label_pc_12fe, !insn.addr !45

dec_label_pc_12fe:                                ; preds = %dec_label_pc_1257
  call void @__stack_chk_fail(), !insn.addr !46
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !46
  br label %dec_label_pc_1303, !insn.addr !46

dec_label_pc_1303:                                ; preds = %dec_label_pc_12fe, %dec_label_pc_1257
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !47

; uselistorder directives
  uselistorder i64* %stack_var_-1104, { 1, 0 }
  uselistorder i32 (%random_data*, i32*)* @random_r, { 1, 0, 2 }
  uselistorder i32 (i32, %random_data*)* @srandom_r, { 1, 0, 2 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_1305:
  %0 = call i64 @function_bad(), !insn.addr !48
  %1 = call i64 @function_good(), !insn.addr !49
  ret i64 0, !insn.addr !50

; uselistorder directives
  uselistorder i64 0, { 1, 3, 4, 6, 2, 0, 7, 5 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_1328:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !51

; uselistorder directives
  uselistorder i32 1, { 1, 7, 6, 5, 2, 9, 8, 3, 0, 10, 4 }
}

declare void @__stack_chk_fail() local_unnamed_addr

declare i32 @close(i32) local_unnamed_addr

declare i32 @read(i32, i64*, i32) local_unnamed_addr

declare i32 @random_r(%random_data*, i32*) local_unnamed_addr

declare i32 @srandom_r(i32, %random_data*) local_unnamed_addr

declare i32 @open(i8*, i32, ...) local_unnamed_addr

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
!30 = !{i64 4643}
!31 = !{i64 4668}
!32 = !{i64 4677}
!33 = !{i64 4686}
!34 = !{i64 4688}
!35 = !{i64 4694}
!36 = !{i64 4695}
!37 = !{i64 4710}
!38 = !{i64 4745}
!39 = !{i64 4779}
!40 = !{i64 4792}
!41 = !{i64 4797}
!42 = !{i64 4817}
!43 = !{i64 4842}
!44 = !{i64 4851}
!45 = !{i64 4860}
!46 = !{i64 4862}
!47 = !{i64 4868}
!48 = !{i64 4882}
!49 = !{i64 4892}
!50 = !{i64 4903}
!51 = !{i64 4916}
