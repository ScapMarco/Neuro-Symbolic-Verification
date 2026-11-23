source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

%_IO_FILE = type { i32 }

@global_var_2008 = constant [14 x i8] c"setgid failed\00"
@global_var_2018 = constant [31 x i8] c"Privileges dropped to gid: %d\0A\00"
@global_var_2037 = constant [22 x i8] c"Running with gid: %d\0A\00"
@global_var_204d = constant [3 x i8] c"%s\00"
@global_var_2050 = constant [26 x i8] c"Failed to drop privileges\00"
@global_var_206a = constant [17 x i8] c"Usage: %s <gid>\0A\00"
@0 = external global i32
@global_var_4028 = local_unnamed_addr global i8 0
@global_var_400 = global i32 0
@global_var_4020 = local_unnamed_addr global %_IO_FILE* null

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

define void @function_10d0(i64* %ptr) local_unnamed_addr {
dec_label_pc_10d0:
  call void @free(i64* %ptr), !insn.addr !7
  ret void, !insn.addr !7
}

define i32 @function_10e0(i8* %format, ...) local_unnamed_addr {
dec_label_pc_10e0:
  %0 = call i32 (i8*, ...) @printf(i8* %format), !insn.addr !8
  ret i32 %0, !insn.addr !8
}

define i32 @function_10f0() local_unnamed_addr {
dec_label_pc_10f0:
  %0 = call i32 @geteuid(), !insn.addr !9
  ret i32 %0, !insn.addr !9
}

define i32 @function_1100(%_IO_FILE* %stream, i8* %format, ...) local_unnamed_addr {
dec_label_pc_1100:
  %0 = call i32 (%_IO_FILE*, i8*, ...) @fprintf(%_IO_FILE* %stream, i8* %format), !insn.addr !10
  ret i32 %0, !insn.addr !10
}

define i64* @function_1110(i32 %size) local_unnamed_addr {
dec_label_pc_1110:
  %0 = call i64* @malloc(i32 %size), !insn.addr !11
  ret i64* %0, !insn.addr !11
}

define i32 @function_1120(i32 %gid) local_unnamed_addr {
dec_label_pc_1120:
  %0 = call i32 @setgid(i32 %gid), !insn.addr !12
  ret i32 %0, !insn.addr !12
}

define void @function_1130(i8* %s) local_unnamed_addr {
dec_label_pc_1130:
  call void @perror(i8* %s), !insn.addr !13
  ret void, !insn.addr !13
}

define i32 @function_1140(i8* %nptr) local_unnamed_addr {
dec_label_pc_1140:
  %0 = call i32 @atoi(i8* %nptr), !insn.addr !14
  ret i32 %0, !insn.addr !14
}

