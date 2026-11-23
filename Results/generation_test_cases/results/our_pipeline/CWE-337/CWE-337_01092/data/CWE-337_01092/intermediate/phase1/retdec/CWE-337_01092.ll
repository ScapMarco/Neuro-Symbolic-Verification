source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

%_IO_FILE = type { i32 }

@global_var_4010 = global i64 0
@global_var_2008 = constant [21 x i8] c"Bad seed result: %d\0A\00"
@global_var_201f = constant [13 x i8] c"/dev/urandom\00"
@global_var_202c = constant [22 x i8] c"Good seed result: %d\0A\00"
@global_var_2048 = constant [31 x i8] c"Fallback good seed result: %d\0A\00"
@0 = external global i32
@1 = internal constant [2 x i8] c"r\00"
@2 = constant i8* getelementptr inbounds ([2 x i8], [2 x i8]* @1, i64 0, i64 0)
@global_var_201d = constant [2 x i8] c"r\00"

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

define void @function_10c0(i64* %d) local_unnamed_addr {
dec_label_pc_10c0:
  call void @__cxa_finalize(i64* %d), !insn.addr !6
  ret void, !insn.addr !6
}

define void @function_10d0(i32 %seed) local_unnamed_addr {
dec_label_pc_10d0:
  call void @srandom(i32 %seed), !insn.addr !7
  ret void, !insn.addr !7
}

define i32 @function_10e0(i64* %ptr, i32 %size, i32 %n, %_IO_FILE* %stream) local_unnamed_addr {
dec_label_pc_10e0:
  %0 = call i32 @fread(i64* %ptr, i32 %size, i32 %n, %_IO_FILE* %stream), !insn.addr !8
  ret i32 %0, !insn.addr !8
}

define i32 @function_10f0() local_unnamed_addr {
dec_label_pc_10f0:
  %0 = call i32 @getpid(), !insn.addr !9
  ret i32 %0, !insn.addr !9
}

define i32 @function_1100(%_IO_FILE* %stream) local_unnamed_addr {
dec_label_pc_1100:
  %0 = call i32 @fclose(%_IO_FILE* %stream), !insn.addr !10
  ret i32 %0, !insn.addr !10
}

define void @function_1110() local_unnamed_addr {
dec_label_pc_1110:
  call void @__stack_chk_fail(), !insn.addr !11
  ret void, !insn.addr !11
}

define i32 @function_1120(i8* %format, ...) local_unnamed_addr {
dec_label_pc_1120:
  %0 = call i32 (i8*, ...) @printf(i8* %format), !insn.addr !12
  ret i32 %0, !insn.addr !12
}

define i32 @function_1130(i32* %timer) local_unnamed_addr {
dec_label_pc_1130:
  %0 = call i32 @time(i32* %timer), !insn.addr !13
  ret i32 %0, !insn.addr !13
}

define i32 @function_1140() local_unnamed_addr {
dec_label_pc_1140:
  %0 = call i32 @random(), !insn.addr !14
  ret i32 %0, !insn.addr !14
}

