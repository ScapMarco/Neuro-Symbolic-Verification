source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

%_IO_FILE = type { i32 }

@global_var_4010 = global i64 0
@global_var_2008 = constant [30 x i8] c"Bad session token generated: \00"
@global_var_2026 = constant [5 x i8] c"%02x\00"
@global_var_202b = constant [3 x i8] c"rb\00"
@global_var_202e = constant [13 x i8] c"/dev/urandom\00"
@global_var_2040 = constant [31 x i8] c"Good session token generated: \00"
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

define void @function_10c0(i64* %d) local_unnamed_addr {
dec_label_pc_10c0:
  call void @__cxa_finalize(i64* %d), !insn.addr !6
  ret void, !insn.addr !6
}

define i32 @function_10d0(i32 %c) local_unnamed_addr {
dec_label_pc_10d0:
  %0 = call i32 @putchar(i32 %c), !insn.addr !7
  ret i32 %0, !insn.addr !7
}

define i32 @function_10e0(i64* %ptr, i32 %size, i32 %n, %_IO_FILE* %stream) local_unnamed_addr {
dec_label_pc_10e0:
  %0 = call i32 @fread(i64* %ptr, i32 %size, i32 %n, %_IO_FILE* %stream), !insn.addr !8
  ret i32 %0, !insn.addr !8
}

define i32 @function_10f0(%_IO_FILE* %stream) local_unnamed_addr {
dec_label_pc_10f0:
  %0 = call i32 @fclose(%_IO_FILE* %stream), !insn.addr !9
  ret i32 %0, !insn.addr !9
}

define void @function_1100() local_unnamed_addr {
dec_label_pc_1100:
  call void @__stack_chk_fail(), !insn.addr !10
  ret void, !insn.addr !10
}

define i32 @function_1110(i8* %format, ...) local_unnamed_addr {
dec_label_pc_1110:
  %0 = call i32 (i8*, ...) @printf(i8* %format), !insn.addr !11
  ret i32 %0, !insn.addr !11
}

define void @function_1120(i32 %seed) local_unnamed_addr {
dec_label_pc_1120:
  call void @srand(i32 %seed), !insn.addr !12
  ret void, !insn.addr !12
}

define i32 @function_1130(i32* %timer) local_unnamed_addr {
dec_label_pc_1130:
  %0 = call i32 @time(i32* %timer), !insn.addr !13
  ret i32 %0, !insn.addr !13
}

define %_IO_FILE* @function_1140(i8* %filename, i8* %modes) local_unnamed_addr {
dec_label_pc_1140:
  %0 = call %_IO_FILE* @fopen(i8* %filename, i8* %modes), !insn.addr !14
  ret %_IO_FILE* %0, !insn.addr !14
}

