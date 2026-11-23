source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

%_IO_FILE = type { i32 }

@global_var_4010 = global i64 0
@global_var_2004 = constant [24 x i8] c"Weak session token: %u\0A\00"
@global_var_201e = constant [13 x i8] c"/dev/urandom\00"
@global_var_202b = constant [26 x i8] c"Strong session token: %u\0A\00"
@0 = external global i32
@1 = internal constant [2 x i8] c"r\00"
@2 = constant i8* getelementptr inbounds ([2 x i8], [2 x i8]* @1, i64 0, i64 0)
@global_var_201c = constant [2 x i8] c"r\00"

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

define i32 @function_10b0(i64* %ptr, i32 %size, i32 %n, %_IO_FILE* %stream) local_unnamed_addr {
dec_label_pc_10b0:
  %0 = call i32 @fread(i64* %ptr, i32 %size, i32 %n, %_IO_FILE* %stream), !insn.addr !7
  ret i32 %0, !insn.addr !7
}

define i32 @function_10c0(%_IO_FILE* %stream) local_unnamed_addr {
dec_label_pc_10c0:
  %0 = call i32 @fclose(%_IO_FILE* %stream), !insn.addr !8
  ret i32 %0, !insn.addr !8
}

define void @function_10d0() local_unnamed_addr {
dec_label_pc_10d0:
  call void @__stack_chk_fail(), !insn.addr !9
  ret void, !insn.addr !9
}

define i32 @function_10e0(i32* %seed) local_unnamed_addr {
dec_label_pc_10e0:
  %0 = call i32 @rand_r(i32* %seed), !insn.addr !10
  ret i32 %0, !insn.addr !10
}

define i32 @function_10f0(i8* %format, ...) local_unnamed_addr {
dec_label_pc_10f0:
  %0 = call i32 (i8*, ...) @printf(i8* %format), !insn.addr !11
  ret i32 %0, !insn.addr !11
}

define i32 @function_1100(i32* %timer) local_unnamed_addr {
dec_label_pc_1100:
  %0 = call i32 @time(i32* %timer), !insn.addr !12
  ret i32 %0, !insn.addr !12
}

define %_IO_FILE* @function_1110(i8* %filename, i8* %modes) local_unnamed_addr {
dec_label_pc_1110:
  %0 = call %_IO_FILE* @fopen(i8* %filename, i8* %modes), !insn.addr !13
  ret %_IO_FILE* %0, !insn.addr !13
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_1120:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !14
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !14
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !14
  %3 = call i32 @__libc_start_main(i64 4881, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !14
  %4 = call i64 @__asm_hlt(), !insn.addr !15
  unreachable, !insn.addr !15
}

define i64 @deregister_tm_clones() local_unnamed_addr {
dec_label_pc_1150:
  ret i64 ptrtoint (i64* @global_var_4010 to i64), !insn.addr !16
}

define i64 @register_tm_clones() local_unnamed_addr {
dec_label_pc_1180:
  ret i64 0, !insn.addr !17
}

define i64 @__do_global_dtors_aux() local_unnamed_addr {
dec_label_pc_11c0:
  %0 = alloca i64
  %1 = load i64, i64* %0
  %2 = load i8, i8* bitcast (i64* @global_var_4010 to i8*), align 8, !insn.addr !18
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
  store i8 1, i8* bitcast (i64* @global_var_4010 to i8*), align 8, !insn.addr !25
  ret i64 %9, !insn.addr !26

dec_label_pc_11f8:                                ; preds = %dec_label_pc_11c0
  ret i64 %1, !insn.addr !27
}

define i64 @frame_dummy() local_unnamed_addr {
dec_label_pc_1200:
  %0 = call i64 @register_tm_clones(), !insn.addr !28
  ret i64 %0, !insn.addr !28
}

define i64 @function_bad() local_unnamed_addr {
dec_label_pc_1209:
  %rax.0.reg2mem = alloca i64, !insn.addr !29
  %stack_var_-24 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !30
  %1 = call i32 @time(i32* null), !insn.addr !31
  %2 = sext i32 %1 to i64, !insn.addr !32
  store i64 %2, i64* %stack_var_-24, align 8, !insn.addr !32
  %3 = bitcast i64* %stack_var_-24 to i32*, !insn.addr !33
  %4 = call i32 @rand_r(i32* nonnull %3), !insn.addr !33
  %5 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([24 x i8], [24 x i8]* @global_var_2004, i64 0, i64 0), i32 %4), !insn.addr !34
  %6 = call i64 @__readfsqword(i64 40), !insn.addr !35
  %7 = icmp eq i64 %0, %6, !insn.addr !35
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !36
  br i1 %7, label %dec_label_pc_126e, label %dec_label_pc_1269, !insn.addr !36

dec_label_pc_1269:                                ; preds = %dec_label_pc_1209
  call void @__stack_chk_fail(), !insn.addr !37
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !37
  br label %dec_label_pc_126e, !insn.addr !37

dec_label_pc_126e:                                ; preds = %dec_label_pc_1269, %dec_label_pc_1209
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !38
}