define %_IO_FILE* @function_1150(i8* %filename, i8* %modes) local_unnamed_addr {
dec_label_pc_1150:
  %0 = call %_IO_FILE* @fopen(i8* %filename, i8* %modes), !insn.addr !15
  ret %_IO_FILE* %0, !insn.addr !15
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_1160:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !16
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !16
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !16
  %3 = call i32 @__libc_start_main(i64 4975, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !16
  %4 = call i64 @__asm_hlt(), !insn.addr !17
  unreachable, !insn.addr !17
}

define i64 @deregister_tm_clones() local_unnamed_addr {
dec_label_pc_1190:
  ret i64 ptrtoint (i64* @global_var_4010 to i64), !insn.addr !18
}

define i64 @register_tm_clones() local_unnamed_addr {
dec_label_pc_11c0:
  ret i64 0, !insn.addr !19
}

define i64 @__do_global_dtors_aux() local_unnamed_addr {
dec_label_pc_1200:
  %0 = alloca i64
  %1 = load i64, i64* %0
  %2 = load i8, i8* bitcast (i64* @global_var_4010 to i8*), align 8, !insn.addr !20
  %3 = icmp eq i8 %2, 0, !insn.addr !20
  %4 = icmp eq i1 %3, false, !insn.addr !21
  br i1 %4, label %dec_label_pc_1238, label %dec_label_pc_120d, !insn.addr !21

dec_label_pc_120d:                                ; preds = %dec_label_pc_1200
  %5 = load i64, i64* inttoptr (i64 16376 to i64*), align 8, !insn.addr !22
  %6 = icmp eq i64 %5, 0, !insn.addr !22
  br i1 %6, label %dec_label_pc_1227, label %dec_label_pc_121b, !insn.addr !23

dec_label_pc_121b:                                ; preds = %dec_label_pc_120d
  %7 = load i64, i64* inttoptr (i64 16392 to i64*), align 8, !insn.addr !24
  %8 = inttoptr i64 %7 to i64*, !insn.addr !25
  call void @__cxa_finalize(i64* %8), !insn.addr !25
  br label %dec_label_pc_1227, !insn.addr !25

dec_label_pc_1227:                                ; preds = %dec_label_pc_121b, %dec_label_pc_120d
  %9 = call i64 @deregister_tm_clones(), !insn.addr !26
  store i8 1, i8* bitcast (i64* @global_var_4010 to i8*), align 8, !insn.addr !27
  ret i64 %9, !insn.addr !28

dec_label_pc_1238:                                ; preds = %dec_label_pc_1200
  ret i64 %1, !insn.addr !29
}

define i64 @frame_dummy() local_unnamed_addr {
dec_label_pc_1240:
  %0 = call i64 @register_tm_clones(), !insn.addr !30
  ret i64 %0, !insn.addr !30
}

define i64 @function_bad() local_unnamed_addr {
dec_label_pc_1249:
  call void @srandom(i32 12345), !insn.addr !31
  %0 = call i32 @random(), !insn.addr !32
  %1 = zext i32 %0 to i64, !insn.addr !33
  %2 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([21 x i8], [21 x i8]* @global_var_2008, i64 0, i64 0), i64 %1), !insn.addr !34
  %3 = sext i32 %2 to i64, !insn.addr !34
  ret i64 %3, !insn.addr !35
}

define i64 @function_good() local_unnamed_addr {
dec_label_pc_1283:
  %rax.0.reg2mem = alloca i64, !insn.addr !36
  %stack_var_-52 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !37
  %1 = call %_IO_FILE* @fopen(i8* getelementptr inbounds ([13 x i8], [13 x i8]* @global_var_201f, i64 0, i64 0), i8* getelementptr inbounds ([2 x i8], [2 x i8]* @global_var_201d, i64 0, i64 0)), !insn.addr !38
  %2 = icmp eq %_IO_FILE* %1, null, !insn.addr !39
  br i1 %2, label %dec_label_pc_1319, label %dec_label_pc_12c3, !insn.addr !40

dec_label_pc_12c3:                                ; preds = %dec_label_pc_1283
  %3 = call i32 @fread(i64* nonnull %stack_var_-52, i32 4, i32 1, %_IO_FILE* nonnull %1), !insn.addr !41
  %4 = call i32 @fclose(%_IO_FILE* nonnull %1), !insn.addr !42
  %5 = load i64, i64* %stack_var_-52, align 8, !insn.addr !43
  %6 = trunc i64 %5 to i32, !insn.addr !43
  call void @srandom(i32 %6), !insn.addr !44
  %7 = call i32 @random(), !insn.addr !45
  %8 = zext i32 %7 to i64, !insn.addr !46
  %9 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([22 x i8], [22 x i8]* @global_var_202c, i64 0, i64 0), i64 %8), !insn.addr !47
  br label %dec_label_pc_1354, !insn.addr !48

dec_label_pc_1319:                                ; preds = %dec_label_pc_1283
  %10 = call i32 @time(i32* null), !insn.addr !49
  %11 = call i32 @getpid(), !insn.addr !50
  %12 = xor i32 %11, %10, !insn.addr !51
  call void @srandom(i32 %12), !insn.addr !52
  %13 = call i32 @random(), !insn.addr !53
  %14 = zext i32 %13 to i64, !insn.addr !54
  %15 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([31 x i8], [31 x i8]* @global_var_2048, i64 0, i64 0), i64 %14), !insn.addr !55
  br label %dec_label_pc_1354, !insn.addr !55

