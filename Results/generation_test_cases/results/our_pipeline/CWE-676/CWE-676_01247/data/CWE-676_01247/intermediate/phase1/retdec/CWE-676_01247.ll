source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

@global_var_4010 = global i64 0
@global_var_2006 = constant [11 x i8] c"test input\00"
@global_var_2011 = constant [11 x i8] c"safe input\00"
@0 = external global i32
@1 = internal constant [2 x i8] c" \00"
@2 = constant i8* getelementptr inbounds ([2 x i8], [2 x i8]* @1, i64 0, i64 0)
@global_var_2004 = constant [2 x i8] c" \00"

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

define void @function_1080(i64* %d) local_unnamed_addr {
dec_label_pc_1080:
  call void @__cxa_finalize(i64* %d), !insn.addr !6
  ret void, !insn.addr !6
}

define i8* @function_1090(i8* %dest, i8* %src, i32 %n) local_unnamed_addr {
dec_label_pc_1090:
  %0 = call i8* @strncpy(i8* %dest, i8* %src, i32 %n), !insn.addr !7
  ret i8* %0, !insn.addr !7
}

define i8* @function_10a0(i8* %dest, i8* %src) local_unnamed_addr {
dec_label_pc_10a0:
  %0 = call i8* @strcpy(i8* %dest, i8* %src), !insn.addr !8
  ret i8* %0, !insn.addr !8
}

define i32 @function_10b0(i8* %s) local_unnamed_addr {
dec_label_pc_10b0:
  %0 = call i32 @puts(i8* %s), !insn.addr !9
  ret i32 %0, !insn.addr !9
}

define void @function_10c0() local_unnamed_addr {
dec_label_pc_10c0:
  call void @__stack_chk_fail(), !insn.addr !10
  ret void, !insn.addr !10
}