define i32 @function_1150(i8* %s, i8* %format, ...) local_unnamed_addr {
dec_label_pc_1150:
  %0 = call i32 (i8*, i8*, ...) @sprintf(i8* %s, i8* %format), !insn.addr !15
  ret i32 %0, !insn.addr !15
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_1160:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !16
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !16
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !16
  %3 = call i32 @__libc_start_main(i64 5077, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !16
  %4 = call i64 @__asm_hlt(), !insn.addr !17
  unreachable, !insn.addr !17
}

define i64 @deregister_tm_clones() local_unnamed_addr {
dec_label_pc_1190:
  ret i64 16400, !insn.addr !18
}

define i64 @register_tm_clones() local_unnamed_addr {
dec_label_pc_11c0:
  ret i64 0, !insn.addr !19
}

define i64 @__do_global_dtors_aux() local_unnamed_addr {
dec_label_pc_1200:
  %0 = alloca i64
  %1 = load i64, i64* %0
  %2 = load i8, i8* @global_var_4028, align 1, !insn.addr !20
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
  store i8 1, i8* @global_var_4028, align 1, !insn.addr !27
  ret i64 %9, !insn.addr !28

dec_label_pc_1238:                                ; preds = %dec_label_pc_1200
  ret i64 %1, !insn.addr !29

; uselistorder directives
  uselistorder i8 0, { 1, 0 }
  uselistorder i8* @global_var_4028, { 1, 0 }
}

define i64 @frame_dummy() local_unnamed_addr {
dec_label_pc_1240:
  %0 = call i64 @register_tm_clones(), !insn.addr !30
  ret i64 %0, !insn.addr !30
}

define i64 @setgid_wrapper(i64 %arg1) local_unnamed_addr {
dec_label_pc_1249:
  %rax.0.reg2mem = alloca i64, !insn.addr !31
  %0 = trunc i64 %arg1 to i32, !insn.addr !32
  %1 = call i32 @setgid(i32 %0), !insn.addr !33
  %2 = icmp eq i32 %1, 0, !insn.addr !34
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !35
  br i1 %2, label %dec_label_pc_1275, label %dec_label_pc_1266, !insn.addr !35

dec_label_pc_1266:                                ; preds = %dec_label_pc_1249
  call void @perror(i8* getelementptr inbounds ([14 x i8], [14 x i8]* @global_var_2008, i64 0, i64 0)), !insn.addr !36
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !36
  br label %dec_label_pc_1275, !insn.addr !36

dec_label_pc_1275:                                ; preds = %dec_label_pc_1266, %dec_label_pc_1249
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !37
}

define i64 @function_bad(i64 %arg1) local_unnamed_addr {
dec_label_pc_1278:
  %rax.0.reg2mem = alloca i64, !insn.addr !38
  %0 = call i32 @geteuid(), !insn.addr !39
  %1 = sext i32 %0 to i64, !insn.addr !39
  %2 = icmp eq i32 %0, 0, !insn.addr !40
  %3 = icmp eq i1 %2, false, !insn.addr !41
  store i64 %1, i64* %rax.0.reg2mem, !insn.addr !41
  br i1 %3, label %dec_label_pc_1313, label %dec_label_pc_1296, !insn.addr !41

dec_label_pc_1296:                                ; preds = %dec_label_pc_1278
  %4 = and i64 %arg1, 4294967295
  %5 = call i64 @setgid_wrapper(i64 %4), !insn.addr !42
  %6 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([31 x i8], [31 x i8]* @global_var_2018, i64 0, i64 0), i64 %4), !insn.addr !43
  %7 = call i64* @malloc(i32 ptrtoint (i32* @global_var_400 to i32)), !insn.addr !44
  %8 = ptrtoint i64* %7 to i64, !insn.addr !44
  %9 = icmp eq i64* %7, null, !insn.addr !45
  store i64 %8, i64* %rax.0.reg2mem, !insn.addr !46
  br i1 %9, label %dec_label_pc_1313, label %dec_label_pc_12ce, !insn.addr !46

dec_label_pc_12ce:                                ; preds = %dec_label_pc_1296
  %10 = bitcast i64* %7 to i8*
  %11 = call i32 (i8*, i8*, ...) @sprintf(i8* %10, i8* getelementptr inbounds ([22 x i8], [22 x i8]* @global_var_2037, i64 0, i64 0), i64 %4), !insn.addr !47
  %12 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([3 x i8], [3 x i8]* @global_var_204d, i64 0, i64 0), i64* nonnull %7), !insn.addr !48
  call void @free(i64* nonnull %7), !insn.addr !49
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !49
  br label %dec_label_pc_1313, !insn.addr !49

dec_label_pc_1313:                                ; preds = %dec_label_pc_12ce, %dec_label_pc_1296, %dec_label_pc_1278
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !50

; uselistorder directives
  uselistorder i64* %7, { 1, 0, 3, 2, 4 }
}