dec_label_pc_1354:                                ; preds = %dec_label_pc_1319, %dec_label_pc_12c3
  %16 = call i64 @__readfsqword(i64 40), !insn.addr !56
  %17 = icmp eq i64 %0, %16, !insn.addr !56
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !57
  br i1 %17, label %dec_label_pc_1369, label %dec_label_pc_1364, !insn.addr !57

dec_label_pc_1364:                                ; preds = %dec_label_pc_1354
  call void @__stack_chk_fail(), !insn.addr !58
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !58
  br label %dec_label_pc_1369, !insn.addr !58

dec_label_pc_1369:                                ; preds = %dec_label_pc_1364, %dec_label_pc_1354
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !59

; uselistorder directives
  uselistorder %_IO_FILE* %1, { 1, 0, 2 }
  uselistorder i64* %stack_var_-52, { 1, 0 }
  uselistorder i32 (i8*, ...)* @printf, { 0, 2, 1, 3 }
  uselistorder i32 ()* @random, { 1, 2, 0, 3 }
  uselistorder void (i32)* @srandom, { 2, 1, 0, 3 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_136f:
  %0 = call i64 @function_bad(), !insn.addr !60
  %1 = call i64 @function_good(), !insn.addr !61
  ret i64 0, !insn.addr !62

; uselistorder directives
  uselistorder i64 0, { 2, 0, 8, 9, 10, 11, 3, 4, 12, 13, 14, 15, 17, 5, 1, 18, 6, 7, 16 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_1394:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !63

; uselistorder directives
  uselistorder i32 1, { 1, 4, 5, 2, 0, 6, 3 }
}

declare void @srandom(i32) local_unnamed_addr

declare i32 @fread(i64*, i32, i32, %_IO_FILE*) local_unnamed_addr

declare i32 @getpid() local_unnamed_addr

declare i32 @fclose(%_IO_FILE*) local_unnamed_addr

declare void @__stack_chk_fail() local_unnamed_addr

declare i32 @printf(i8*, ...) local_unnamed_addr

declare i32 @time(i32*) local_unnamed_addr

declare i32 @random() local_unnamed_addr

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
!6 = !{i64 4292}
!7 = !{i64 4308}
!8 = !{i64 4324}
!9 = !{i64 4340}
!10 = !{i64 4356}
!11 = !{i64 4372}
!12 = !{i64 4388}
!13 = !{i64 4404}
!14 = !{i64 4420}
!15 = !{i64 4436}
!16 = !{i64 4479}
!17 = !{i64 4485}
!18 = !{i64 4536}
!19 = !{i64 4600}
!20 = !{i64 4612}
!21 = !{i64 4619}
!22 = !{i64 4622}
!23 = !{i64 4633}
!24 = !{i64 4635}
!25 = !{i64 4642}
!26 = !{i64 4647}
!27 = !{i64 4652}
!28 = !{i64 4660}
!29 = !{i64 4664}
!30 = !{i64 4676}
!31 = !{i64 4698}
!32 = !{i64 4703}
!33 = !{i64 4714}
!34 = !{i64 4731}
!35 = !{i64 4738}
!36 = !{i64 4739}
!37 = !{i64 4752}
!38 = !{i64 4787}
!39 = !{i64 4796}
!40 = !{i64 4801}
!41 = !{i64 4827}
!42 = !{i64 4839}
!43 = !{i64 4844}
!44 = !{i64 4849}
!45 = !{i64 4854}
!46 = !{i64 4865}
!47 = !{i64 4882}
!48 = !{i64 4887}
!49 = !{i64 4894}
!50 = !{i64 4901}
!51 = !{i64 4906}
!52 = !{i64 4910}
!53 = !{i64 4915}
!54 = !{i64 4926}
!55 = !{i64 4943}
!56 = !{i64 4953}
!57 = !{i64 4962}
!58 = !{i64 4964}
!59 = !{i64 4974}
!60 = !{i64 4988}
!61 = !{i64 4998}
!62 = !{i64 5009}
!63 = !{i64 5024}
