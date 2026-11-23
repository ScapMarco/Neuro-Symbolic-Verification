source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

@global_var_4010 = global i64 0
@global_var_2004 = constant [28 x i8] c"Privilege escalated to root\00"
@global_var_3e9 = global i64 1369094286720630784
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
  %3 = call i32 @__libc_start_main(i64 4689, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !11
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
  %4 = call i32 @puts(i8* getelementptr inbounds ([28 x i8], [28 x i8]* @global_var_2004, i64 0, i64 0)), !insn.addr !33
  br label %dec_label_pc_11fe, !insn.addr !33

dec_label_pc_11fe:                                ; preds = %dec_label_pc_11c5, %dec_label_pc_11e5
  %5 = zext i32 %1 to i64, !insn.addr !34
  %6 = call i64 @setegid_wrapper(i64 %5), !insn.addr !35
  ret i64 %6, !insn.addr !36

; uselistorder directives
  uselistorder i64 (i64)* @setegid_wrapper, { 1, 0 }
  uselistorder label %dec_label_pc_11fe, { 1, 0 }
}

define i64 @function_good(i64* %arg1) local_unnamed_addr {
dec_label_pc_120b:
  %0 = ptrtoint i64* %arg1 to i64
  %1 = trunc i64 %0 to i32, !insn.addr !37
  %2 = call i32 @getegid(), !insn.addr !38
  %3 = icmp sgt i32 %1, ptrtoint (i1* @global_var_3e8 to i32), !insn.addr !39
  br i1 %3, label %dec_label_pc_122b, label %dec_label_pc_1244, !insn.addr !39

dec_label_pc_122b:                                ; preds = %dec_label_pc_120b
  %4 = call i32 @setegid(i32 0), !insn.addr !40
  %5 = call i32 @puts(i8* getelementptr inbounds ([28 x i8], [28 x i8]* @global_var_2004, i64 0, i64 0)), !insn.addr !41
  br label %dec_label_pc_1244, !insn.addr !41

dec_label_pc_1244:                                ; preds = %dec_label_pc_120b, %dec_label_pc_122b
  %6 = call i32 @setegid(i32 %2), !insn.addr !42
  %7 = sext i32 %6 to i64, !insn.addr !42
  ret i64 %7, !insn.addr !43

; uselistorder directives
  uselistorder i32 (i8*)* @puts, { 1, 0, 2 }
  uselistorder i32 (i32)* @setegid, { 2, 1, 0, 3 }
  uselistorder i1 false, { 1, 0 }
  uselistorder i32 ptrtoint (i1* @global_var_3e8 to i32), { 1, 0 }
  uselistorder i32 ()* @getegid, { 1, 0, 2 }
  uselistorder label %dec_label_pc_1244, { 1, 0 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_1251:
  %storemerge.reg2mem = alloca i64, !insn.addr !44
  %0 = trunc i64 %argc to i32, !insn.addr !45
  %1 = icmp sgt i32 %0, 1, !insn.addr !46
  store i64 1, i64* %storemerge.reg2mem, !insn.addr !46
  br i1 %1, label %dec_label_pc_1271, label %dec_label_pc_12a0, !insn.addr !46

dec_label_pc_1271:                                ; preds = %dec_label_pc_1251
  %2 = ptrtoint i8** %argv to i64, !insn.addr !47
  %3 = add i64 %2, 8, !insn.addr !48
  %4 = inttoptr i64 %3 to i64*, !insn.addr !49
  %5 = load i64, i64* %4, align 8, !insn.addr !49
  %6 = inttoptr i64 %5 to i8*, !insn.addr !50
  %7 = call i32 @atoi(i8* %6), !insn.addr !50
  %8 = zext i32 %7 to i64, !insn.addr !51
  %9 = call i64 @function_bad(i64 %8), !insn.addr !52
  %10 = call i64 @function_good(i64* nonnull @global_var_3e9), !insn.addr !53
  store i64 0, i64* %storemerge.reg2mem, !insn.addr !54
  br label %dec_label_pc_12a0, !insn.addr !54

dec_label_pc_12a0:                                ; preds = %dec_label_pc_1251, %dec_label_pc_1271
  %storemerge.reload = load i64, i64* %storemerge.reg2mem
  ret i64 %storemerge.reload, !insn.addr !55

; uselistorder directives
  uselistorder i64* %storemerge.reg2mem, { 0, 2, 1 }
  uselistorder i64 0, { 0, 3, 4, 5, 7, 2, 1, 8, 6 }
  uselistorder label %dec_label_pc_12a0, { 1, 0 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_12a4:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !56

; uselistorder directives
  uselistorder i32 1, { 1, 4, 2, 0, 5, 3 }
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
!36 = !{i64 4618}
!37 = !{i64 4631}
!38 = !{i64 4634}
!39 = !{i64 4649}
!40 = !{i64 4656}
!41 = !{i64 4671}
!42 = !{i64 4681}
!43 = !{i64 4688}
!44 = !{i64 4689}
!45 = !{i64 4701}
!46 = !{i64 4712}
!47 = !{i64 4721}
!48 = !{i64 4725}
!49 = !{i64 4729}
!50 = !{i64 4735}
!51 = !{i64 4746}
!52 = !{i64 4748}
!53 = !{i64 4758}
!54 = !{i64 4763}
!55 = !{i64 4769}
!56 = !{i64 4784}
