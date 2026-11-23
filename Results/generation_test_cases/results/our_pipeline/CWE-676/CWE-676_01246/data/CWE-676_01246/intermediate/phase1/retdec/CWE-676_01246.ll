source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

@global_var_4010 = global i64 0
@global_var_2004 = constant [12 x i8] c"Copied: %s\0A\00"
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

define void @function_10a0(i64* %d) local_unnamed_addr {
dec_label_pc_10a0:
  call void @__cxa_finalize(i64* %d), !insn.addr !6
  ret void, !insn.addr !6
}

define void @function_10b0(i64* %ptr) local_unnamed_addr {
dec_label_pc_10b0:
  call void @free(i64* %ptr), !insn.addr !7
  ret void, !insn.addr !7
}

define i8* @function_10c0(i8* %dest, i8* %src) local_unnamed_addr {
dec_label_pc_10c0:
  %0 = call i8* @strcpy(i8* %dest, i8* %src), !insn.addr !8
  ret i8* %0, !insn.addr !8
}

define void @function_10d0() local_unnamed_addr {
dec_label_pc_10d0:
  call void @__stack_chk_fail(), !insn.addr !9
  ret void, !insn.addr !9
}

define i32 @function_10e0(i8* %format, ...) local_unnamed_addr {
dec_label_pc_10e0:
  %0 = call i32 (i8*, ...) @printf(i8* %format), !insn.addr !10
  ret i32 %0, !insn.addr !10
}

define i64* @function_10f0(i64* %s, i32 %c, i32 %n) local_unnamed_addr {
dec_label_pc_10f0:
  %0 = call i64* @memset(i64* %s, i32 %c, i32 %n), !insn.addr !11
  ret i64* %0, !insn.addr !11
}

define i64* @function_1100(i32 %size) local_unnamed_addr {
dec_label_pc_1100:
  %0 = call i64* @malloc(i32 %size), !insn.addr !12
  ret i64* %0, !insn.addr !12
}

