source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

@global_var_4010 = global i64 0
@global_var_2008 = constant [4 x i32] %wide-string
@0 = constant [11 x i32] %wide-string
@global_var_2044 = constant [5 x i32] %wide-string
@global_var_2058 = constant [12 x i8] c"hello world\00"
@1 = external global i32
@global_var_2018 = constant [11 x i32] %wide-string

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

define void @function_1060(i64* %d) local_unnamed_addr {
dec_label_pc_1060:
  call void @__cxa_finalize(i64* %d), !insn.addr !6
  ret void, !insn.addr !6
}

define void @function_1070() local_unnamed_addr {
dec_label_pc_1070:
  call void @__stack_chk_fail(), !insn.addr !7
  ret void, !insn.addr !7
}

define i32 @function_1080(i32* %format, ...) local_unnamed_addr {
dec_label_pc_1080:
  %0 = call i32 (i32*, ...) @wprintf(i32* %format), !insn.addr !8
  ret i32 %0, !insn.addr !8
}

define i32 @function_1090(i32* %s, i32* %format, ...) local_unnamed_addr {
dec_label_pc_1090:
  %0 = call i32 (i32*, i32*, ...) @swscanf(i32* %s, i32* %format), !insn.addr !9
  ret i32 %0, !insn.addr !9
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_10a0:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !10
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !10
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !10
  %3 = call i32 @__libc_start_main(i64 4735, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !10
  %4 = call i64 @__asm_hlt(), !insn.addr !11
  unreachable, !insn.addr !11
}

define i64 @deregister_tm_clones() local_unnamed_addr {
dec_label_pc_10d0:
  ret i64 ptrtoint (i64* @global_var_4010 to i64), !insn.addr !12
}

define i64 @register_tm_clones() local_unnamed_addr {
dec_label_pc_1100:
  ret i64 0, !insn.addr !13
}

define i64 @__do_global_dtors_aux() local_unnamed_addr {
dec_label_pc_1140:
  %0 = alloca i64
  %1 = load i64, i64* %0
  %2 = load i8, i8* bitcast (i64* @global_var_4010 to i8*), align 8, !insn.addr !14
  %3 = icmp eq i8 %2, 0, !insn.addr !14
  %4 = icmp eq i1 %3, false, !insn.addr !15
  br i1 %4, label %dec_label_pc_1178, label %dec_label_pc_114d, !insn.addr !15

dec_label_pc_114d:                                ; preds = %dec_label_pc_1140
  %5 = load i64, i64* inttoptr (i64 16376 to i64*), align 8, !insn.addr !16
  %6 = icmp eq i64 %5, 0, !insn.addr !16
  br i1 %6, label %dec_label_pc_1167, label %dec_label_pc_115b, !insn.addr !17

dec_label_pc_115b:                                ; preds = %dec_label_pc_114d
  %7 = load i64, i64* inttoptr (i64 16392 to i64*), align 8, !insn.addr !18
  %8 = inttoptr i64 %7 to i64*, !insn.addr !19
  call void @__cxa_finalize(i64* %8), !insn.addr !19
  br label %dec_label_pc_1167, !insn.addr !19

dec_label_pc_1167:                                ; preds = %dec_label_pc_115b, %dec_label_pc_114d
  %9 = call i64 @deregister_tm_clones(), !insn.addr !20
  store i8 1, i8* bitcast (i64* @global_var_4010 to i8*), align 8, !insn.addr !21
  ret i64 %9, !insn.addr !22

dec_label_pc_1178:                                ; preds = %dec_label_pc_1140
  ret i64 %1, !insn.addr !23
}

define i64 @frame_dummy() local_unnamed_addr {
dec_label_pc_1180:
  %0 = call i64 @register_tm_clones(), !insn.addr !24
  ret i64 %0, !insn.addr !24
}

define i64 @function_bad(i64 %arg1) local_unnamed_addr {
dec_label_pc_1189:
  %rax.0.reg2mem = alloca i64, !insn.addr !25
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !26
  %1 = inttoptr i64 %arg1 to i32*, !insn.addr !27
  %2 = call i32 (i32*, i32*, ...) @swscanf(i32* %1, i32* getelementptr inbounds ([4 x i32], [4 x i32]* @global_var_2008, i64 0, i64 0)), !insn.addr !27
  %3 = icmp eq i32 %2, 1, !insn.addr !28
  %4 = icmp eq i1 %3, false, !insn.addr !29
  br i1 %4, label %dec_label_pc_11eb, label %dec_label_pc_11d0, !insn.addr !29

dec_label_pc_11d0:                                ; preds = %dec_label_pc_1189
  %5 = call i32 (i32*, ...) @wprintf(i32* getelementptr inbounds ([11 x i32], [11 x i32]* @global_var_2018, i64 0, i64 0)), !insn.addr !30
  br label %dec_label_pc_11eb, !insn.addr !30

dec_label_pc_11eb:                                ; preds = %dec_label_pc_11d0, %dec_label_pc_1189
  %6 = zext i32 %2 to i64, !insn.addr !31
  %7 = call i64 @__readfsqword(i64 40), !insn.addr !32
  %8 = icmp eq i64 %0, %7, !insn.addr !32
  store i64 %6, i64* %rax.0.reg2mem, !insn.addr !33
  br i1 %8, label %dec_label_pc_1202, label %dec_label_pc_11fd, !insn.addr !33

dec_label_pc_11fd:                                ; preds = %dec_label_pc_11eb
  call void @__stack_chk_fail(), !insn.addr !34
  store i64 ptrtoint (i32* @1 to i64), i64* %rax.0.reg2mem, !insn.addr !34
  br label %dec_label_pc_1202, !insn.addr !34

dec_label_pc_1202:                                ; preds = %dec_label_pc_11fd, %dec_label_pc_11eb
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !35
}

define i64 @function_good(i64 %arg1) local_unnamed_addr {
dec_label_pc_1204:
  %rax.0.reg2mem = alloca i64, !insn.addr !36
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !37
  %1 = inttoptr i64 %arg1 to i32*, !insn.addr !38
  %2 = call i32 (i32*, i32*, ...) @swscanf(i32* %1, i32* getelementptr inbounds ([5 x i32], [5 x i32]* @global_var_2044, i64 0, i64 0)), !insn.addr !38
  %3 = icmp eq i32 %2, 1, !insn.addr !39
  %4 = icmp eq i1 %3, false, !insn.addr !40
  br i1 %4, label %dec_label_pc_1266, label %dec_label_pc_124b, !insn.addr !40

dec_label_pc_124b:                                ; preds = %dec_label_pc_1204
  %5 = call i32 (i32*, ...) @wprintf(i32* getelementptr inbounds ([11 x i32], [11 x i32]* @global_var_2018, i64 0, i64 0)), !insn.addr !41
  br label %dec_label_pc_1266, !insn.addr !41

dec_label_pc_1266:                                ; preds = %dec_label_pc_124b, %dec_label_pc_1204
  %6 = zext i32 %2 to i64, !insn.addr !42
  %7 = call i64 @__readfsqword(i64 40), !insn.addr !43
  %8 = icmp eq i64 %0, %7, !insn.addr !43
  store i64 %6, i64* %rax.0.reg2mem, !insn.addr !44
  br i1 %8, label %dec_label_pc_127d, label %dec_label_pc_1278, !insn.addr !44

dec_label_pc_1278:                                ; preds = %dec_label_pc_1266
  call void @__stack_chk_fail(), !insn.addr !45
  store i64 ptrtoint (i32* @1 to i64), i64* %rax.0.reg2mem, !insn.addr !45
  br label %dec_label_pc_127d, !insn.addr !45

dec_label_pc_127d:                                ; preds = %dec_label_pc_1278, %dec_label_pc_1266
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !46

; uselistorder directives
  uselistorder void ()* @__stack_chk_fail, { 1, 0, 2 }
  uselistorder i32 (i32*, ...)* @wprintf, { 1, 0, 2 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_127f:
  %storemerge.reg2mem = alloca i8*, !insn.addr !47
  %0 = trunc i64 %argc to i32, !insn.addr !48
  %1 = icmp slt i32 %0, 2, !insn.addr !49
  store i8* getelementptr inbounds ([12 x i8], [12 x i8]* @global_var_2058, i64 0, i64 0), i8** %storemerge.reg2mem, !insn.addr !49
  br i1 %1, label %dec_label_pc_12b1, label %dec_label_pc_1298, !insn.addr !49

dec_label_pc_1298:                                ; preds = %dec_label_pc_127f
  %2 = ptrtoint i8** %argv to i64, !insn.addr !50
  %3 = add i64 %2, 8, !insn.addr !51
  %4 = inttoptr i64 %3 to i64*, !insn.addr !51
  %5 = load i64, i64* %4, align 8, !insn.addr !51
  %6 = inttoptr i64 %5 to i8*, !insn.addr !52
  store i8* %6, i8** %storemerge.reg2mem, !insn.addr !53
  br label %dec_label_pc_12b1, !insn.addr !53

dec_label_pc_12b1:                                ; preds = %dec_label_pc_127f, %dec_label_pc_1298
  %storemerge.reload = load i8*, i8** %storemerge.reg2mem
  %7 = ptrtoint i8* %storemerge.reload to i64, !insn.addr !54
  %8 = call i64 @function_bad(i64 %7), !insn.addr !55
  %9 = call i64 @function_good(i64 %7), !insn.addr !56
  ret i64 0, !insn.addr !57

; uselistorder directives
  uselistorder i8** %storemerge.reg2mem, { 0, 2, 1 }
  uselistorder i64 0, { 1, 5, 6, 7, 8, 2, 3, 9, 10, 12, 4, 0, 13, 11 }
  uselistorder label %dec_label_pc_12b1, { 1, 0 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_12d0:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !58

; uselistorder directives
  uselistorder i32 1, { 1, 2, 6, 3, 7, 4, 0, 8, 5 }
}

declare void @__stack_chk_fail() local_unnamed_addr

declare i32 @wprintf(i32*, ...) local_unnamed_addr

declare i32 @swscanf(i32*, i32*, ...) local_unnamed_addr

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
!6 = !{i64 4196}
!7 = !{i64 4212}
!8 = !{i64 4228}
!9 = !{i64 4244}
!10 = !{i64 4287}
!11 = !{i64 4293}
!12 = !{i64 4344}
!13 = !{i64 4408}
!14 = !{i64 4420}
!15 = !{i64 4427}
!16 = !{i64 4430}
!17 = !{i64 4441}
!18 = !{i64 4443}
!19 = !{i64 4450}
!20 = !{i64 4455}
!21 = !{i64 4460}
!22 = !{i64 4468}
!23 = !{i64 4472}
!24 = !{i64 4484}
!25 = !{i64 4489}
!26 = !{i64 4505}
!27 = !{i64 4546}
!28 = !{i64 4554}
!29 = !{i64 4558}
!30 = !{i64 4582}
!31 = !{i64 4587}
!32 = !{i64 4594}
!33 = !{i64 4603}
!34 = !{i64 4605}
!35 = !{i64 4611}
!36 = !{i64 4612}
!37 = !{i64 4628}
!38 = !{i64 4669}
!39 = !{i64 4677}
!40 = !{i64 4681}
!41 = !{i64 4705}
!42 = !{i64 4710}
!43 = !{i64 4717}
!44 = !{i64 4726}
!45 = !{i64 4728}
!46 = !{i64 4734}
!47 = !{i64 4735}
!48 = !{i64 4747}
!49 = !{i64 4758}
!50 = !{i64 4760}
!51 = !{i64 4764}
!52 = !{i64 4768}
!53 = !{i64 4772}
!54 = !{i64 4785}
!55 = !{i64 4792}
!56 = !{i64 4804}
!57 = !{i64 4815}
!58 = !{i64 4828}
