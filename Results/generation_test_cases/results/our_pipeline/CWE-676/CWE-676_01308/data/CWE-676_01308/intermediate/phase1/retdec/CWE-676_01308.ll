source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

@global_var_4010 = global i64 0
@global_var_2004 = constant [17 x i8] c"Conversion error\00"
@global_var_2015 = constant [22 x i8] c"Converted string: %s\0A\00"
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

define void @function_1080(i64* %d) local_unnamed_addr {
dec_label_pc_1080:
  call void @__cxa_finalize(i64* %d), !insn.addr !6
  ret void, !insn.addr !6
}

define i32 @function_1090(i8* %s) local_unnamed_addr {
dec_label_pc_1090:
  %0 = call i32 @puts(i8* %s), !insn.addr !7
  ret i32 %0, !insn.addr !7
}

define void @function_10a0() local_unnamed_addr {
dec_label_pc_10a0:
  call void @__stack_chk_fail(), !insn.addr !8
  ret void, !insn.addr !8
}

define i32 @function_10b0(i8* %format, ...) local_unnamed_addr {
dec_label_pc_10b0:
  %0 = call i32 (i8*, ...) @printf(i8* %format), !insn.addr !9
  ret i32 %0, !insn.addr !9
}

define i32 @function_10c0(i32* %s) local_unnamed_addr {
dec_label_pc_10c0:
  %0 = call i32 @wcslen(i32* %s), !insn.addr !10
  ret i32 %0, !insn.addr !10
}

define i32 @function_10d0(i8* %s, i32* %pwcs, i32 %n) local_unnamed_addr {
dec_label_pc_10d0:
  %0 = call i32 @wcstombs(i8* %s, i32* %pwcs, i32 %n), !insn.addr !11
  ret i32 %0, !insn.addr !11
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_10e0:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !12
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !12
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !12
  %3 = call i32 @__libc_start_main(i64 4874, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !12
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
  %stack_var_-120 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !28
  %1 = bitcast i64* %stack_var_-120 to i8*, !insn.addr !29
  %2 = inttoptr i64 %arg1 to i32*, !insn.addr !29
  %3 = call i32 @wcstombs(i8* nonnull %1, i32* %2, i32 100), !insn.addr !29
  %4 = icmp eq i32 %3, -1, !insn.addr !30
  %5 = icmp eq i1 %4, false, !insn.addr !31
  br i1 %5, label %dec_label_pc_1225, label %dec_label_pc_1214, !insn.addr !31

dec_label_pc_1214:                                ; preds = %dec_label_pc_11c9
  %6 = call i32 @puts(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @global_var_2004, i64 0, i64 0)), !insn.addr !32
  br label %dec_label_pc_1240, !insn.addr !33

dec_label_pc_1225:                                ; preds = %dec_label_pc_11c9
  %7 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([22 x i8], [22 x i8]* @global_var_2015, i64 0, i64 0), i64* nonnull %stack_var_-120), !insn.addr !34
  br label %dec_label_pc_1240, !insn.addr !34

dec_label_pc_1240:                                ; preds = %dec_label_pc_1225, %dec_label_pc_1214
  %8 = call i64 @__readfsqword(i64 40), !insn.addr !35
  %9 = icmp eq i64 %0, %8, !insn.addr !35
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !36
  br i1 %9, label %dec_label_pc_1255, label %dec_label_pc_1250, !insn.addr !36

dec_label_pc_1250:                                ; preds = %dec_label_pc_1240
  call void @__stack_chk_fail(), !insn.addr !37
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !37
  br label %dec_label_pc_1255, !insn.addr !37

dec_label_pc_1255:                                ; preds = %dec_label_pc_1250, %dec_label_pc_1240
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !38
}

define i64 @function_good(i64 %arg1) local_unnamed_addr {
dec_label_pc_1257:
  %rax.0.reg2mem = alloca i64, !insn.addr !39
  %stack_var_-120 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !40
  %1 = inttoptr i64 %arg1 to i32*, !insn.addr !41
  %2 = call i32 @wcslen(i32* %1), !insn.addr !41
  %3 = icmp ult i32 %2, 99
  %spec.select = select i1 %3, i32 %2, i32 99
  %4 = add nuw nsw i32 %spec.select, 1, !insn.addr !42
  %5 = bitcast i64* %stack_var_-120 to i8*, !insn.addr !43
  %6 = call i32 @wcstombs(i8* nonnull %5, i32* %1, i32 %4), !insn.addr !43
  %7 = icmp eq i32 %6, -1, !insn.addr !44
  %8 = icmp eq i1 %7, false, !insn.addr !45
  br i1 %8, label %dec_label_pc_12d8, label %dec_label_pc_12c7, !insn.addr !45

dec_label_pc_12c7:                                ; preds = %dec_label_pc_1257
  %9 = call i32 @puts(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @global_var_2004, i64 0, i64 0)), !insn.addr !46
  br label %dec_label_pc_12f3, !insn.addr !47