define i64 @function_good(i64 %arg1) local_unnamed_addr {
dec_label_pc_1316:
  %rax.0.reg2mem = alloca i64, !insn.addr !51
  %0 = call i32 @geteuid(), !insn.addr !52
  %1 = sext i32 %0 to i64, !insn.addr !52
  %2 = icmp eq i32 %0, 0, !insn.addr !53
  %3 = icmp eq i1 %2, false, !insn.addr !54
  store i64 %1, i64* %rax.0.reg2mem, !insn.addr !54
  br i1 %3, label %dec_label_pc_13d2, label %dec_label_pc_1338, !insn.addr !54

dec_label_pc_1338:                                ; preds = %dec_label_pc_1316
  %sext = mul i64 %arg1, 4294967296
  %4 = ashr exact i64 %sext, 32, !insn.addr !55
  %5 = and i64 %4, 4294967295, !insn.addr !56
  %6 = call i64 @setgid_wrapper(i64 %5), !insn.addr !57
  %7 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([31 x i8], [31 x i8]* @global_var_2018, i64 0, i64 0), i64 %5), !insn.addr !58
  %8 = trunc i64 %4 to i32, !insn.addr !59
  %9 = call i32 @setgid(i32 %8), !insn.addr !60
  %10 = icmp eq i32 %9, 0, !insn.addr !61
  br i1 %10, label %dec_label_pc_1378, label %dec_label_pc_1369, !insn.addr !62

dec_label_pc_1369:                                ; preds = %dec_label_pc_1338
  call void @perror(i8* getelementptr inbounds ([26 x i8], [26 x i8]* @global_var_2050, i64 0, i64 0)), !insn.addr !63
  br label %dec_label_pc_1378, !insn.addr !63

dec_label_pc_1378:                                ; preds = %dec_label_pc_1369, %dec_label_pc_1338
  %11 = call i64* @malloc(i32 ptrtoint (i32* @global_var_400 to i32)), !insn.addr !64
  %12 = ptrtoint i64* %11 to i64, !insn.addr !64
  %13 = icmp eq i64* %11, null, !insn.addr !65
  store i64 %12, i64* %rax.0.reg2mem, !insn.addr !66
  br i1 %13, label %dec_label_pc_13d2, label %dec_label_pc_138d, !insn.addr !66

dec_label_pc_138d:                                ; preds = %dec_label_pc_1378
  %14 = bitcast i64* %11 to i8*
  %15 = call i32 (i8*, i8*, ...) @sprintf(i8* %14, i8* getelementptr inbounds ([22 x i8], [22 x i8]* @global_var_2037, i64 0, i64 0), i64 %5), !insn.addr !67
  %16 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([3 x i8], [3 x i8]* @global_var_204d, i64 0, i64 0), i64* nonnull %11), !insn.addr !68
  call void @free(i64* nonnull %11), !insn.addr !69
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !69
  br label %dec_label_pc_13d2, !insn.addr !69

dec_label_pc_13d2:                                ; preds = %dec_label_pc_138d, %dec_label_pc_1378, %dec_label_pc_1316
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !70