define i32 @function_1110(i8* %nptr) local_unnamed_addr {
dec_label_pc_1110:
  %0 = call i32 @atoi(i8* %nptr), !insn.addr !13
  ret i32 %0, !insn.addr !13
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_1120:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !14
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !14
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !14
  %3 = call i32 @__libc_start_main(i64 5222, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !14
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

define i64 @sink_function(i64 %arg1) local_unnamed_addr {
dec_label_pc_1209:
  %rax.0.reg2mem = alloca i64, !insn.addr !29
  %0 = call i64* @malloc(i32 100), !insn.addr !30
  %1 = ptrtoint i64* %0 to i64, !insn.addr !30
  %2 = icmp eq i64* %0, null, !insn.addr !31
  store i64 %1, i64* %rax.0.reg2mem, !insn.addr !32
  br i1 %2, label %dec_label_pc_1268, label %dec_label_pc_122e, !insn.addr !32

dec_label_pc_122e:                                ; preds = %dec_label_pc_1209
  %3 = bitcast i64* %0 to i8*
  %4 = inttoptr i64 %arg1 to i8*, !insn.addr !33
  %5 = call i8* @strcpy(i8* %3, i8* %4), !insn.addr !33
  %6 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([12 x i8], [12 x i8]* @global_var_2004, i64 0, i64 0), i64* nonnull %0), !insn.addr !34
  call void @free(i64* nonnull %0), !insn.addr !35
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !35
  br label %dec_label_pc_1268, !insn.addr !35

dec_label_pc_1268:                                ; preds = %dec_label_pc_122e, %dec_label_pc_1209
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !36

; uselistorder directives
  uselistorder i64* %0, { 1, 0, 3, 2, 4 }
}

define i64 @function_bad(i64 %arg1) local_unnamed_addr {
dec_label_pc_126b:
  %rax.0.reg2mem = alloca i64, !insn.addr !37
  %stack_var_-40 = alloca i64, align 8
  %0 = ptrtoint i64* %stack_var_-40 to i64, !insn.addr !38
  %sext = mul i64 %arg1, 4294967296
  %1 = ashr exact i64 %sext, 32, !insn.addr !39
  %2 = call i64 @__readfsqword(i64 40), !insn.addr !40
  %3 = add nsw i64 %1, 23, !insn.addr !41
  %4 = udiv i64 %3, 16
  %5 = mul i64 %4, 16
  %6 = and i64 %5, -4096, !insn.addr !42
  %7 = and i64 %5, 4080, !insn.addr !43
  %8 = sub nsw i64 15, %7, !insn.addr !44
  %9 = sub i64 %8, %6, !insn.addr !45
  %10 = add i64 %9, %0, !insn.addr !46
  %11 = and i64 %10, -16, !insn.addr !47
  %12 = icmp eq i64 %11, 0, !insn.addr !48
  br i1 %12, label %dec_label_pc_1350, label %dec_label_pc_131a, !insn.addr !49

dec_label_pc_131a:                                ; preds = %dec_label_pc_126b
  %13 = trunc i64 %1 to i32, !insn.addr !50
  %14 = inttoptr i64 %11 to i64*, !insn.addr !51
  %15 = call i64* @memset(i64* %14, i32 65, i32 %13), !insn.addr !51
  %16 = add nsw i64 %1, -1, !insn.addr !52
  %17 = add i64 %16, %11, !insn.addr !53
  %18 = inttoptr i64 %17 to i8*, !insn.addr !54
  store i8 0, i8* %18, align 1, !insn.addr !54
  %19 = call i64 @sink_function(i64 %11), !insn.addr !55
  br label %dec_label_pc_1350, !insn.addr !55

dec_label_pc_1350:                                ; preds = %dec_label_pc_131a, %dec_label_pc_126b
  %20 = call i64 @__readfsqword(i64 40), !insn.addr !56
  %21 = icmp eq i64 %2, %20, !insn.addr !56
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !57
  br i1 %21, label %dec_label_pc_1365, label %dec_label_pc_1360, !insn.addr !57

dec_label_pc_1360:                                ; preds = %dec_label_pc_1350
  call void @__stack_chk_fail(), !insn.addr !58
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !58
  br label %dec_label_pc_1365, !insn.addr !58

dec_label_pc_1365:                                ; preds = %dec_label_pc_1360, %dec_label_pc_1350
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !59

; uselistorder directives
  uselistorder i64 %11, { 1, 0, 2, 3 }
  uselistorder i64 %5, { 1, 0 }
}

define i64 @function_good(i64 %arg1) local_unnamed_addr {
dec_label_pc_1367:
  %rax.0.reg2mem = alloca i64, !insn.addr !60
  %stack_var_-40 = alloca i64, align 8
  %0 = ptrtoint i64* %stack_var_-40 to i64, !insn.addr !61
  %sext = mul i64 %arg1, 4294967296
  %1 = ashr exact i64 %sext, 32, !insn.addr !62
  %2 = call i64 @__readfsqword(i64 40), !insn.addr !63
  %3 = add nsw i64 %1, 23, !insn.addr !64
  %4 = udiv i64 %3, 16
  %5 = mul i64 %4, 16
  %6 = and i64 %5, -4096, !insn.addr !65
  %7 = and i64 %5, 4080, !insn.addr !66
  %8 = sub nsw i64 15, %7, !insn.addr !67
  %9 = sub i64 %8, %6, !insn.addr !68
  %10 = add i64 %9, %0, !insn.addr !69
  %11 = and i64 %10, -16, !insn.addr !70
  %12 = icmp eq i64 %11, 0, !insn.addr !71
  br i1 %12, label %dec_label_pc_144f, label %dec_label_pc_1416, !insn.addr !72

dec_label_pc_1416:                                ; preds = %dec_label_pc_1367
  %13 = trunc i64 %1 to i32, !insn.addr !73
  %14 = add i32 %13, -1, !insn.addr !74
  %15 = inttoptr i64 %11 to i64*, !insn.addr !75
  %16 = call i64* @memset(i64* %15, i32 65, i32 %14), !insn.addr !75
  %17 = add nsw i64 %1, -1, !insn.addr !76
  %18 = add i64 %17, %11, !insn.addr !77
  %19 = inttoptr i64 %18 to i8*, !insn.addr !78
  store i8 0, i8* %19, align 1, !insn.addr !78
  %20 = call i64 @sink_function(i64 %11), !insn.addr !79
  br label %dec_label_pc_144f, !insn.addr !79

dec_label_pc_144f:                                ; preds = %dec_label_pc_1416, %dec_label_pc_1367
  %21 = call i64 @__readfsqword(i64 40), !insn.addr !80
  %22 = icmp eq i64 %2, %21, !insn.addr !80
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !81
  br i1 %22, label %dec_label_pc_1464, label %dec_label_pc_145f, !insn.addr !81

dec_label_pc_145f:                                ; preds = %dec_label_pc_144f
  call void @__stack_chk_fail(), !insn.addr !82
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !82
  br label %dec_label_pc_1464, !insn.addr !82

dec_label_pc_1464:                                ; preds = %dec_label_pc_145f, %dec_label_pc_144f
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !83

; uselistorder directives
  uselistorder i64 %11, { 1, 0, 2, 3 }
  uselistorder i64 %5, { 1, 0 }
  uselistorder void ()* @__stack_chk_fail, { 1, 0, 2 }
  uselistorder i64 (i64)* @sink_function, { 1, 0 }
  uselistorder i64 16, { 0, 2, 1, 3 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_1466:
  %storemerge.reg2mem = alloca i64, !insn.addr !84
  %0 = trunc i64 %argc to i32, !insn.addr !85
  %1 = icmp eq i32 %0, 2, !insn.addr !86
  store i64 1, i64* %storemerge.reg2mem, !insn.addr !87
  br i1 %1, label %dec_label_pc_1486, label %dec_label_pc_14b5, !insn.addr !87

dec_label_pc_1486:                                ; preds = %dec_label_pc_1466
  %2 = ptrtoint i8** %argv to i64, !insn.addr !88
  %3 = add i64 %2, 8, !insn.addr !89
  %4 = inttoptr i64 %3 to i64*, !insn.addr !90
  %5 = load i64, i64* %4, align 8, !insn.addr !90
  %6 = inttoptr i64 %5 to i8*, !insn.addr !91
  %7 = call i32 @atoi(i8* %6), !insn.addr !91
  %8 = zext i32 %7 to i64, !insn.addr !92
  %9 = call i64 @function_bad(i64 %8), !insn.addr !93
  %10 = call i64 @function_good(i64 50), !insn.addr !94
  store i64 0, i64* %storemerge.reg2mem, !insn.addr !95
  br label %dec_label_pc_14b5, !insn.addr !95

dec_label_pc_14b5:                                ; preds = %dec_label_pc_1466, %dec_label_pc_1486
  %storemerge.reload = load i64, i64* %storemerge.reg2mem
  ret i64 %storemerge.reload, !insn.addr !96

; uselistorder directives
  uselistorder i64* %storemerge.reg2mem, { 0, 2, 1 }
  uselistorder i64 0, { 0, 1, 8, 2, 9, 5, 6, 10, 4, 3, 11, 7 }
  uselistorder label %dec_label_pc_14b5, { 1, 0 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_14b8:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !97

; uselistorder directives
  uselistorder i32 1, { 1, 2, 7, 3, 8, 4, 5, 0, 9, 6 }
}

declare void @free(i64*) local_unnamed_addr

declare i8* @strcpy(i8*, i8*) local_unnamed_addr

declare void @__stack_chk_fail() local_unnamed_addr

declare i32 @printf(i8*, ...) local_unnamed_addr

declare i64* @memset(i64*, i32, i32) local_unnamed_addr

declare i64* @malloc(i32) local_unnamed_addr

declare i32 @atoi(i8*) local_unnamed_addr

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
!30 = !{i64 4638}
!31 = !{i64 4647}
!32 = !{i64 4652}
!33 = !{i64 4668}
!34 = !{i64 4695}
!35 = !{i64 4707}
!36 = !{i64 4714}
!37 = !{i64 4715}
!38 = !{i64 4723}
!39 = !{i64 4727}
!40 = !{i64 4730}
!41 = !{i64 4763}
!42 = !{i64 4786}
!43 = !{i64 4825}
!44 = !{i64 4796}
!45 = !{i64 4831}
!46 = !{i64 4867}
!47 = !{i64 4871}
!48 = !{i64 4883}
!49 = !{i64 4888}
!50 = !{i64 4890}
!51 = !{i64 4908}
!52 = !{i64 4918}
!53 = !{i64 4926}
!54 = !{i64 4929}
!55 = !{i64 4939}
!56 = !{i64 4949}
!57 = !{i64 4958}
!58 = !{i64 4960}
!59 = !{i64 4966}
!60 = !{i64 4967}
!61 = !{i64 4975}
!62 = !{i64 4979}
!63 = !{i64 4982}
!64 = !{i64 5015}
!65 = !{i64 5038}
!66 = !{i64 5077}
!67 = !{i64 5048}
!68 = !{i64 5083}
!69 = !{i64 5119}
!70 = !{i64 5123}
!71 = !{i64 5135}
!72 = !{i64 5140}
!73 = !{i64 5142}
!74 = !{i64 5145}
!75 = !{i64 5163}
!76 = !{i64 5173}
!77 = !{i64 5181}
!78 = !{i64 5184}
!79 = !{i64 5194}
!80 = !{i64 5204}
!81 = !{i64 5213}
!82 = !{i64 5215}
!83 = !{i64 5221}
!84 = !{i64 5222}
!85 = !{i64 5234}
!86 = !{i64 5241}
!87 = !{i64 5245}
!88 = !{i64 5254}
!89 = !{i64 5258}
!90 = !{i64 5262}
!91 = !{i64 5268}
!92 = !{i64 5279}
!93 = !{i64 5281}
!94 = !{i64 5291}
!95 = !{i64 5296}
!96 = !{i64 5302}
!97 = !{i64 5316}
