source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

@global_var_4010 = global i64 0
@global_var_2004 = constant [23 x i8] c"Bad session token: %d\0A\00"
@global_var_201b = constant [13 x i8] c"/dev/urandom\00"
@global_var_2028 = constant [24 x i8] c"Good session token: %d\0A\00"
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
  %3 = call i32 @__libc_start_main(i64 4807, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !13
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

define i64 @my_random(i64 %arg1) local_unnamed_addr {
dec_label_pc_11e9:
  %0 = call i32 @rand(), !insn.addr !28
  %1 = ashr i32 %0, 31, !insn.addr !29
  %2 = zext i32 %0 to i64, !insn.addr !30
  %3 = zext i32 %1 to i64, !insn.addr !30
  %4 = mul i64 %3, 4294967296, !insn.addr !30
  %5 = or i64 %4, %2, !insn.addr !30
  %6 = and i64 %arg1, 4294967295, !insn.addr !30
  %7 = srem i64 %5, %6, !insn.addr !30
  %8 = and i64 %7, 4294967295, !insn.addr !31
  ret i64 %8, !insn.addr !32
}

define i64 @function_bad() local_unnamed_addr {
dec_label_pc_1205:
  %0 = call i64 @my_random(i64 1000000), !insn.addr !33
  %1 = and i64 %0, 4294967295, !insn.addr !34
  %2 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([23 x i8], [23 x i8]* @global_var_2004, i64 0, i64 0), i64 %1), !insn.addr !35
  %3 = sext i32 %2 to i64, !insn.addr !35
  ret i64 %3, !insn.addr !36
}

define i64 @function_good() local_unnamed_addr {
dec_label_pc_123a:
  %rax.0.reg2mem = alloca i64, !insn.addr !37
  %stack_var_-24 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !38
  %1 = call i32 (i8*, i32, ...) @open(i8* getelementptr inbounds ([13 x i8], [13 x i8]* @global_var_201b, i64 0, i64 0), i32 0), !insn.addr !39
  %2 = icmp eq i32 %1, -1, !insn.addr !40
  br i1 %2, label %dec_label_pc_12b0, label %dec_label_pc_1277, !insn.addr !41

dec_label_pc_1277:                                ; preds = %dec_label_pc_123a
  %3 = call i32 @read(i32 %1, i64* nonnull %stack_var_-24, i32 4), !insn.addr !42
  %4 = call i32 @close(i32 %1), !insn.addr !43
  %5 = load i64, i64* %stack_var_-24, align 8, !insn.addr !44
  %6 = and i64 %5, 4294967295, !insn.addr !45
  %7 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([24 x i8], [24 x i8]* @global_var_2028, i64 0, i64 0), i64 %6), !insn.addr !46
  br label %dec_label_pc_12b0, !insn.addr !46

dec_label_pc_12b0:                                ; preds = %dec_label_pc_1277, %dec_label_pc_123a
  %8 = call i64 @__readfsqword(i64 40), !insn.addr !47
  %9 = icmp eq i64 %0, %8, !insn.addr !47
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !48
  br i1 %9, label %dec_label_pc_12c5, label %dec_label_pc_12c0, !insn.addr !48

dec_label_pc_12c0:                                ; preds = %dec_label_pc_12b0
  call void @__stack_chk_fail(), !insn.addr !49
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !49
  br label %dec_label_pc_12c5, !insn.addr !49

dec_label_pc_12c5:                                ; preds = %dec_label_pc_12c0, %dec_label_pc_12b0
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !50

; uselistorder directives
  uselistorder i32 %1, { 1, 0, 2 }
  uselistorder i64* %stack_var_-24, { 1, 0 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_12c7:
  %0 = call i64 @function_bad(), !insn.addr !51
  %1 = call i64 @function_good(), !insn.addr !52
  ret i64 0, !insn.addr !53

; uselistorder directives
  uselistorder i64 0, { 2, 0, 4, 5, 6, 7, 8, 9, 11, 3, 1, 12, 10 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_12ec:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !54

; uselistorder directives
  uselistorder i32 1, { 1, 4, 2, 0, 5, 3 }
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
!28 = !{i64 4600}
!29 = !{i64 4605}
!30 = !{i64 4606}
!31 = !{i64 4609}
!32 = !{i64 4612}
!33 = !{i64 4630}
!34 = !{i64 4641}
!35 = !{i64 4658}
!36 = !{i64 4665}
!37 = !{i64 4666}
!38 = !{i64 4678}
!39 = !{i64 4713}
!40 = !{i64 4721}
!41 = !{i64 4725}
!42 = !{i64 4744}
!43 = !{i64 4754}
!44 = !{i64 4759}
!45 = !{i64 4762}
!46 = !{i64 4779}
!47 = !{i64 4789}
!48 = !{i64 4798}
!49 = !{i64 4800}
!50 = !{i64 4806}
!51 = !{i64 4820}
!52 = !{i64 4830}
!53 = !{i64 4841}
!54 = !{i64 4856}