; uselistorder directives
  uselistorder i64* %11, { 1, 0, 3, 2, 4 }
  uselistorder i64 %4, { 1, 0 }
  uselistorder void (i64*)* @free, { 1, 0, 2 }
  uselistorder i64* (i32)* @malloc, { 1, 0, 2 }
  uselistorder void (i8*)* @perror, { 1, 0, 2 }
  uselistorder i32 (i32)* @setgid, { 1, 0, 2 }
  uselistorder i32 (i8*, ...)* @printf, { 3, 2, 1, 0, 4 }
  uselistorder i64 (i64)* @setgid_wrapper, { 1, 0 }
  uselistorder i64 4294967295, { 1, 0 }
  uselistorder i32 0, { 1, 2, 3, 4, 0 }
  uselistorder i32 ()* @geteuid, { 1, 0, 2 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_13d5:
  %storemerge.reg2mem = alloca i64, !insn.addr !71
  %0 = trunc i64 %argc to i32, !insn.addr !72
  %1 = icmp eq i32 %0, 2, !insn.addr !73
  br i1 %1, label %dec_label_pc_141a, label %dec_label_pc_13ee, !insn.addr !74

dec_label_pc_13ee:                                ; preds = %dec_label_pc_13d5
  %2 = load %_IO_FILE*, %_IO_FILE** @global_var_4020, align 8, !insn.addr !75
  %3 = call i32 (%_IO_FILE*, i8*, ...) @fprintf(%_IO_FILE* %2, i8* getelementptr inbounds ([17 x i8], [17 x i8]* @global_var_206a, i64 0, i64 0), i8** %argv), !insn.addr !76
  store i64 1, i64* %storemerge.reg2mem, !insn.addr !77
  br label %dec_label_pc_1449, !insn.addr !77

dec_label_pc_141a:                                ; preds = %dec_label_pc_13d5
  %4 = ptrtoint i8** %argv to i64
  %5 = add i64 %4, 8, !insn.addr !78
  %6 = inttoptr i64 %5 to i64*, !insn.addr !79
  %7 = load i64, i64* %6, align 8, !insn.addr !79
  %8 = inttoptr i64 %7 to i8*, !insn.addr !80
  %9 = call i32 @atoi(i8* %8), !insn.addr !80
  %10 = zext i32 %9 to i64, !insn.addr !81
  %11 = call i64 @function_bad(i64 %10), !insn.addr !82
  %12 = call i64 @function_good(i64 %10), !insn.addr !83
  store i64 0, i64* %storemerge.reg2mem, !insn.addr !84
  br label %dec_label_pc_1449, !insn.addr !84

dec_label_pc_1449:                                ; preds = %dec_label_pc_141a, %dec_label_pc_13ee
  %storemerge.reload = load i64, i64* %storemerge.reg2mem
  ret i64 %storemerge.reload, !insn.addr !85

; uselistorder directives
  uselistorder i64* %storemerge.reg2mem, { 0, 2, 1 }
  uselistorder i64 0, { 0, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 1, 16, 3, 2, 17 }
  uselistorder i8** %argv, { 1, 0 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_144c:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !86

; uselistorder directives
  uselistorder i32 1, { 1, 2, 3, 4, 5, 0, 7, 6 }
}

declare void @free(i64*) local_unnamed_addr

declare i32 @printf(i8*, ...) local_unnamed_addr

declare i32 @geteuid() local_unnamed_addr

declare i32 @fprintf(%_IO_FILE*, i8*, ...) local_unnamed_addr

declare i64* @malloc(i32) local_unnamed_addr

declare i32 @setgid(i32) local_unnamed_addr

declare void @perror(i8*) local_unnamed_addr

declare i32 @atoi(i8*) local_unnamed_addr

declare i32 @sprintf(i8*, i8*, ...) local_unnamed_addr

declare i32 @__libc_start_main(i64, i32, i8**, void ()*, void ()*, void ()*) local_unnamed_addr

declare void @__gmon_start__() local_unnamed_addr

declare void @__cxa_finalize(i64*) local_unnamed_addr

declare i64 @__asm_hlt() local_unnamed_addr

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
!32 = !{i64 4693}
!33 = !{i64 4701}
!34 = !{i64 4706}
!35 = !{i64 4708}
!36 = !{i64 4720}
!37 = !{i64 4727}
!38 = !{i64 4728}
!39 = !{i64 4749}
!40 = !{i64 4754}
!41 = !{i64 4756}
!42 = !{i64 4763}
!43 = !{i64 4788}
!44 = !{i64 4798}
!45 = !{i64 4807}
!46 = !{i64 4812}
!47 = !{i64 4839}
!48 = !{i64 4866}
!49 = !{i64 4878}
!50 = !{i64 4885}
!51 = !{i64 4886}
!52 = !{i64 4907}
!53 = !{i64 4912}
!54 = !{i64 4914}
!55 = !{i64 4904}
!56 = !{i64 4923}
!57 = !{i64 4925}
!58 = !{i64 4950}
!59 = !{i64 4955}
!60 = !{i64 4960}
!61 = !{i64 4965}
!62 = !{i64 4967}
!63 = !{i64 4979}
!64 = !{i64 4989}
!65 = !{i64 4998}
!66 = !{i64 5003}
!67 = !{i64 5030}
!68 = !{i64 5057}
!69 = !{i64 5069}
!70 = !{i64 5076}
!71 = !{i64 5077}
!72 = !{i64 5089}
!73 = !{i64 5096}
!74 = !{i64 5100}
!75 = !{i64 5109}
!76 = !{i64 5134}
!77 = !{i64 5144}
!78 = !{i64 5150}
!79 = !{i64 5154}
!80 = !{i64 5160}
!81 = !{i64 5171}
!82 = !{i64 5173}
!83 = !{i64 5183}
!84 = !{i64 5188}
!85 = !{i64 5194}
!86 = !{i64 5208}