define i32 @function_1150() local_unnamed_addr {
dec_label_pc_1150:
  %0 = call i32 @rand(), !insn.addr !15
  ret i32 %0, !insn.addr !15
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_1160:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !16
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !16
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !16
  %3 = call i32 @__libc_start_main(i64 5198, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !16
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

define i64 @random_fill(i64* %arg1, i64 %arg2) local_unnamed_addr {
dec_label_pc_1249:
  %storemerge1.reg2mem = alloca i64, !insn.addr !31
  %0 = ptrtoint i64* %arg1 to i64
  %1 = icmp eq i64 %arg2, 0, !insn.addr !32
  store i64 0, i64* %storemerge1.reg2mem, !insn.addr !33
  br i1 %1, label %dec_label_pc_12a3, label %dec_label_pc_1267, !insn.addr !33

dec_label_pc_1267:                                ; preds = %dec_label_pc_1249, %dec_label_pc_1267
  %storemerge1.reload = load i64, i64* %storemerge1.reg2mem
  %2 = call i32 @rand(), !insn.addr !34
  %3 = mul i64 %storemerge1.reload, 4, !insn.addr !35
  %4 = add i64 %3, %0, !insn.addr !36
  %5 = srem i32 %2, 256, !insn.addr !37
  %6 = inttoptr i64 %4 to i32*, !insn.addr !38
  store i32 %5, i32* %6, align 4, !insn.addr !38
  %7 = add nuw i64 %storemerge1.reload, 1, !insn.addr !39
  %exitcond = icmp eq i64 %7, %arg2
  store i64 %7, i64* %storemerge1.reg2mem, !insn.addr !33
  br i1 %exitcond, label %dec_label_pc_12a3, label %dec_label_pc_1267, !insn.addr !33

dec_label_pc_12a3:                                ; preds = %dec_label_pc_1267, %dec_label_pc_1249
  ret i64 %arg2, !insn.addr !40

; uselistorder directives
  uselistorder i64* %storemerge1.reg2mem, { 2, 0, 1 }
  uselistorder label %dec_label_pc_1267, { 1, 0 }
}

define i64 @function_bad() local_unnamed_addr {
dec_label_pc_12a7:
  %rax.0.reg2mem = alloca i64, !insn.addr !41
  %indvars.iv.reg2mem = alloca i64, !insn.addr !41
  %stack_var_-88 = alloca i64, align 8
  %stack_var_-8 = alloca i64, align 8
  %0 = ptrtoint i64* %stack_var_-8 to i64, !insn.addr !42
  %1 = call i64 @__readfsqword(i64 40), !insn.addr !43
  %2 = call i64 @random_fill(i64* nonnull %stack_var_-88, i64 16), !insn.addr !44
  %3 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([30 x i8], [30 x i8]* @global_var_2008, i64 0, i64 0)), !insn.addr !45
  %4 = add i64 %0, -80, !insn.addr !46
  store i64 0, i64* %indvars.iv.reg2mem
  br label %dec_label_pc_12f0

dec_label_pc_12f0:                                ; preds = %dec_label_pc_12f0, %dec_label_pc_12a7
  %indvars.iv.reload = load i64, i64* %indvars.iv.reg2mem
  %5 = mul i64 %indvars.iv.reload, 4, !insn.addr !46
  %6 = add i64 %4, %5, !insn.addr !46
  %7 = inttoptr i64 %6 to i32*, !insn.addr !46
  %8 = load i32, i32* %7, align 4, !insn.addr !46
  %9 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([5 x i8], [5 x i8]* @global_var_2026, i64 0, i64 0), i32 %8), !insn.addr !47
  %indvars.iv.next = add nuw nsw i64 %indvars.iv.reload, 1
  %exitcond = icmp eq i64 %indvars.iv.next, 16
  store i64 %indvars.iv.next, i64* %indvars.iv.reg2mem, !insn.addr !48
  br i1 %exitcond, label %dec_label_pc_1319, label %dec_label_pc_12f0, !insn.addr !48

dec_label_pc_1319:                                ; preds = %dec_label_pc_12f0
  %10 = call i32 @putchar(i32 10), !insn.addr !49
  %11 = call i64 @__readfsqword(i64 40), !insn.addr !50
  %12 = icmp eq i64 %1, %11, !insn.addr !50
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !51
  br i1 %12, label %dec_label_pc_1338, label %dec_label_pc_1333, !insn.addr !51

dec_label_pc_1333:                                ; preds = %dec_label_pc_1319
  call void @__stack_chk_fail(), !insn.addr !52
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !52
  br label %dec_label_pc_1338, !insn.addr !52

dec_label_pc_1338:                                ; preds = %dec_label_pc_1333, %dec_label_pc_1319
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !53

; uselistorder directives
  uselistorder i64* %indvars.iv.reg2mem, { 1, 0, 2 }
}

