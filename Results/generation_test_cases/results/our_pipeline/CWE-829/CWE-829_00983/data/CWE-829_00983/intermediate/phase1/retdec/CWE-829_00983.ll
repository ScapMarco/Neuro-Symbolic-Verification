source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

@global_var_4010 = global i64 0
@global_var_2004 = constant [9 x i8] c"ls -l %s\00"
@global_var_200d = constant [25 x i8] c"ls -l /safe/directory/%s\00"
@global_var_2026 = constant [9 x i8] c"testfile\00"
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

define i32 @function_1080(i8* %command) local_unnamed_addr {
dec_label_pc_1080:
  %0 = call i32 @system(i8* %command), !insn.addr !8
  ret i32 %0, !insn.addr !8
}

define i32 @function_1090(i8* %s, i32 %maxlen, i8* %format, ...) local_unnamed_addr {
dec_label_pc_1090:
  %0 = call i32 (i8*, i32, i8*, ...) @snprintf(i8* %s, i32 %maxlen, i8* %format), !insn.addr !9
  ret i32 %0, !insn.addr !9
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_10a0:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !10
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !10
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !10
  %3 = call i32 @__libc_start_main(i64 4721, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !10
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
  %stack_var_-280 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !26
  %1 = bitcast i64* %stack_var_-280 to i8*, !insn.addr !27
  %2 = inttoptr i64 %arg1 to i8*, !insn.addr !27
  %3 = call i32 (i8*, i32, i8*, ...) @snprintf(i8* nonnull %1, i32 256, i8* getelementptr inbounds ([9 x i8], [9 x i8]* @global_var_2004, i64 0, i64 0), i8* %2), !insn.addr !27
  %4 = call i32 @system(i8* nonnull %1), !insn.addr !28
  %5 = sext i32 %4 to i64, !insn.addr !28
  %6 = call i64 @__readfsqword(i64 40), !insn.addr !29
  %7 = icmp eq i64 %0, %6, !insn.addr !29
  store i64 %5, i64* %rax.0.reg2mem, !insn.addr !30
  br i1 %7, label %dec_label_pc_11fb, label %dec_label_pc_11f6, !insn.addr !30

dec_label_pc_11f6:                                ; preds = %dec_label_pc_1189
  call void @__stack_chk_fail(), !insn.addr !31
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !31
  br label %dec_label_pc_11fb, !insn.addr !31

dec_label_pc_11fb:                                ; preds = %dec_label_pc_11f6, %dec_label_pc_1189
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !32
}

define i64 @function_good(i64 %arg1) local_unnamed_addr {
dec_label_pc_11fd:
  %rax.0.reg2mem = alloca i64, !insn.addr !33
  %stack_var_-280 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !34
  %1 = bitcast i64* %stack_var_-280 to i8*, !insn.addr !35
  %2 = inttoptr i64 %arg1 to i8*, !insn.addr !35
  %3 = call i32 (i8*, i32, i8*, ...) @snprintf(i8* nonnull %1, i32 256, i8* getelementptr inbounds ([25 x i8], [25 x i8]* @global_var_200d, i64 0, i64 0), i8* %2), !insn.addr !35
  %4 = call i32 @system(i8* nonnull %1), !insn.addr !36
  %5 = sext i32 %4 to i64, !insn.addr !36
  %6 = call i64 @__readfsqword(i64 40), !insn.addr !37
  %7 = icmp eq i64 %0, %6, !insn.addr !37
  store i64 %5, i64* %rax.0.reg2mem, !insn.addr !38
  br i1 %7, label %dec_label_pc_126f, label %dec_label_pc_126a, !insn.addr !38

dec_label_pc_126a:                                ; preds = %dec_label_pc_11fd
  call void @__stack_chk_fail(), !insn.addr !39
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !39
  br label %dec_label_pc_126f, !insn.addr !39

dec_label_pc_126f:                                ; preds = %dec_label_pc_126a, %dec_label_pc_11fd
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !40

; uselistorder directives
  uselistorder void ()* @__stack_chk_fail, { 1, 0, 2 }
  uselistorder i32 (i8*)* @system, { 1, 0, 2 }
  uselistorder i32 (i8*, i32, i8*, ...)* @snprintf, { 1, 0, 2 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_1271:
  %storemerge.reg2mem = alloca i64, !insn.addr !41
  %0 = trunc i64 %argc to i32, !insn.addr !42
  %1 = icmp sgt i32 %0, 1, !insn.addr !43
  store i64 1, i64* %storemerge.reg2mem, !insn.addr !43
  br i1 %1, label %dec_label_pc_1291, label %dec_label_pc_12b8, !insn.addr !43

dec_label_pc_1291:                                ; preds = %dec_label_pc_1271
  %2 = ptrtoint i8** %argv to i64, !insn.addr !44
  %3 = add i64 %2, 8, !insn.addr !45
  %4 = inttoptr i64 %3 to i64*, !insn.addr !46
  %5 = load i64, i64* %4, align 8, !insn.addr !46
  %6 = call i64 @function_bad(i64 %5), !insn.addr !47
  %7 = call i64 @function_good(i64 ptrtoint ([9 x i8]* @global_var_2026 to i64)), !insn.addr !48
  store i64 0, i64* %storemerge.reg2mem, !insn.addr !49
  br label %dec_label_pc_12b8, !insn.addr !49

dec_label_pc_12b8:                                ; preds = %dec_label_pc_1271, %dec_label_pc_1291
  %storemerge.reload = load i64, i64* %storemerge.reg2mem
  ret i64 %storemerge.reload, !insn.addr !50

; uselistorder directives
  uselistorder i64* %storemerge.reg2mem, { 0, 2, 1 }
  uselistorder i64 0, { 0, 3, 4, 5, 6, 8, 2, 1, 9, 7 }
  uselistorder label %dec_label_pc_12b8, { 1, 0 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_12bc:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !51

; uselistorder directives
  uselistorder i32 1, { 1, 6, 2, 7, 3, 8, 4, 0, 9, 5 }
}

declare void @__stack_chk_fail() local_unnamed_addr

declare i32 @system(i8*) local_unnamed_addr

declare i32 @snprintf(i8*, i32, i8*, ...) local_unnamed_addr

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
!26 = !{i64 4511}
!27 = !{i64 4563}
!28 = !{i64 4578}
!29 = !{i64 4587}
!30 = !{i64 4596}
!31 = !{i64 4598}
!32 = !{i64 4604}
!33 = !{i64 4605}
!34 = !{i64 4627}
!35 = !{i64 4679}
!36 = !{i64 4694}
!37 = !{i64 4703}
!38 = !{i64 4712}
!39 = !{i64 4714}
!40 = !{i64 4720}
!41 = !{i64 4721}
!42 = !{i64 4733}
!43 = !{i64 4744}
!44 = !{i64 4753}
!45 = !{i64 4757}
!46 = !{i64 4761}
!47 = !{i64 4767}
!48 = !{i64 4782}
!49 = !{i64 4787}
!50 = !{i64 4793}
!51 = !{i64 4808}
