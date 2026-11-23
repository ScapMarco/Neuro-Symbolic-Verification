source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

@global_var_4010 = global i64 0
@global_var_2060 = local_unnamed_addr constant i64 4746794007244308480
@global_var_2008 = constant [34 x i8] c"Weak session token generated: %f\0A\00"
@global_var_202a = constant [13 x i8] c"/dev/urandom\00"
@global_var_2038 = constant [36 x i8] c"Strong session token generated: %f\0A\00"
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
  %3 = call i32 @__libc_start_main(i64 4881, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !13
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

define i64 @my_drand48(i64* %arg1) local_unnamed_addr {
dec_label_pc_11e9:
  %0 = alloca i128
  %1 = load i128, i128* %0
  %2 = ptrtoint i64* %arg1 to i64
  %3 = call i32 @rand(), !insn.addr !28
  %4 = call i128 @__asm_pxor(i128 %1, i128 %1), !insn.addr !29
  %5 = call i128 @__asm_cvtsi2sd(i32 %3), !insn.addr !30
  %6 = call i128 @__asm_movsd(i64 4746794007244308480), !insn.addr !31
  %7 = call i128 @__asm_divsd(i128 %5, i128 %6), !insn.addr !32
  %8 = call i64 @__asm_movsd.1(i128 %7), !insn.addr !33
  store i64 %8, i64* %arg1, align 8, !insn.addr !33
  ret i64 %2, !insn.addr !34

; uselistorder directives
  uselistorder i128 %1, { 1, 0 }
}

define i64 @function_bad() local_unnamed_addr {
dec_label_pc_121d:
  %rax.0.reg2mem = alloca i64, !insn.addr !35
  %stack_var_-24 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !36
  %1 = call i64 @my_drand48(i64* nonnull %stack_var_-24), !insn.addr !37
  %2 = load i64, i64* %stack_var_-24, align 8, !insn.addr !38
  %3 = call i128 @__asm_movq(i64 %2), !insn.addr !39
  %4 = trunc i128 %3 to i64, !insn.addr !40
  %5 = bitcast i64 %4 to double, !insn.addr !40
  %6 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([34 x i8], [34 x i8]* @global_var_2008, i64 0, i64 0), double %5), !insn.addr !40
  %7 = call i64 @__readfsqword(i64 40), !insn.addr !41
  %8 = icmp eq i64 %0, %7, !insn.addr !41
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !42
  br i1 %8, label %dec_label_pc_1276, label %dec_label_pc_1271, !insn.addr !42

dec_label_pc_1271:                                ; preds = %dec_label_pc_121d
  call void @__stack_chk_fail(), !insn.addr !43
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !43
  br label %dec_label_pc_1276, !insn.addr !43

dec_label_pc_1276:                                ; preds = %dec_label_pc_1271, %dec_label_pc_121d
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !44

; uselistorder directives
  uselistorder i64* %stack_var_-24, { 1, 0 }
}

define i64 @function_good() local_unnamed_addr {
dec_label_pc_1278:
  %rax.0.reg2mem = alloca i64, !insn.addr !45
  %stack_var_-24 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !46
  %1 = call i32 (i8*, i32, ...) @open(i8* getelementptr inbounds ([13 x i8], [13 x i8]* @global_var_202a, i64 0, i64 0), i32 0), !insn.addr !47
  %2 = icmp eq i32 %1, -1, !insn.addr !48
  br i1 %2, label %dec_label_pc_12fb, label %dec_label_pc_12b5, !insn.addr !49

dec_label_pc_12b5:                                ; preds = %dec_label_pc_1278
  %3 = call i32 @read(i32 %1, i64* nonnull %stack_var_-24, i32 8), !insn.addr !50
  %4 = icmp eq i32 %3, 8, !insn.addr !51
  %5 = icmp eq i1 %4, false, !insn.addr !52
  br i1 %5, label %dec_label_pc_12ee, label %dec_label_pc_12d1, !insn.addr !52

dec_label_pc_12d1:                                ; preds = %dec_label_pc_12b5
  %6 = load i64, i64* %stack_var_-24, align 8, !insn.addr !53
  %7 = call i128 @__asm_movq(i64 %6), !insn.addr !54
  %8 = trunc i128 %7 to i64, !insn.addr !55
  %9 = bitcast i64 %8 to double, !insn.addr !55
  %10 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([36 x i8], [36 x i8]* @global_var_2038, i64 0, i64 0), double %9), !insn.addr !55
  br label %dec_label_pc_12ee, !insn.addr !55