define i64 @function_good() local_unnamed_addr {
dec_label_pc_133a:
  %rax.0.reg2mem = alloca i64, !insn.addr !54
  %indvars.iv.reg2mem = alloca i64, !insn.addr !54
  %.pre-phi.reg2mem = alloca i64, !insn.addr !54
  %indvars.iv6.reg2mem = alloca i64, !insn.addr !54
  %stack_var_-88 = alloca i64, align 8
  %stack_var_-8 = alloca i64, align 8
  %0 = ptrtoint i64* %stack_var_-8 to i64, !insn.addr !55
  %1 = call i64 @__readfsqword(i64 40), !insn.addr !56
  %2 = call %_IO_FILE* @fopen(i8* getelementptr inbounds ([13 x i8], [13 x i8]* @global_var_202e, i64 0, i64 0), i8* getelementptr inbounds ([3 x i8], [3 x i8]* @global_var_202b, i64 0, i64 0)), !insn.addr !57
  %3 = icmp eq %_IO_FILE* %2, null, !insn.addr !58
  br i1 %3, label %dec_label_pc_13a4, label %dec_label_pc_1379, !insn.addr !59

dec_label_pc_1379:                                ; preds = %dec_label_pc_133a
  %4 = call i32 @fread(i64* nonnull %stack_var_-88, i32 1, i32 16, %_IO_FILE* nonnull %2), !insn.addr !60
  %5 = call i32 @fclose(%_IO_FILE* nonnull %2), !insn.addr !61
  %.pre = add i64 %0, -80, !insn.addr !62
  store i64 %.pre, i64* %.pre-phi.reg2mem, !insn.addr !63
  br label %dec_label_pc_13e7, !insn.addr !63

dec_label_pc_13a4:                                ; preds = %dec_label_pc_133a
  %6 = call i32 @time(i32* null), !insn.addr !64
  call void @srand(i32 %6), !insn.addr !65
  %7 = add i64 %0, -80
  store i64 0, i64* %indvars.iv6.reg2mem
  br label %dec_label_pc_13be

dec_label_pc_13be:                                ; preds = %dec_label_pc_13be, %dec_label_pc_13a4
  %indvars.iv6.reload = load i64, i64* %indvars.iv6.reg2mem
  %8 = call i32 @rand(), !insn.addr !66
  %9 = srem i32 %8, 256, !insn.addr !67
  %10 = mul i64 %indvars.iv6.reload, 4, !insn.addr !68
  %11 = add i64 %10, %7, !insn.addr !68
  %12 = inttoptr i64 %11 to i32*, !insn.addr !68
  store i32 %9, i32* %12, align 4, !insn.addr !68
  %indvars.iv.next7 = add nuw nsw i64 %indvars.iv6.reload, 1
  %exitcond8 = icmp eq i64 %indvars.iv.next7, 16
  store i64 %indvars.iv.next7, i64* %indvars.iv6.reg2mem, !insn.addr !69
  store i64 %7, i64* %.pre-phi.reg2mem, !insn.addr !69
  br i1 %exitcond8, label %dec_label_pc_13e7, label %dec_label_pc_13be, !insn.addr !69

dec_label_pc_13e7:                                ; preds = %dec_label_pc_13be, %dec_label_pc_1379
  %.pre-phi.reload = load i64, i64* %.pre-phi.reg2mem
  %13 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([31 x i8], [31 x i8]* @global_var_2040, i64 0, i64 0)), !insn.addr !70
  store i64 0, i64* %indvars.iv.reg2mem
  br label %dec_label_pc_1404

dec_label_pc_1404:                                ; preds = %dec_label_pc_1404, %dec_label_pc_13e7
  %indvars.iv.reload = load i64, i64* %indvars.iv.reg2mem
  %14 = mul i64 %indvars.iv.reload, 4, !insn.addr !62
  %15 = add i64 %14, %.pre-phi.reload, !insn.addr !62
  %16 = inttoptr i64 %15 to i32*, !insn.addr !62
  %17 = load i32, i32* %16, align 4, !insn.addr !62
  %18 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([5 x i8], [5 x i8]* @global_var_2026, i64 0, i64 0), i32 %17), !insn.addr !71
  %indvars.iv.next = add nuw nsw i64 %indvars.iv.reload, 1
  %exitcond = icmp eq i64 %indvars.iv.next, 16
  store i64 %indvars.iv.next, i64* %indvars.iv.reg2mem, !insn.addr !72
  br i1 %exitcond, label %dec_label_pc_142d, label %dec_label_pc_1404, !insn.addr !72

