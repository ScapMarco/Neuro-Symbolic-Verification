source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

%_IO_FILE = type { i32 }

@global_var_4010 = global i64 0
@global_var_2008 = constant [23 x i8] c"Bad session token: %d\0A\00"
@global_var_2021 = constant [13 x i8] c"/dev/urandom\00"
@global_var_202e = constant [24 x i8] c"Good session token: %d\0A\00"
@global_var_2048 = constant [35 x i8] c"Good session token (fallback): %d\0A\00"
@0 = external global i32
@1 = internal constant [2 x i8] c"r\00"
@2 = constant i8* getelementptr inbounds ([2 x i8], [2 x i8]* @1, i64 0, i64 0)
@global_var_201f = constant [2 x i8] c"r\00"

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

define i32 @function_10d0(%_IO_FILE* %stream) local_unnamed_addr {
dec_label_pc_10d0:
  %0 = call i32 @fclose(%_IO_FILE* %stream), !insn.addr !8
  ret i32 %0, !insn.addr !8
}

define void @function_10e0() local_unnamed_addr {
dec_label_pc_10e0:
  call void @__stack_chk_fail(), !insn.addr !9
  ret void, !insn.addr !9
}

define i32 @function_10f0(i8* %format, ...) local_unnamed_addr {
dec_label_pc_10f0:
  %0 = call i32 (i8*, ...) @printf(i8* %format), !insn.addr !10
  ret i32 %0, !insn.addr !10
}

define void @function_1100(i32 %seed) local_unnamed_addr {
dec_label_pc_1100:
  call void @srand(i32 %seed), !insn.addr !11
  ret void, !insn.addr !11
}

define i32 @function_1110(i32* %timer) local_unnamed_addr {
dec_label_pc_1110:
  %0 = call i32 @time(i32* %timer), !insn.addr !12
  ret i32 %0, !insn.addr !12
}

define %_IO_FILE* @function_1120(i8* %filename, i8* %modes) local_unnamed_addr {
dec_label_pc_1120:
  %0 = call %_IO_FILE* @fopen(i8* %filename, i8* %modes), !insn.addr !13
  ret %_IO_FILE* %0, !insn.addr !13
}

define i32 @function_1130() local_unnamed_addr {
dec_label_pc_1130:
  %0 = call i32 @rand(), !insn.addr !14
  ret i32 %0, !insn.addr !14
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_1140:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !15
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !15
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !15
  %3 = call i32 @__libc_start_main(i64 4934, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !15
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

define i64 @my_random(i64 %arg1) local_unnamed_addr {
dec_label_pc_1229:
  %0 = call i32 @rand(), !insn.addr !30
  %1 = ashr i32 %0, 31, !insn.addr !31
  %2 = zext i32 %0 to i64, !insn.addr !32
  %3 = zext i32 %1 to i64, !insn.addr !32
  %4 = mul i64 %3, 4294967296, !insn.addr !32
  %5 = or i64 %4, %2, !insn.addr !32
  %6 = and i64 %arg1, 4294967295, !insn.addr !32
  %7 = srem i64 %5, %6, !insn.addr !32
  %8 = and i64 %7, 4294967295, !insn.addr !33
  ret i64 %8, !insn.addr !34
}

define i64 @function_bad() local_unnamed_addr {
dec_label_pc_1245:
  %0 = call i64 @my_random(i64 1000000), !insn.addr !35
  %1 = and i64 %0, 4294967295, !insn.addr !36
  %2 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([23 x i8], [23 x i8]* @global_var_2008, i64 0, i64 0), i64 %1), !insn.addr !37
  %3 = sext i32 %2 to i64, !insn.addr !37
  ret i64 %3, !insn.addr !38
}

define i64 @function_good() local_unnamed_addr {
dec_label_pc_127a:
  %rax.0.reg2mem = alloca i64, !insn.addr !39
  %stack_var_-32 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !40
  %1 = call %_IO_FILE* @fopen(i8* getelementptr inbounds ([13 x i8], [13 x i8]* @global_var_2021, i64 0, i64 0), i8* getelementptr inbounds ([2 x i8], [2 x i8]* @global_var_201f, i64 0, i64 0)), !insn.addr !41
  %2 = icmp eq %_IO_FILE* %1, null, !insn.addr !42
  br i1 %2, label %dec_label_pc_12fd, label %dec_label_pc_12b9, !insn.addr !43

dec_label_pc_12b9:                                ; preds = %dec_label_pc_127a
  %3 = call i32 @fread(i64* nonnull %stack_var_-32, i32 4, i32 1, %_IO_FILE* nonnull %1), !insn.addr !44
  %4 = call i32 @fclose(%_IO_FILE* nonnull %1), !insn.addr !45
  %5 = load i64, i64* %stack_var_-32, align 8, !insn.addr !46
  %6 = and i64 %5, 4294967295, !insn.addr !47
  %7 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([24 x i8], [24 x i8]* @global_var_202e, i64 0, i64 0), i64 %6), !insn.addr !48
  br label %dec_label_pc_132f, !insn.addr !49

dec_label_pc_12fd:                                ; preds = %dec_label_pc_127a
  %8 = call i32 @time(i32* null), !insn.addr !50
  call void @srand(i32 %8), !insn.addr !51
  %9 = call i32 @rand(), !insn.addr !52
  %10 = zext i32 %9 to i64, !insn.addr !53
  %11 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([35 x i8], [35 x i8]* @global_var_2048, i64 0, i64 0), i64 %10), !insn.addr !54
  br label %dec_label_pc_132f, !insn.addr !54