dec_label_pc_12ee:                                ; preds = %dec_label_pc_12d1, %dec_label_pc_12b5
  %11 = call i32 @close(i32 %1), !insn.addr !56
  br label %dec_label_pc_12fb, !insn.addr !57

dec_label_pc_12fb:                                ; preds = %dec_label_pc_1278, %dec_label_pc_12ee
  %12 = call i64 @__readfsqword(i64 40), !insn.addr !58
  %13 = icmp eq i64 %0, %12, !insn.addr !58
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !59
  br i1 %13, label %dec_label_pc_130f, label %dec_label_pc_130a, !insn.addr !59

dec_label_pc_130a:                                ; preds = %dec_label_pc_12fb
  call void @__stack_chk_fail(), !insn.addr !60
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !60
  br label %dec_label_pc_130f, !insn.addr !60

dec_label_pc_130f:                                ; preds = %dec_label_pc_130a, %dec_label_pc_12fb
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !61

; uselistorder directives
  uselistorder i64* %stack_var_-24, { 1, 0 }
  uselistorder void ()* @__stack_chk_fail, { 1, 0, 2 }
  uselistorder label %dec_label_pc_12fb, { 1, 0 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_1311:
  %0 = call i64 @function_bad(), !insn.addr !62
  %1 = call i64 @function_good(), !insn.addr !63
  ret i64 0, !insn.addr !64

; uselistorder directives
  uselistorder i64 0, { 3, 0, 5, 6, 7, 8, 1, 9, 10, 12, 4, 2, 13, 11 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_1334:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !65

; uselistorder directives
  uselistorder i32 1, { 2, 6, 3, 7, 4, 0, 1, 8, 5 }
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

declare i128 @__asm_pxor(i128, i128) local_unnamed_addr

declare i128 @__asm_cvtsi2sd(i32) local_unnamed_addr

declare i128 @__asm_movsd(i64) local_unnamed_addr

declare i128 @__asm_divsd(i128, i128) local_unnamed_addr

declare i64 @__asm_movsd.1(i128) local_unnamed_addr

declare i128 @__asm_movq(i64) local_unnamed_addr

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
!28 = !{i64 4601}
!29 = !{i64 4606}
!30 = !{i64 4610}
!31 = !{i64 4614}
!32 = !{i64 4622}
!33 = !{i64 4630}
!34 = !{i64 4636}
!35 = !{i64 4637}
!36 = !{i64 4649}
!37 = !{i64 4671}
!38 = !{i64 4676}
!39 = !{i64 4680}
!40 = !{i64 4700}
!41 = !{i64 4710}
!42 = !{i64 4719}
!43 = !{i64 4721}
!44 = !{i64 4727}
!45 = !{i64 4728}
!46 = !{i64 4740}
!47 = !{i64 4775}
!48 = !{i64 4783}
!49 = !{i64 4787}
!50 = !{i64 4806}
!51 = !{i64 4811}
!52 = !{i64 4815}
!53 = !{i64 4817}
!54 = !{i64 4821}
!55 = !{i64 4841}
!56 = !{i64 4851}
!57 = !{i64 4856}
!58 = !{i64 4863}
!59 = !{i64 4872}
!60 = !{i64 4874}
!61 = !{i64 4880}
!62 = !{i64 4894}
!63 = !{i64 4904}
!64 = !{i64 4915}
!65 = !{i64 4928}