dec_label_pc_142d:                                ; preds = %dec_label_pc_1404
  %19 = call i32 @putchar(i32 10), !insn.addr !73
  %20 = call i64 @__readfsqword(i64 40), !insn.addr !74
  %21 = icmp eq i64 %1, %20, !insn.addr !74
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !75
  br i1 %21, label %dec_label_pc_144c, label %dec_label_pc_1447, !insn.addr !75

dec_label_pc_1447:                                ; preds = %dec_label_pc_142d
  call void @__stack_chk_fail(), !insn.addr !76
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !76
  br label %dec_label_pc_144c, !insn.addr !76

dec_label_pc_144c:                                ; preds = %dec_label_pc_1447, %dec_label_pc_142d
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !77

; uselistorder directives
  uselistorder %_IO_FILE* %2, { 1, 0, 2 }
  uselistorder i64 %0, { 1, 0 }
  uselistorder i64* %indvars.iv6.reg2mem, { 1, 0, 2 }
  uselistorder i64* %indvars.iv.reg2mem, { 1, 0, 2 }
  uselistorder i32 (i32)* @putchar, { 1, 0, 2 }
  uselistorder i32 (i8*, ...)* @printf, { 3, 1, 2, 0, 4 }
  uselistorder i64 16, { 1, 0, 2, 3 }
  uselistorder i64 1, { 1, 0, 2, 3 }
  uselistorder i32 ()* @rand, { 1, 0, 2 }
  uselistorder i64 -80, { 1, 0, 2 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_144e:
  %0 = call i64 @function_bad(), !insn.addr !78
  %1 = call i64 @function_good(), !insn.addr !79
  ret i64 0, !insn.addr !80

; uselistorder directives
  uselistorder i64 0, { 7, 0, 1, 10, 11, 2, 12, 13, 14, 15, 3, 16, 17, 4, 18, 19, 5, 9, 21, 8, 6, 22, 20 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_1474:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !81

; uselistorder directives
  uselistorder i32 1, { 1, 10, 12, 11, 5, 4, 3, 2, 14, 13, 7, 6, 8, 0, 15, 9 }
}

declare i32 @putchar(i32) local_unnamed_addr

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
!31 = !{i64 4681}
!32 = !{i64 4765}
!33 = !{i64 4769}
!34 = !{i64 4711}
!35 = !{i64 4722}
!36 = !{i64 4734}
!37 = !{i64 4750}
!38 = !{i64 4754}
!39 = !{i64 4756}
!40 = !{i64 4774}
!41 = !{i64 4775}
!42 = !{i64 4780}
!43 = !{i64 4787}
!44 = !{i64 4814}
!45 = !{i64 4834}
!46 = !{i64 4853}
!47 = !{i64 4874}
!48 = !{i64 4887}
!49 = !{i64 4894}
!50 = !{i64 4904}
!51 = !{i64 4913}
!52 = !{i64 4915}
!53 = !{i64 4921}
!54 = !{i64 4922}
!55 = !{i64 4927}
!56 = !{i64 4934}
!57 = !{i64 4969}
!58 = !{i64 4978}
!59 = !{i64 4983}
!60 = !{i64 5009}
!61 = !{i64 5021}
!62 = !{i64 5129}
!63 = !{i64 5026}
!64 = !{i64 5033}
!65 = !{i64 5040}
!66 = !{i64 5054}
!67 = !{i64 5074}
!68 = !{i64 5081}
!69 = !{i64 5093}
!70 = !{i64 5110}
!71 = !{i64 5150}
!72 = !{i64 5163}
!73 = !{i64 5170}
!74 = !{i64 5180}
!75 = !{i64 5189}
!76 = !{i64 5191}
!77 = !{i64 5197}
!78 = !{i64 5211}
!79 = !{i64 5221}
!80 = !{i64 5232}
!81 = !{i64 5248}