dec_label_pc_132f:                                ; preds = %dec_label_pc_12fd, %dec_label_pc_12b9
  %12 = call i64 @__readfsqword(i64 40), !insn.addr !55
  %13 = icmp eq i64 %0, %12, !insn.addr !55
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !56
  br i1 %13, label %dec_label_pc_1344, label %dec_label_pc_133f, !insn.addr !56

dec_label_pc_133f:                                ; preds = %dec_label_pc_132f
  call void @__stack_chk_fail(), !insn.addr !57
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !57
  br label %dec_label_pc_1344, !insn.addr !57

dec_label_pc_1344:                                ; preds = %dec_label_pc_133f, %dec_label_pc_132f
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !58

; uselistorder directives
  uselistorder %_IO_FILE* %1, { 1, 0, 2 }
  uselistorder i64* %stack_var_-32, { 1, 0 }
  uselistorder i32 ()* @rand, { 1, 0, 2 }
  uselistorder i32 (i8*, ...)* @printf, { 0, 2, 1, 3 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_1346:
  %0 = call i64 @function_bad(), !insn.addr !59
  %1 = call i64 @function_good(), !insn.addr !60
  ret i64 0, !insn.addr !61

; uselistorder directives
  uselistorder i64 0, { 2, 0, 8, 9, 10, 11, 3, 4, 12, 13, 14, 15, 17, 5, 1, 18, 6, 7, 16 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_136c:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !62

; uselistorder directives
  uselistorder i32 1, { 1, 4, 5, 2, 0, 6, 3 }
}

declare i32 @fread(i64*, i32, i32, %_IO_FILE*) local_unnamed_addr

declare i32 @fclose(%_IO_FILE*) local_unnamed_addr

declare void @__stack_chk_fail() local_unnamed_addr

declare i32 @printf(i8*, ...) local_unnamed_addr

declare void @srand(i32) local_unnamed_addr

declare i32 @time(i32*) local_unnamed_addr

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
!30 = !{i64 4664}
!31 = !{i64 4669}
!32 = !{i64 4670}
!33 = !{i64 4673}
!34 = !{i64 4676}
!35 = !{i64 4694}
!36 = !{i64 4705}
!37 = !{i64 4722}
!38 = !{i64 4729}
!39 = !{i64 4730}
!40 = !{i64 4742}
!41 = !{i64 4777}
!42 = !{i64 4786}
!43 = !{i64 4791}
!44 = !{i64 4817}
!45 = !{i64 4829}
!46 = !{i64 4834}
!47 = !{i64 4837}
!48 = !{i64 4854}
!49 = !{i64 4859}
!50 = !{i64 4866}
!51 = !{i64 4873}
!52 = !{i64 4878}
!53 = !{i64 4889}
!54 = !{i64 4906}
!55 = !{i64 4916}
!56 = !{i64 4925}
!57 = !{i64 4927}
!58 = !{i64 4933}
!59 = !{i64 4947}
!60 = !{i64 4957}
!61 = !{i64 4968}
!62 = !{i64 4984}