dec_label_pc_12d8:                                ; preds = %dec_label_pc_1257
  %10 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([22 x i8], [22 x i8]* @global_var_2015, i64 0, i64 0), i64* nonnull %stack_var_-120), !insn.addr !48
  br label %dec_label_pc_12f3, !insn.addr !48

dec_label_pc_12f3:                                ; preds = %dec_label_pc_12d8, %dec_label_pc_12c7
  %11 = call i64 @__readfsqword(i64 40), !insn.addr !49
  %12 = icmp eq i64 %0, %11, !insn.addr !49
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !50
  br i1 %12, label %dec_label_pc_1308, label %dec_label_pc_1303, !insn.addr !50

dec_label_pc_1303:                                ; preds = %dec_label_pc_12f3
  call void @__stack_chk_fail(), !insn.addr !51
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !51
  br label %dec_label_pc_1308, !insn.addr !51

dec_label_pc_1308:                                ; preds = %dec_label_pc_1303, %dec_label_pc_12f3
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !52

; uselistorder directives
  uselistorder void ()* @__stack_chk_fail, { 1, 0, 2 }
  uselistorder i32 (i8*, ...)* @printf, { 1, 0, 2 }
  uselistorder i32 (i8*)* @puts, { 1, 0, 2 }
  uselistorder i32 (i8*, i32*, i32)* @wcstombs, { 1, 0, 2 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_130a:
  %storemerge.reg2mem = alloca i64, !insn.addr !53
  %0 = trunc i64 %argc to i32, !insn.addr !54
  %1 = icmp sgt i32 %0, 1, !insn.addr !55
  store i64 1, i64* %storemerge.reg2mem, !insn.addr !55
  br i1 %1, label %dec_label_pc_132a, label %dec_label_pc_1353, !insn.addr !55

dec_label_pc_132a:                                ; preds = %dec_label_pc_130a
  %2 = ptrtoint i8** %argv to i64, !insn.addr !56
  %3 = add i64 %2, 8, !insn.addr !57
  %4 = inttoptr i64 %3 to i64*, !insn.addr !57
  %5 = load i64, i64* %4, align 8, !insn.addr !57
  %6 = call i64 @function_bad(i64 %5), !insn.addr !58
  %7 = call i64 @function_good(i64 %5), !insn.addr !59
  store i64 0, i64* %storemerge.reg2mem, !insn.addr !60
  br label %dec_label_pc_1353, !insn.addr !60

dec_label_pc_1353:                                ; preds = %dec_label_pc_130a, %dec_label_pc_132a
  %storemerge.reload = load i64, i64* %storemerge.reg2mem
  ret i64 %storemerge.reload, !insn.addr !61

; uselistorder directives
  uselistorder i64* %storemerge.reg2mem, { 0, 2, 1 }
  uselistorder i64 0, { 0, 1, 2, 5, 6, 7, 8, 10, 4, 3, 11, 9 }
  uselistorder label %dec_label_pc_1353, { 1, 0 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_1358:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !62

; uselistorder directives
  uselistorder i32 1, { 1, 7, 2, 6, 8, 3, 9, 4, 0, 10, 5 }
}

declare i32 @puts(i8*) local_unnamed_addr

declare void @__stack_chk_fail() local_unnamed_addr

declare i32 @printf(i8*, ...) local_unnamed_addr

declare i32 @wcslen(i32*) local_unnamed_addr

declare i32 @wcstombs(i8*, i32*, i32) local_unnamed_addr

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
!29 = !{i64 4612}
!30 = !{i64 4621}
!31 = !{i64 4626}
!32 = !{i64 4638}
!33 = !{i64 4643}
!34 = !{i64 4667}
!35 = !{i64 4677}
!36 = !{i64 4686}
!37 = !{i64 4688}
!38 = !{i64 4694}
!39 = !{i64 4695}
!40 = !{i64 4717}
!41 = !{i64 4742}
!42 = !{i64 4770}
!43 = !{i64 4791}
!44 = !{i64 4800}
!45 = !{i64 4805}
!46 = !{i64 4817}
!47 = !{i64 4822}
!48 = !{i64 4846}
!49 = !{i64 4856}
!50 = !{i64 4865}
!51 = !{i64 4867}
!52 = !{i64 4873}
!53 = !{i64 4874}
!54 = !{i64 4886}
!55 = !{i64 4897}
!56 = !{i64 4906}
!57 = !{i64 4910}
!58 = !{i64 4925}
!59 = !{i64 4937}
!60 = !{i64 4942}
!61 = !{i64 4948}
!62 = !{i64 4964}
