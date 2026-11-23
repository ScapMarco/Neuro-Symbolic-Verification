source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

%_IO_FILE = type { i32 }
%random_data = type { i32*, i32*, i32*, i32, i32, i32, i32* }

@global_var_4010 = global i64 0
@global_var_2006 = constant [13 x i8] c"/dev/urandom\00"
@0 = external global i32
@1 = internal constant [2 x i8] c"r\00"
@2 = constant i8* getelementptr inbounds ([2 x i8], [2 x i8]* @1, i64 0, i64 0)
@global_var_2004 = constant [2 x i8] c"r\00"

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

define void @function_10b0(i64* %d) local_unnamed_addr {
dec_label_pc_10b0:
  call void @__cxa_finalize(i64* %d), !insn.addr !6
  ret void, !insn.addr !6
}

define i32 @function_10c0(i64* %ptr, i32 %size, i32 %n, %_IO_FILE* %stream) local_unnamed_addr {
dec_label_pc_10c0:
  %0 = call i32 @fread(i64* %ptr, i32 %size, i32 %n, %_IO_FILE* %stream), !insn.addr !7
  ret i32 %0, !insn.addr !7
}

define i32 @function_10d0() local_unnamed_addr {
dec_label_pc_10d0:
  %0 = call i32 @getpid(), !insn.addr !8
  ret i32 %0, !insn.addr !8
}

define i32 @function_10e0(%_IO_FILE* %stream) local_unnamed_addr {
dec_label_pc_10e0:
  %0 = call i32 @fclose(%_IO_FILE* %stream), !insn.addr !9
  ret i32 %0, !insn.addr !9
}

define void @function_10f0() local_unnamed_addr {
dec_label_pc_10f0:
  call void @__stack_chk_fail(), !insn.addr !10
  ret void, !insn.addr !10
}

define i32 @function_1100(i32* %timer) local_unnamed_addr {
dec_label_pc_1100:
  %0 = call i32 @time(i32* %timer), !insn.addr !11
  ret i32 %0, !insn.addr !11
}

define i32 @function_1110(i32 %seed, %random_data* %buf) local_unnamed_addr {
dec_label_pc_1110:
  %0 = call i32 @srandom_r(i32 %seed, %random_data* %buf), !insn.addr !12
  ret i32 %0, !insn.addr !12
}

define %_IO_FILE* @function_1120(i8* %filename, i8* %modes) local_unnamed_addr {
dec_label_pc_1120:
  %0 = call %_IO_FILE* @fopen(i8* %filename, i8* %modes), !insn.addr !13
  ret %_IO_FILE* %0, !insn.addr !13
}

