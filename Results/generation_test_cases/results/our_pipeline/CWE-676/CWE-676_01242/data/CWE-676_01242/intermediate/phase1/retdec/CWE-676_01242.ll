source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

@global_var_4010 = global i64 0
@0 = constant [13 x i32] %wide-string
@1 = external global i32
@global_var_3e8 = global i32 0
@global_var_2008 = constant [13 x i32] %wide-string

define i64 @_init() local_unnamed_addr {
dec_label_pc_1000:
  %rax.0.reg2mem = alloca i64, !insn.addr !0
  %0 = load i64, i64* inttoptr (i64 16360 to i64*), align 8, !insn.addr !1
  %1 = icmp eq i64 %0, 0, !insn.addr !2
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !3
  br i1 %1, label %dec_label_pc_1016, label %dec_label_pc_1014, !insn.addr !3

dec_label_pc_1014:                                ; preds = %dec_label_pc_1000
  call void @__gmon_start__(), !insn.addr !4
  store i64 ptrtoint (i32* @1 to i64), i64* %rax.0.reg2mem, !insn.addr !4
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

define void @function_10c0(i64* %ptr) local_unnamed_addr {
dec_label_pc_10c0:
  call void @free(i64* %ptr), !insn.addr !7
  ret void, !insn.addr !7
}

define i32 @function_10d0(i32* %pwcs, i8* %s, i32 %n) local_unnamed_addr {
dec_label_pc_10d0:
  %0 = call i32 @mbstowcs(i32* %pwcs, i8* %s, i32 %n), !insn.addr !8
  ret i32 %0, !insn.addr !8
}

define void @function_10e0() local_unnamed_addr {
dec_label_pc_10e0:
  call void @__stack_chk_fail(), !insn.addr !9
  ret void, !insn.addr !9
}

define i32 @function_10f0(i32* %s) local_unnamed_addr {
dec_label_pc_10f0:
  %0 = call i32 @wcslen(i32* %s), !insn.addr !10
  ret i32 %0, !insn.addr !10
}

define i32* @function_1100(i32* %dest, i32* %src, i32 %n) local_unnamed_addr {
dec_label_pc_1100:
  %0 = call i32* @wcsncpy(i32* %dest, i32* %src, i32 %n), !insn.addr !11
  ret i32* %0, !insn.addr !11
}

define i32* @function_1110(i32* %dest, i32* %src) local_unnamed_addr {
dec_label_pc_1110:
  %0 = call i32* @wcscpy(i32* %dest, i32* %src), !insn.addr !12
  ret i32* %0, !insn.addr !12
}

define i64* @function_1120(i32 %size) local_unnamed_addr {
dec_label_pc_1120:
  %0 = call i64* @malloc(i32 %size), !insn.addr !13
  ret i64* %0, !insn.addr !13
}

define i32 @function_1130(i32* %format, ...) local_unnamed_addr {
dec_label_pc_1130:
  %0 = call i32 (i32*, ...) @wprintf(i32* %format), !insn.addr !14
  ret i32 %0, !insn.addr !14
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_1140:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !15
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !15
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !15
  %3 = call i32 @__libc_start_main(i64 4935, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !15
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

define i64 @function_bad(i64 %arg1) local_unnamed_addr {
dec_label_pc_1229:
  %rax.0.reg2mem = alloca i64, !insn.addr !30
  %stack_var_-424 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !31
  %1 = bitcast i64* %stack_var_-424 to i32*, !insn.addr !32
  %2 = inttoptr i64 %arg1 to i32*, !insn.addr !32
  %3 = call i32* @wcscpy(i32* nonnull %1, i32* %2), !insn.addr !32
  %4 = call i32 @wcslen(i32* nonnull %1), !insn.addr !33
  %5 = call i32 (i32*, ...) @wprintf(i32* getelementptr inbounds ([13 x i32], [13 x i32]* @global_var_2008, i64 0, i64 0)), !insn.addr !34
  %6 = call i64 @__readfsqword(i64 40), !insn.addr !35
  %7 = icmp eq i64 %0, %6, !insn.addr !35
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !36
  br i1 %7, label %dec_label_pc_12b0, label %dec_label_pc_12ab, !insn.addr !36

dec_label_pc_12ab:                                ; preds = %dec_label_pc_1229
  call void @__stack_chk_fail(), !insn.addr !37
  store i64 ptrtoint (i32* @1 to i64), i64* %rax.0.reg2mem, !insn.addr !37
  br label %dec_label_pc_12b0, !insn.addr !37

dec_label_pc_12b0:                                ; preds = %dec_label_pc_12ab, %dec_label_pc_1229
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !38
}

define i64 @function_good(i64 %arg1) local_unnamed_addr {
dec_label_pc_12b2:
  %rax.0.reg2mem = alloca i64, !insn.addr !39
  %stack_var_-424 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !40
  %1 = bitcast i64* %stack_var_-424 to i32*, !insn.addr !41
  %2 = inttoptr i64 %arg1 to i32*, !insn.addr !41
  %3 = call i32* @wcsncpy(i32* nonnull %1, i32* %2, i32 99), !insn.addr !41
  %4 = call i32 @wcslen(i32* nonnull %1), !insn.addr !42
  %5 = call i32 (i32*, ...) @wprintf(i32* getelementptr inbounds ([13 x i32], [13 x i32]* @global_var_2008, i64 0, i64 0)), !insn.addr !43
  %6 = call i64 @__readfsqword(i64 40), !insn.addr !44
  %7 = icmp eq i64 %0, %6, !insn.addr !44
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !45
  br i1 %7, label %dec_label_pc_1345, label %dec_label_pc_1340, !insn.addr !45

dec_label_pc_1340:                                ; preds = %dec_label_pc_12b2
  call void @__stack_chk_fail(), !insn.addr !46
  store i64 ptrtoint (i32* @1 to i64), i64* %rax.0.reg2mem, !insn.addr !46
  br label %dec_label_pc_1345, !insn.addr !46

dec_label_pc_1345:                                ; preds = %dec_label_pc_1340, %dec_label_pc_12b2
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !47

; uselistorder directives
  uselistorder void ()* @__stack_chk_fail, { 1, 0, 2 }
  uselistorder i32 (i32*, ...)* @wprintf, { 1, 0, 2 }
  uselistorder i32 (i32*)* @wcslen, { 1, 0, 2 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_1347:
  %storemerge.reg2mem = alloca i64, !insn.addr !48
  %0 = trunc i64 %argc to i32, !insn.addr !49
  %1 = icmp sgt i32 %0, 1, !insn.addr !50
  store i64 1, i64* %storemerge.reg2mem, !insn.addr !50
  br i1 %1, label %dec_label_pc_1367, label %dec_label_pc_13bd, !insn.addr !50

dec_label_pc_1367:                                ; preds = %dec_label_pc_1347
  %2 = call i64* @malloc(i32 4000), !insn.addr !51
  %3 = ptrtoint i64* %2 to i64, !insn.addr !51
  %4 = ptrtoint i8** %argv to i64, !insn.addr !52
  %5 = add i64 %4, 8, !insn.addr !53
  %6 = inttoptr i64 %5 to i64*, !insn.addr !54
  %7 = load i64, i64* %6, align 8, !insn.addr !54
  %8 = bitcast i64* %2 to i32*, !insn.addr !55
  %9 = inttoptr i64 %7 to i8*, !insn.addr !55
  %10 = call i32 @mbstowcs(i32* %8, i8* %9, i32 ptrtoint (i32* @global_var_3e8 to i32)), !insn.addr !55
  %11 = call i64 @function_bad(i64 %3), !insn.addr !56
  %12 = call i64 @function_good(i64 %3), !insn.addr !57
  call void @free(i64* %2), !insn.addr !58
  store i64 0, i64* %storemerge.reg2mem, !insn.addr !59
  br label %dec_label_pc_13bd, !insn.addr !59

dec_label_pc_13bd:                                ; preds = %dec_label_pc_1347, %dec_label_pc_1367
  %storemerge.reload = load i64, i64* %storemerge.reg2mem
  ret i64 %storemerge.reload, !insn.addr !60

; uselistorder directives
  uselistorder i64* %storemerge.reg2mem, { 0, 2, 1 }
  uselistorder i64 0, { 0, 1, 2, 4, 5, 8, 6, 3, 9, 7 }
  uselistorder label %dec_label_pc_13bd, { 1, 0 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_13c0:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !61

; uselistorder directives
  uselistorder i32 1, { 1, 6, 2, 7, 3, 8, 4, 0, 9, 5 }
}

declare void @free(i64*) local_unnamed_addr

declare i32 @mbstowcs(i32*, i8*, i32) local_unnamed_addr

declare void @__stack_chk_fail() local_unnamed_addr

declare i32 @wcslen(i32*) local_unnamed_addr

declare i32* @wcsncpy(i32*, i32*, i32) local_unnamed_addr

declare i32* @wcscpy(i32*, i32*) local_unnamed_addr

declare i64* @malloc(i32) local_unnamed_addr

declare i32 @wprintf(i32*, ...) local_unnamed_addr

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
!31 = !{i64 4671}
!32 = !{i64 4706}
!33 = !{i64 4721}
!34 = !{i64 4758}
!35 = !{i64 4768}
!36 = !{i64 4777}
!37 = !{i64 4779}
!38 = !{i64 4785}
!39 = !{i64 4786}
!40 = !{i64 4808}
!41 = !{i64 4848}
!42 = !{i64 4870}
!43 = !{i64 4907}
!44 = !{i64 4917}
!45 = !{i64 4926}
!46 = !{i64 4928}
!47 = !{i64 4934}
!48 = !{i64 4935}
!49 = !{i64 4947}
!50 = !{i64 4958}
!51 = !{i64 4972}
!52 = !{i64 4981}
!53 = !{i64 4985}
!54 = !{i64 4989}
!55 = !{i64 5007}
!56 = !{i64 5019}
!57 = !{i64 5031}
!58 = !{i64 5043}
!59 = !{i64 5048}
!60 = !{i64 5054}
!61 = !{i64 5068}