define i8* @function_10d0(i8* %s, i8* %delim) local_unnamed_addr {
dec_label_pc_10d0:
  %0 = call i8* @strtok(i8* %s, i8* %delim), !insn.addr !11
  ret i8* %0, !insn.addr !11
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_10e0:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !12
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !12
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !12
  %3 = call i32 @__libc_start_main(i64 4868, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !12
  %4 = call i64 @__asm_hlt(), !insn.addr !13
  unreachable, !insn.addr !13
}

define i64 @deregister_tm_clones() local_unnamed_addr {
dec_label_pc_1110:
  ret i64 ptrtoint (i64* @global_var_4010 to i64), !insn.addr !14
}

define i64 @register_tm_clones() local_unnamed_addr {
dec_label_pc_1140:
  ret i64 0, !insn.addr !15
}

define i64 @__do_global_dtors_aux() local_unnamed_addr {
dec_label_pc_1180:
  %0 = alloca i64
  %1 = load i64, i64* %0
  %2 = load i8, i8* bitcast (i64* @global_var_4010 to i8*), align 8, !insn.addr !16
  %3 = icmp eq i8 %2, 0, !insn.addr !16
  %4 = icmp eq i1 %3, false, !insn.addr !17
  br i1 %4, label %dec_label_pc_11b8, label %dec_label_pc_118d, !insn.addr !17

dec_label_pc_118d:                                ; preds = %dec_label_pc_1180
  %5 = load i64, i64* inttoptr (i64 16376 to i64*), align 8, !insn.addr !18
  %6 = icmp eq i64 %5, 0, !insn.addr !18
  br i1 %6, label %dec_label_pc_11a7, label %dec_label_pc_119b, !insn.addr !19

dec_label_pc_119b:                                ; preds = %dec_label_pc_118d
  %7 = load i64, i64* inttoptr (i64 16392 to i64*), align 8, !insn.addr !20
  %8 = inttoptr i64 %7 to i64*, !insn.addr !21
  call void @__cxa_finalize(i64* %8), !insn.addr !21
  br label %dec_label_pc_11a7, !insn.addr !21

dec_label_pc_11a7:                                ; preds = %dec_label_pc_119b, %dec_label_pc_118d
  %9 = call i64 @deregister_tm_clones(), !insn.addr !22
  store i8 1, i8* bitcast (i64* @global_var_4010 to i8*), align 8, !insn.addr !23
  ret i64 %9, !insn.addr !24

dec_label_pc_11b8:                                ; preds = %dec_label_pc_1180
  ret i64 %1, !insn.addr !25
}

define i64 @frame_dummy() local_unnamed_addr {
dec_label_pc_11c0:
  %0 = call i64 @register_tm_clones(), !insn.addr !26
  ret i64 %0, !insn.addr !26
}

define i64 @function_bad(i64 %arg1) local_unnamed_addr {
dec_label_pc_11c9:
  %rax.0.reg2mem = alloca i64, !insn.addr !27
  %storemerge2.reg2mem = alloca i8*, !insn.addr !27
  %stack_var_-120 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !28
  %1 = bitcast i64* %stack_var_-120 to i8*, !insn.addr !29
  %2 = inttoptr i64 %arg1 to i8*, !insn.addr !29
  %3 = call i8* @strcpy(i8* nonnull %1, i8* %2), !insn.addr !29
  %4 = call i8* @strtok(i8* nonnull %1, i8* getelementptr inbounds ([2 x i8], [2 x i8]* @global_var_2004, i64 0, i64 0)), !insn.addr !30
  %5 = icmp eq i8* %4, null, !insn.addr !31
  %6 = icmp eq i1 %5, false, !insn.addr !32
  store i8* %4, i8** %storemerge2.reg2mem, !insn.addr !32
  br i1 %6, label %dec_label_pc_1220, label %dec_label_pc_124b, !insn.addr !32

dec_label_pc_1220:                                ; preds = %dec_label_pc_11c9, %dec_label_pc_1220
  %storemerge2.reload = load i8*, i8** %storemerge2.reg2mem
  %7 = call i32 @puts(i8* %storemerge2.reload), !insn.addr !33
  %8 = call i8* @strtok(i8* null, i8* getelementptr inbounds ([2 x i8], [2 x i8]* @global_var_2004, i64 0, i64 0)), !insn.addr !34
  %9 = icmp eq i8* %8, null, !insn.addr !31
  %10 = icmp eq i1 %9, false, !insn.addr !32
  store i8* %8, i8** %storemerge2.reg2mem, !insn.addr !32
  br i1 %10, label %dec_label_pc_1220, label %dec_label_pc_124b, !insn.addr !32

dec_label_pc_124b:                                ; preds = %dec_label_pc_1220, %dec_label_pc_11c9
  %11 = call i64 @__readfsqword(i64 40), !insn.addr !35
  %12 = icmp eq i64 %0, %11, !insn.addr !35
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !36
  br i1 %12, label %dec_label_pc_1260, label %dec_label_pc_125b, !insn.addr !36

dec_label_pc_125b:                                ; preds = %dec_label_pc_124b
  call void @__stack_chk_fail(), !insn.addr !37
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !37
  br label %dec_label_pc_1260, !insn.addr !37

dec_label_pc_1260:                                ; preds = %dec_label_pc_125b, %dec_label_pc_124b
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !38

; uselistorder directives
  uselistorder i8** %storemerge2.reg2mem, { 2, 0, 1 }
  uselistorder label %dec_label_pc_1220, { 1, 0 }
}

define i64 @function_good(i64 %arg1) local_unnamed_addr {
dec_label_pc_1262:
  %rax.0.reg2mem = alloca i64, !insn.addr !39
  %storemerge2.reg2mem = alloca i8*, !insn.addr !39
  %stack_var_-120 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !40
  %1 = bitcast i64* %stack_var_-120 to i8*, !insn.addr !41
  %2 = inttoptr i64 %arg1 to i8*, !insn.addr !41
  %3 = call i8* @strncpy(i8* nonnull %1, i8* %2, i32 99), !insn.addr !41
  %4 = call i8* @strtok(i8* nonnull %1, i8* getelementptr inbounds ([2 x i8], [2 x i8]* @global_var_2004, i64 0, i64 0)), !insn.addr !42
  %5 = icmp eq i8* %4, null, !insn.addr !43
  %6 = icmp eq i1 %5, false, !insn.addr !44
  store i8* %4, i8** %storemerge2.reg2mem, !insn.addr !44
  br i1 %6, label %dec_label_pc_12c2, label %dec_label_pc_12ed, !insn.addr !44

dec_label_pc_12c2:                                ; preds = %dec_label_pc_1262, %dec_label_pc_12c2
  %storemerge2.reload = load i8*, i8** %storemerge2.reg2mem
  %7 = call i32 @puts(i8* %storemerge2.reload), !insn.addr !45
  %8 = call i8* @strtok(i8* null, i8* getelementptr inbounds ([2 x i8], [2 x i8]* @global_var_2004, i64 0, i64 0)), !insn.addr !46
  %9 = icmp eq i8* %8, null, !insn.addr !43
  %10 = icmp eq i1 %9, false, !insn.addr !44
  store i8* %8, i8** %storemerge2.reg2mem, !insn.addr !44
  br i1 %10, label %dec_label_pc_12c2, label %dec_label_pc_12ed, !insn.addr !44

dec_label_pc_12ed:                                ; preds = %dec_label_pc_12c2, %dec_label_pc_1262
  %11 = call i64 @__readfsqword(i64 40), !insn.addr !47
  %12 = icmp eq i64 %0, %11, !insn.addr !47
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !48
  br i1 %12, label %dec_label_pc_1302, label %dec_label_pc_12fd, !insn.addr !48

dec_label_pc_12fd:                                ; preds = %dec_label_pc_12ed
  call void @__stack_chk_fail(), !insn.addr !49
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !49
  br label %dec_label_pc_1302, !insn.addr !49

dec_label_pc_1302:                                ; preds = %dec_label_pc_12fd, %dec_label_pc_12ed
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !50

; uselistorder directives
  uselistorder i8** %storemerge2.reg2mem, { 2, 0, 1 }
  uselistorder void ()* @__stack_chk_fail, { 1, 0, 2 }
  uselistorder i32 (i8*)* @puts, { 1, 0, 2 }
  uselistorder i1 false, { 2, 0, 3, 1, 4 }
  uselistorder i8* null, { 2, 3, 0, 4, 5, 1 }
  uselistorder i8* (i8*, i8*)* @strtok, { 3, 2, 1, 0, 4 }
  uselistorder label %dec_label_pc_12c2, { 1, 0 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_1304:
  %0 = trunc i64 %argc to i32, !insn.addr !51
  %1 = icmp slt i32 %0, 2, !insn.addr !52
  br i1 %1, label %dec_label_pc_1332, label %dec_label_pc_131d, !insn.addr !52

dec_label_pc_131d:                                ; preds = %dec_label_pc_1304
  %2 = ptrtoint i8** %argv to i64, !insn.addr !53
  %3 = add i64 %2, 8, !insn.addr !54
  %4 = inttoptr i64 %3 to i64*, !insn.addr !55
  %5 = load i64, i64* %4, align 8, !insn.addr !55
  %6 = call i64 @function_bad(i64 %5), !insn.addr !56
  br label %dec_label_pc_1341, !insn.addr !57

dec_label_pc_1332:                                ; preds = %dec_label_pc_1304
  %7 = call i64 @function_bad(i64 ptrtoint ([11 x i8]* @global_var_2006 to i64)), !insn.addr !58
  br label %dec_label_pc_1341, !insn.addr !58

dec_label_pc_1341:                                ; preds = %dec_label_pc_1332, %dec_label_pc_131d
  %8 = call i64 @function_good(i64 ptrtoint ([11 x i8]* @global_var_2011 to i64)), !insn.addr !59
  ret i64 0, !insn.addr !60

; uselistorder directives
  uselistorder i64 0, { 3, 0, 1, 4, 5, 10, 6, 2, 11, 7, 8, 9 }
  uselistorder i64 (i64)* @function_bad, { 1, 0 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_1358:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !61

; uselistorder directives
  uselistorder i32 1, { 1, 7, 3, 2, 8, 5, 4, 0, 9, 6 }
}

declare i8* @strncpy(i8*, i8*, i32) local_unnamed_addr

declare i8* @strcpy(i8*, i8*) local_unnamed_addr

declare i32 @puts(i8*) local_unnamed_addr

declare void @__stack_chk_fail() local_unnamed_addr

declare i8* @strtok(i8*, i8*) local_unnamed_addr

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
!6 = !{i64 4228}
!7 = !{i64 4244}
!8 = !{i64 4260}
!9 = !{i64 4276}
!10 = !{i64 4292}
!11 = !{i64 4308}
!12 = !{i64 4351}
!13 = !{i64 4357}
!14 = !{i64 4408}
!15 = !{i64 4472}
!16 = !{i64 4484}
!17 = !{i64 4491}
!18 = !{i64 4494}
!19 = !{i64 4505}
!20 = !{i64 4507}
!21 = !{i64 4514}
!22 = !{i64 4519}
!23 = !{i64 4524}
!24 = !{i64 4532}
!25 = !{i64 4536}
!26 = !{i64 4548}
!27 = !{i64 4553}
!28 = !{i64 4575}
!29 = !{i64 4607}
!30 = !{i64 4629}
!31 = !{i64 4676}
!32 = !{i64 4681}
!33 = !{i64 4647}
!34 = !{i64 4667}
!35 = !{i64 4688}
!36 = !{i64 4697}
!37 = !{i64 4699}
!38 = !{i64 4705}
!39 = !{i64 4706}
!40 = !{i64 4728}
!41 = !{i64 4765}
!42 = !{i64 4791}
!43 = !{i64 4838}
!44 = !{i64 4843}
!45 = !{i64 4809}
!46 = !{i64 4829}
!47 = !{i64 4850}
!48 = !{i64 4859}
!49 = !{i64 4861}
!50 = !{i64 4867}
!51 = !{i64 4880}
!52 = !{i64 4891}
!53 = !{i64 4893}
!54 = !{i64 4897}
!55 = !{i64 4901}
!56 = !{i64 4907}
!57 = !{i64 4912}
!58 = !{i64 4924}
!59 = !{i64 4939}
!60 = !{i64 4950}
!61 = !{i64 4964}