define i64 @function_good() local_unnamed_addr {
dec_label_pc_1270:
  %rax.0.reg2mem = alloca i64, !insn.addr !39
  %.reg2mem = alloca i32, !insn.addr !39
  %stack_var_-28 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !40
  %1 = call %_IO_FILE* @fopen(i8* getelementptr inbounds ([13 x i8], [13 x i8]* @global_var_201e, i64 0, i64 0), i8* getelementptr inbounds ([2 x i8], [2 x i8]* @global_var_201c, i64 0, i64 0)), !insn.addr !41
  %2 = icmp eq %_IO_FILE* %1, null, !insn.addr !42
  br i1 %2, label %dec_label_pc_12da, label %dec_label_pc_12af, !insn.addr !43

dec_label_pc_12af:                                ; preds = %dec_label_pc_1270
  %3 = call i32 @fread(i64* nonnull %stack_var_-28, i32 4, i32 1, %_IO_FILE* nonnull %1), !insn.addr !44
  %4 = call i32 @fclose(%_IO_FILE* nonnull %1), !insn.addr !45
  %.pre = load i64, i64* %stack_var_-28, align 8
  %phitmp = trunc i64 %.pre to i32
  store i32 %phitmp, i32* %.reg2mem, !insn.addr !46
  br label %dec_label_pc_12e1, !insn.addr !46

dec_label_pc_12da:                                ; preds = %dec_label_pc_1270
  store i64 0, i64* %stack_var_-28, align 8, !insn.addr !47
  store i32 0, i32* %.reg2mem, !insn.addr !47
  br label %dec_label_pc_12e1, !insn.addr !47

dec_label_pc_12e1:                                ; preds = %dec_label_pc_12da, %dec_label_pc_12af
  %.reload = load i32, i32* %.reg2mem, !insn.addr !48
  %5 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([26 x i8], [26 x i8]* @global_var_202b, i64 0, i64 0), i32 %.reload), !insn.addr !49
  %6 = call i64 @__readfsqword(i64 40), !insn.addr !50
  %7 = icmp eq i64 %0, %6, !insn.addr !50
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !51
  br i1 %7, label %dec_label_pc_130f, label %dec_label_pc_130a, !insn.addr !51

dec_label_pc_130a:                                ; preds = %dec_label_pc_12e1
  call void @__stack_chk_fail(), !insn.addr !52
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !52
  br label %dec_label_pc_130f, !insn.addr !52

dec_label_pc_130f:                                ; preds = %dec_label_pc_130a, %dec_label_pc_12e1
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !53

; uselistorder directives
  uselistorder %_IO_FILE* %1, { 1, 0, 2 }
  uselistorder i64* %stack_var_-28, { 2, 0, 1 }
  uselistorder i32* %.reg2mem, { 0, 2, 1 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_1311:
  %0 = call i64 @function_bad(), !insn.addr !54
  %1 = call i64 @function_good(), !insn.addr !55
  ret i64 0, !insn.addr !56

; uselistorder directives
  uselistorder i64 0, { 3, 0, 10, 11, 9, 4, 5, 12, 13, 1, 14, 15, 17, 6, 2, 18, 7, 8, 16 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_1334:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !57

; uselistorder directives
  uselistorder i32 1, { 1, 6, 7, 3, 2, 8, 4, 0, 9, 5 }
}

declare i32 @fread(i64*, i32, i32, %_IO_FILE*) local_unnamed_addr

declare i32 @fclose(%_IO_FILE*) local_unnamed_addr

declare void @__stack_chk_fail() local_unnamed_addr

declare i32 @rand_r(i32*) local_unnamed_addr

declare i32 @printf(i8*, ...) local_unnamed_addr

declare i32 @time(i32*) local_unnamed_addr

declare %_IO_FILE* @fopen(i8*, i8*) local_unnamed_addr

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
!29 = !{i64 4617}
!30 = !{i64 4629}
!31 = !{i64 4649}
!32 = !{i64 4654}
!33 = !{i64 4664}
!34 = !{i64 4692}
!35 = !{i64 4702}
!36 = !{i64 4711}
!37 = !{i64 4713}
!38 = !{i64 4719}
!39 = !{i64 4720}
!40 = !{i64 4732}
!41 = !{i64 4767}
!42 = !{i64 4776}
!43 = !{i64 4781}
!44 = !{i64 4807}
!45 = !{i64 4819}
!46 = !{i64 4824}
!47 = !{i64 4826}
!48 = !{i64 4833}
!49 = !{i64 4853}
!50 = !{i64 4863}
!51 = !{i64 4872}
!52 = !{i64 4874}
!53 = !{i64 4880}
!54 = !{i64 4894}
!55 = !{i64 4904}
!56 = !{i64 4915}
!57 = !{i64 4928}