define i32 @function_1130(i32 %seed, i8* %statebuf, i32 %statelen, %random_data* %buf) local_unnamed_addr {
dec_label_pc_1130:
  %0 = call i32 @initstate_r(i32 %seed, i8* %statebuf, i32 %statelen, %random_data* %buf), !insn.addr !14
  ret i32 %0, !insn.addr !14
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_1140:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !15
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !15
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !15
  %3 = call i32 @__libc_start_main(i64 5010, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !15
  %4 = call i64 @__asm_hlt(), !insn.addr !16
  unreachable, !insn.addr !16
}

define i64 @deregister_tm_clones() local_unnamed_addr {
dec_label_pc_1170:
  ret i64 ptrtoint (i64* @global_var_4010 to i64), !insn.addr !17
}

define i64 @register_tm_clones() local_unnamed_addr {
dec_label_pc_11a0:
  ret i64 0, !insn.addr !18
}

define i64 @__do_global_dtors_aux() local_unnamed_addr {
dec_label_pc_11e0:
  %0 = alloca i64
  %1 = load i64, i64* %0
  %2 = load i8, i8* bitcast (i64* @global_var_4010 to i8*), align 8, !insn.addr !19
  %3 = icmp eq i8 %2, 0, !insn.addr !19
  %4 = icmp eq i1 %3, false, !insn.addr !20
  br i1 %4, label %dec_label_pc_1218, label %dec_label_pc_11ed, !insn.addr !20

dec_label_pc_11ed:                                ; preds = %dec_label_pc_11e0
  %5 = load i64, i64* inttoptr (i64 16376 to i64*), align 8, !insn.addr !21
  %6 = icmp eq i64 %5, 0, !insn.addr !21
  br i1 %6, label %dec_label_pc_1207, label %dec_label_pc_11fb, !insn.addr !22

dec_label_pc_11fb:                                ; preds = %dec_label_pc_11ed
  %7 = load i64, i64* inttoptr (i64 16392 to i64*), align 8, !insn.addr !23
  %8 = inttoptr i64 %7 to i64*, !insn.addr !24
  call void @__cxa_finalize(i64* %8), !insn.addr !24
  br label %dec_label_pc_1207, !insn.addr !24

dec_label_pc_1207:                                ; preds = %dec_label_pc_11fb, %dec_label_pc_11ed
  %9 = call i64 @deregister_tm_clones(), !insn.addr !25
  store i8 1, i8* bitcast (i64* @global_var_4010 to i8*), align 8, !insn.addr !26
  ret i64 %9, !insn.addr !27

dec_label_pc_1218:                                ; preds = %dec_label_pc_11e0
  ret i64 %1, !insn.addr !28
}

define i64 @frame_dummy() local_unnamed_addr {
dec_label_pc_1220:
  %0 = call i64 @register_tm_clones(), !insn.addr !29
  ret i64 %0, !insn.addr !29
}

define i64 @function_bad() local_unnamed_addr {
dec_label_pc_1229:
  %rax.0.reg2mem = alloca i64, !insn.addr !30
  %stack_var_-280 = alloca i64, align 8
  %stack_var_-328 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !31
  %1 = bitcast i64* %stack_var_-280 to i8*, !insn.addr !32
  %2 = bitcast i64* %stack_var_-328 to %random_data*, !insn.addr !32
  %3 = call i32 @initstate_r(i32 12345, i8* nonnull %1, i32 256, %random_data* nonnull %2), !insn.addr !32
  %4 = call i32 @srandom_r(i32 12345, %random_data* nonnull %2), !insn.addr !33
  %5 = call i64 @__readfsqword(i64 40), !insn.addr !34
  %6 = icmp eq i64 %0, %5, !insn.addr !34
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !35
  br i1 %6, label %dec_label_pc_12a0, label %dec_label_pc_129b, !insn.addr !35

dec_label_pc_129b:                                ; preds = %dec_label_pc_1229
  call void @__stack_chk_fail(), !insn.addr !36
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !36
  br label %dec_label_pc_12a0, !insn.addr !36

dec_label_pc_12a0:                                ; preds = %dec_label_pc_129b, %dec_label_pc_1229
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !37
}

define i64 @function_good() local_unnamed_addr {
dec_label_pc_12a2:
  %rax.0.reg2mem = alloca i64, !insn.addr !38
  %.reg2mem = alloca i64, !insn.addr !38
  %stack_var_-296 = alloca i64, align 8
  %stack_var_-344 = alloca i64, align 8
  %stack_var_-356 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !39
  %1 = call %_IO_FILE* @fopen(i8* getelementptr inbounds ([13 x i8], [13 x i8]* @global_var_2006, i64 0, i64 0), i8* getelementptr inbounds ([2 x i8], [2 x i8]* @global_var_2004, i64 0, i64 0)), !insn.addr !40
  %2 = icmp eq %_IO_FILE* %1, null, !insn.addr !41
  br i1 %2, label %dec_label_pc_131f, label %dec_label_pc_12eb, !insn.addr !42

dec_label_pc_12eb:                                ; preds = %dec_label_pc_12a2
  %3 = call i32 @fread(i64* nonnull %stack_var_-356, i32 4, i32 1, %_IO_FILE* nonnull %1), !insn.addr !43
  %4 = call i32 @fclose(%_IO_FILE* nonnull %1), !insn.addr !44
  %.pre = load i64, i64* %stack_var_-356, align 8
  store i64 %.pre, i64* %.reg2mem, !insn.addr !45
  br label %dec_label_pc_1338, !insn.addr !45

dec_label_pc_131f:                                ; preds = %dec_label_pc_12a2
  %5 = call i32 @time(i32* null), !insn.addr !46
  %6 = call i32 @getpid(), !insn.addr !47
  %7 = xor i32 %6, %5, !insn.addr !48
  %8 = sext i32 %7 to i64, !insn.addr !49
  store i64 %8, i64* %stack_var_-356, align 8, !insn.addr !49
  store i64 %8, i64* %.reg2mem, !insn.addr !49
  br label %dec_label_pc_1338, !insn.addr !49

dec_label_pc_1338:                                ; preds = %dec_label_pc_131f, %dec_label_pc_12eb
  %.reload = load i64, i64* %.reg2mem, !insn.addr !50
  %9 = trunc i64 %.reload to i32, !insn.addr !50
  %10 = bitcast i64* %stack_var_-296 to i8*, !insn.addr !51
  %11 = bitcast i64* %stack_var_-344 to %random_data*, !insn.addr !51
  %12 = call i32 @initstate_r(i32 %9, i8* nonnull %10, i32 256, %random_data* nonnull %11), !insn.addr !51
  %13 = load i64, i64* %stack_var_-356, align 8, !insn.addr !52
  %14 = trunc i64 %13 to i32, !insn.addr !52
  %15 = call i32 @srandom_r(i32 %14, %random_data* nonnull %11), !insn.addr !53
  %16 = call i64 @__readfsqword(i64 40), !insn.addr !54
  %17 = icmp eq i64 %0, %16, !insn.addr !54
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !55
  br i1 %17, label %dec_label_pc_138c, label %dec_label_pc_1387, !insn.addr !55

dec_label_pc_1387:                                ; preds = %dec_label_pc_1338
  call void @__stack_chk_fail(), !insn.addr !56
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !56
  br label %dec_label_pc_138c, !insn.addr !56

dec_label_pc_138c:                                ; preds = %dec_label_pc_1387, %dec_label_pc_1338
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !57

; uselistorder directives
  uselistorder %_IO_FILE* %1, { 1, 0, 2 }
  uselistorder i64* %stack_var_-356, { 2, 3, 0, 1 }
  uselistorder i64* %.reg2mem, { 0, 2, 1 }
  uselistorder void ()* @__stack_chk_fail, { 1, 0, 2 }
  uselistorder i32 (i32, %random_data*)* @srandom_r, { 1, 0, 2 }
  uselistorder i32 (i32, i8*, i32, %random_data*)* @initstate_r, { 1, 0, 2 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_1392:
  %0 = call i64 @function_bad(), !insn.addr !58
  %1 = call i64 @function_good(), !insn.addr !59
  ret i64 0, !insn.addr !60

; uselistorder directives
  uselistorder i64 0, { 3, 0, 4, 5, 9, 10, 1, 12, 6, 2, 13, 7, 8, 11 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_13b8:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !61

; uselistorder directives
  uselistorder i32 1, { 1, 6, 9, 8, 7, 3, 2, 11, 10, 4, 0, 12, 5 }
}

declare i32 @fread(i64*, i32, i32, %_IO_FILE*) local_unnamed_addr

declare i32 @getpid() local_unnamed_addr

declare i32 @fclose(%_IO_FILE*) local_unnamed_addr

declare void @__stack_chk_fail() local_unnamed_addr

declare i32 @time(i32*) local_unnamed_addr

declare i32 @srandom_r(i32, %random_data*) local_unnamed_addr

declare %_IO_FILE* @fopen(i8*, i8*) local_unnamed_addr

declare i32 @initstate_r(i32, i8*, i32, %random_data*) local_unnamed_addr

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
!6 = !{i64 4276}
!7 = !{i64 4292}
!8 = !{i64 4308}
!9 = !{i64 4324}
!10 = !{i64 4340}
!11 = !{i64 4356}
!12 = !{i64 4372}
!13 = !{i64 4388}
!14 = !{i64 4404}
!15 = !{i64 4447}
!16 = !{i64 4453}
!17 = !{i64 4504}
!18 = !{i64 4568}
!19 = !{i64 4580}
!20 = !{i64 4587}
!21 = !{i64 4590}
!22 = !{i64 4601}
!23 = !{i64 4603}
!24 = !{i64 4610}
!25 = !{i64 4615}
!26 = !{i64 4620}
!27 = !{i64 4628}
!28 = !{i64 4632}
!29 = !{i64 4644}
!30 = !{i64 4649}
!31 = !{i64 4664}
!32 = !{i64 4719}
!33 = !{i64 4742}
!34 = !{i64 4752}
!35 = !{i64 4761}
!36 = !{i64 4763}
!37 = !{i64 4769}
!38 = !{i64 4770}
!39 = !{i64 4786}
!40 = !{i64 4821}
!41 = !{i64 4833}
!42 = !{i64 4841}
!43 = !{i64 4873}
!44 = !{i64 4888}
!45 = !{i64 4893}
!46 = !{i64 4900}
!47 = !{i64 4907}
!48 = !{i64 4912}
!49 = !{i64 4914}
!50 = !{i64 4920}
!51 = !{i64 4953}
!52 = !{i64 4958}
!53 = !{i64 4978}
!54 = !{i64 4988}
!55 = !{i64 4997}
!56 = !{i64 4999}
!57 = !{i64 5009}
!58 = !{i64 5023}
!59 = !{i64 5033}
!60 = !{i64 5044}
!61 = !{i64 5060}
