source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

@global_var_4010 = global i64 0
@global_var_2008 = constant [28 x i8] c"Privilege escalated to root\00"
@global_var_2028 = constant [39 x i8] c"Privilege dropped back to original gid\00"
@global_var_2050 = constant [31 x i8] c"No privilege escalation needed\00"
@0 = external global i32
@global_var_3e8 = global i1 false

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

define void @function_1070(i64* %d) local_unnamed_addr {
dec_label_pc_1070:
  call void @__cxa_finalize(i64* %d), !insn.addr !6
  ret void, !insn.addr !6
}

define i32 @function_1080(i8* %s) local_unnamed_addr {
dec_label_pc_1080:
  %0 = call i32 @puts(i8* %s), !insn.addr !7
  ret i32 %0, !insn.addr !7
}

define i32 @function_1090() local_unnamed_addr {
dec_label_pc_1090:
  %0 = call i32 @getegid(), !insn.addr !8
  ret i32 %0, !insn.addr !8
}

define i32 @function_10a0(i8* %nptr) local_unnamed_addr {
dec_label_pc_10a0:
  %0 = call i32 @atoi(i8* %nptr), !insn.addr !9
  ret i32 %0, !insn.addr !9
}

define i32 @function_10b0(i32 %gid) local_unnamed_addr {
dec_label_pc_10b0:
  %0 = call i32 @setegid(i32 %gid), !insn.addr !10
  ret i32 %0, !insn.addr !10
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_10c0:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !11
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !11
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !11
  %3 = call i32 @__libc_start_main(i64 4736, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !11
  %4 = call i64 @__asm_hlt(), !insn.addr !12
  unreachable, !insn.addr !12
}

define i64 @deregister_tm_clones() local_unnamed_addr {
dec_label_pc_10f0:
  ret i64 ptrtoint (i64* @global_var_4010 to i64), !insn.addr !13
}

define i64 @register_tm_clones() local_unnamed_addr {
dec_label_pc_1120:
  ret i64 0, !insn.addr !14
}

define i64 @__do_global_dtors_aux() local_unnamed_addr {
dec_label_pc_1160:
  %0 = alloca i64
  %1 = load i64, i64* %0
  %2 = load i8, i8* bitcast (i64* @global_var_4010 to i8*), align 8, !insn.addr !15
  %3 = icmp eq i8 %2, 0, !insn.addr !15
  %4 = icmp eq i1 %3, false, !insn.addr !16
  br i1 %4, label %dec_label_pc_1198, label %dec_label_pc_116d, !insn.addr !16

dec_label_pc_116d:                                ; preds = %dec_label_pc_1160
  %5 = load i64, i64* inttoptr (i64 16376 to i64*), align 8, !insn.addr !17
  %6 = icmp eq i64 %5, 0, !insn.addr !17
  br i1 %6, label %dec_label_pc_1187, label %dec_label_pc_117b, !insn.addr !18

dec_label_pc_117b:                                ; preds = %dec_label_pc_116d
  %7 = load i64, i64* inttoptr (i64 16392 to i64*), align 8, !insn.addr !19
  %8 = inttoptr i64 %7 to i64*, !insn.addr !20
  call void @__cxa_finalize(i64* %8), !insn.addr !20
  br label %dec_label_pc_1187, !insn.addr !20

dec_label_pc_1187:                                ; preds = %dec_label_pc_117b, %dec_label_pc_116d
  %9 = call i64 @deregister_tm_clones(), !insn.addr !21
  store i8 1, i8* bitcast (i64* @global_var_4010 to i8*), align 8, !insn.addr !22
  ret i64 %9, !insn.addr !23

dec_label_pc_1198:                                ; preds = %dec_label_pc_1160
  ret i64 %1, !insn.addr !24
}

define i64 @frame_dummy() local_unnamed_addr {
dec_label_pc_11a0:
  %0 = call i64 @register_tm_clones(), !insn.addr !25
  ret i64 %0, !insn.addr !25
}

define i64 @setegid_wrapper(i64 %arg1) local_unnamed_addr {
dec_label_pc_11a9:
  %0 = trunc i64 %arg1 to i32, !insn.addr !26
  %1 = call i32 @setegid(i32 %0), !insn.addr !27
  %2 = sext i32 %1 to i64, !insn.addr !27
  ret i64 %2, !insn.addr !28
}

define i64 @function_bad(i64 %arg1) local_unnamed_addr {
dec_label_pc_11c5:
  %0 = trunc i64 %arg1 to i32, !insn.addr !29
  %1 = call i32 @getegid(), !insn.addr !30
  %2 = icmp sgt i32 %0, ptrtoint (i1* @global_var_3e8 to i32), !insn.addr !31
  br i1 %2, label %dec_label_pc_11e5, label %dec_label_pc_11fe, !insn.addr !31

dec_label_pc_11e5:                                ; preds = %dec_label_pc_11c5
  %3 = call i64 @setegid_wrapper(i64 0), !insn.addr !32
  %4 = call i32 @puts(i8* getelementptr inbounds ([28 x i8], [28 x i8]* @global_var_2008, i64 0, i64 0)), !insn.addr !33
  br label %dec_label_pc_11fe, !insn.addr !33

dec_label_pc_11fe:                                ; preds = %dec_label_pc_11c5, %dec_label_pc_11e5
  %5 = zext i32 %1 to i64, !insn.addr !34
  %6 = call i64 @setegid_wrapper(i64 %5), !insn.addr !35
  %7 = call i32 @puts(i8* getelementptr inbounds ([39 x i8], [39 x i8]* @global_var_2028, i64 0, i64 0)), !insn.addr !36
  %8 = sext i32 %7 to i64, !insn.addr !36
  ret i64 %8, !insn.addr !37

; uselistorder directives
  uselistorder label %dec_label_pc_11fe, { 1, 0 }
}

define i64 @function_good(i64 %arg1) local_unnamed_addr {
dec_label_pc_121a:
  %storemerge.in.reg2mem = alloca i32, !insn.addr !38
  %0 = trunc i64 %arg1 to i32, !insn.addr !39
  %1 = call i32 @getegid(), !insn.addr !40
  %2 = icmp sgt i32 %0, ptrtoint (i1* @global_var_3e8 to i32), !insn.addr !41
  br i1 %2, label %dec_label_pc_123a, label %dec_label_pc_126e, !insn.addr !41

dec_label_pc_123a:                                ; preds = %dec_label_pc_121a
  %3 = call i64 @setegid_wrapper(i64 0), !insn.addr !42
  %4 = call i32 @puts(i8* getelementptr inbounds ([28 x i8], [28 x i8]* @global_var_2008, i64 0, i64 0)), !insn.addr !43
  %5 = zext i32 %1 to i64, !insn.addr !44
  %6 = call i64 @setegid_wrapper(i64 %5), !insn.addr !45
  %7 = call i32 @puts(i8* getelementptr inbounds ([39 x i8], [39 x i8]* @global_var_2028, i64 0, i64 0)), !insn.addr !46
  store i32 %7, i32* %storemerge.in.reg2mem, !insn.addr !47
  br label %dec_label_pc_127d, !insn.addr !47

dec_label_pc_126e:                                ; preds = %dec_label_pc_121a
  %8 = call i32 @puts(i8* getelementptr inbounds ([31 x i8], [31 x i8]* @global_var_2050, i64 0, i64 0)), !insn.addr !48
  store i32 %8, i32* %storemerge.in.reg2mem, !insn.addr !48
  br label %dec_label_pc_127d, !insn.addr !48

dec_label_pc_127d:                                ; preds = %dec_label_pc_126e, %dec_label_pc_123a
  %storemerge.in.reload = load i32, i32* %storemerge.in.reg2mem
  %storemerge = sext i32 %storemerge.in.reload to i64
  ret i64 %storemerge, !insn.addr !49

; uselistorder directives
  uselistorder i32* %storemerge.in.reg2mem, { 0, 2, 1 }
  uselistorder i32 (i8*)* @puts, { 0, 2, 3, 4, 1, 5 }
  uselistorder i64 (i64)* @setegid_wrapper, { 3, 2, 1, 0 }
  uselistorder i1 false, { 1, 0 }
  uselistorder i32 ptrtoint (i1* @global_var_3e8 to i32), { 1, 0 }
  uselistorder i32 ()* @getegid, { 1, 0, 2 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_1280:
  %storemerge.reg2mem = alloca i64, !insn.addr !50
  %0 = trunc i64 %argc to i32, !insn.addr !51
  %1 = icmp eq i32 %0, 2, !insn.addr !52
  store i64 1, i64* %storemerge.reg2mem, !insn.addr !53
  br i1 %1, label %dec_label_pc_12a0, label %dec_label_pc_12cf, !insn.addr !53

dec_label_pc_12a0:                                ; preds = %dec_label_pc_1280
  %2 = ptrtoint i8** %argv to i64, !insn.addr !54
  %3 = add i64 %2, 8, !insn.addr !55
  %4 = inttoptr i64 %3 to i64*, !insn.addr !56
  %5 = load i64, i64* %4, align 8, !insn.addr !56
  %6 = inttoptr i64 %5 to i8*, !insn.addr !57
  %7 = call i32 @atoi(i8* %6), !insn.addr !57
  %8 = zext i32 %7 to i64, !insn.addr !58
  %9 = call i64 @function_bad(i64 %8), !insn.addr !59
  %10 = call i64 @function_good(i64 %8), !insn.addr !60
  store i64 0, i64* %storemerge.reg2mem, !insn.addr !61
  br label %dec_label_pc_12cf, !insn.addr !61

dec_label_pc_12cf:                                ; preds = %dec_label_pc_1280, %dec_label_pc_12a0
  %storemerge.reload = load i64, i64* %storemerge.reg2mem
  ret i64 %storemerge.reload, !insn.addr !62

; uselistorder directives
  uselistorder i64* %storemerge.reg2mem, { 0, 2, 1 }
  uselistorder i64 0, { 0, 3, 4, 9, 5, 6, 7, 8, 10, 12, 2, 1, 13, 11 }
  uselistorder label %dec_label_pc_12cf, { 1, 0 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_12d4:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !63

; uselistorder directives
  uselistorder i32 1, { 1, 2, 3, 0, 5, 4 }
}

declare i32 @puts(i8*) local_unnamed_addr

declare i32 @getegid() local_unnamed_addr

declare i32 @atoi(i8*) local_unnamed_addr

declare i32 @setegid(i32) local_unnamed_addr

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
!6 = !{i64 4212}
!7 = !{i64 4228}
!8 = !{i64 4244}
!9 = !{i64 4260}
!10 = !{i64 4276}
!11 = !{i64 4319}
!12 = !{i64 4325}
!13 = !{i64 4376}
!14 = !{i64 4440}
!15 = !{i64 4452}
!16 = !{i64 4459}
!17 = !{i64 4462}
!18 = !{i64 4473}
!19 = !{i64 4475}
!20 = !{i64 4482}
!21 = !{i64 4487}
!22 = !{i64 4492}
!23 = !{i64 4500}
!24 = !{i64 4504}
!25 = !{i64 4516}
!26 = !{i64 4533}
!27 = !{i64 4541}
!28 = !{i64 4548}
!29 = !{i64 4561}
!30 = !{i64 4564}
!31 = !{i64 4579}
!32 = !{i64 4586}
!33 = !{i64 4601}
!34 = !{i64 4609}
!35 = !{i64 4611}
!36 = !{i64 4626}
!37 = !{i64 4633}
!38 = !{i64 4634}
!39 = !{i64 4646}
!40 = !{i64 4649}
!41 = !{i64 4664}
!42 = !{i64 4671}
!43 = !{i64 4686}
!44 = !{i64 4694}
!45 = !{i64 4696}
!46 = !{i64 4711}
!47 = !{i64 4716}
!48 = !{i64 4728}
!49 = !{i64 4735}
!50 = !{i64 4736}
!51 = !{i64 4748}
!52 = !{i64 4755}
!53 = !{i64 4759}
!54 = !{i64 4768}
!55 = !{i64 4772}
!56 = !{i64 4776}
!57 = !{i64 4782}
!58 = !{i64 4793}
!59 = !{i64 4795}
!60 = !{i64 4805}
!61 = !{i64 4810}
!62 = !{i64 4816}
!63 = !{i64 4832}
