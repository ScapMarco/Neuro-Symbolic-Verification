source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

@global_var_4010 = global i64 0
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

define void @function_1050(i64* %d) local_unnamed_addr {
dec_label_pc_1050:
  call void @__cxa_finalize(i64* %d), !insn.addr !6
  ret void, !insn.addr !6
}

define i8* @function_1060(i8* %dest, i8* %src, i32 %n) local_unnamed_addr {
dec_label_pc_1060:
  %0 = call i8* @strncpy(i8* %dest, i8* %src, i32 %n), !insn.addr !7
  ret i8* %0, !insn.addr !7
}

define void @function_1070() local_unnamed_addr {
dec_label_pc_1070:
  call void @__stack_chk_fail(), !insn.addr !8
  ret void, !insn.addr !8
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_1080:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !9
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !9
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !9
  %3 = call i32 @__libc_start_main(i64 4802, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !9
  %4 = call i64 @__asm_hlt(), !insn.addr !10
  unreachable, !insn.addr !10
}

define i64 @deregister_tm_clones() local_unnamed_addr {
dec_label_pc_10b0:
  ret i64 ptrtoint (i64* @global_var_4010 to i64), !insn.addr !11
}

define i64 @register_tm_clones() local_unnamed_addr {
dec_label_pc_10e0:
  ret i64 0, !insn.addr !12
}

define i64 @__do_global_dtors_aux() local_unnamed_addr {
dec_label_pc_1120:
  %0 = alloca i64
  %1 = load i64, i64* %0
  %2 = load i8, i8* bitcast (i64* @global_var_4010 to i8*), align 8, !insn.addr !13
  %3 = icmp eq i8 %2, 0, !insn.addr !13
  %4 = icmp eq i1 %3, false, !insn.addr !14
  br i1 %4, label %dec_label_pc_1158, label %dec_label_pc_112d, !insn.addr !14

dec_label_pc_112d:                                ; preds = %dec_label_pc_1120
  %5 = load i64, i64* inttoptr (i64 16376 to i64*), align 8, !insn.addr !15
  %6 = icmp eq i64 %5, 0, !insn.addr !15
  br i1 %6, label %dec_label_pc_1147, label %dec_label_pc_113b, !insn.addr !16

dec_label_pc_113b:                                ; preds = %dec_label_pc_112d
  %7 = load i64, i64* inttoptr (i64 16392 to i64*), align 8, !insn.addr !17
  %8 = inttoptr i64 %7 to i64*, !insn.addr !18
  call void @__cxa_finalize(i64* %8), !insn.addr !18
  br label %dec_label_pc_1147, !insn.addr !18

dec_label_pc_1147:                                ; preds = %dec_label_pc_113b, %dec_label_pc_112d
  %9 = call i64 @deregister_tm_clones(), !insn.addr !19
  store i8 1, i8* bitcast (i64* @global_var_4010 to i8*), align 8, !insn.addr !20
  ret i64 %9, !insn.addr !21

dec_label_pc_1158:                                ; preds = %dec_label_pc_1120
  ret i64 %1, !insn.addr !22
}

define i64 @frame_dummy() local_unnamed_addr {
dec_label_pc_1160:
  %0 = call i64 @register_tm_clones(), !insn.addr !23
  ret i64 %0, !insn.addr !23
}

define i64 @function_bad(i64 %arg1) local_unnamed_addr {
dec_label_pc_1169:
  %rax.0.reg2mem = alloca i64, !insn.addr !24
  %stack_var_-120 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !25
  %1 = ptrtoint i64* %stack_var_-120 to i64, !insn.addr !26
  %2 = bitcast i64* %stack_var_-120 to i8*, !insn.addr !27
  %3 = inttoptr i64 %arg1 to i8*, !insn.addr !27
  %4 = call i8* @strncpy(i8* nonnull %2, i8* %3, i32 7), !insn.addr !27
  %5 = or i64 %1, 7, !insn.addr !28
  %6 = inttoptr i64 %5 to i8*, !insn.addr !29
  store i8 0, i8* %6, align 1, !insn.addr !29
  %7 = call i64 @__readfsqword(i64 40), !insn.addr !30
  %8 = icmp eq i64 %0, %7, !insn.addr !30
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !31
  br i1 %8, label %dec_label_pc_11dc, label %dec_label_pc_11d7, !insn.addr !31

dec_label_pc_11d7:                                ; preds = %dec_label_pc_1169
  call void @__stack_chk_fail(), !insn.addr !32
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !32
  br label %dec_label_pc_11dc, !insn.addr !32

dec_label_pc_11dc:                                ; preds = %dec_label_pc_11d7, %dec_label_pc_1169
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !33
}

define i64 @function_good(i64 %arg1) local_unnamed_addr {
dec_label_pc_11de:
  %rax.0.reg2mem = alloca i64, !insn.addr !34
  %stack_var_-136 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !35
  %1 = ptrtoint i64* %stack_var_-136 to i64, !insn.addr !36
  %2 = bitcast i64* %stack_var_-136 to i8*, !insn.addr !37
  %3 = inttoptr i64 %arg1 to i8*, !insn.addr !37
  %4 = call i8* @strncpy(i8* nonnull %2, i8* %3, i32 99), !insn.addr !37
  %5 = add i64 %1, 99, !insn.addr !38
  %6 = inttoptr i64 %5 to i8*, !insn.addr !39
  store i8 0, i8* %6, align 1, !insn.addr !39
  %7 = call i64 @__readfsqword(i64 40), !insn.addr !40
  %8 = icmp eq i64 %0, %7, !insn.addr !40
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !41
  br i1 %8, label %dec_label_pc_12bc, label %dec_label_pc_12b7, !insn.addr !41

dec_label_pc_12b7:                                ; preds = %dec_label_pc_11de
  call void @__stack_chk_fail(), !insn.addr !42
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !42
  br label %dec_label_pc_12bc, !insn.addr !42

dec_label_pc_12bc:                                ; preds = %dec_label_pc_12b7, %dec_label_pc_11de
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !43

; uselistorder directives
  uselistorder void ()* @__stack_chk_fail, { 1, 0, 2 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_12c2:
  %storemerge.reg2mem = alloca i64, !insn.addr !44
  %0 = trunc i64 %argc to i32, !insn.addr !45
  %1 = icmp sgt i32 %0, 1, !insn.addr !46
  store i64 1, i64* %storemerge.reg2mem, !insn.addr !46
  br i1 %1, label %dec_label_pc_12e2, label %dec_label_pc_130d, !insn.addr !46

dec_label_pc_12e2:                                ; preds = %dec_label_pc_12c2
  %2 = ptrtoint i8** %argv to i64, !insn.addr !47
  %3 = add i64 %2, 8, !insn.addr !48
  %4 = inttoptr i64 %3 to i64*, !insn.addr !49
  %5 = load i64, i64* %4, align 8, !insn.addr !49
  %6 = call i64 @function_bad(i64 %5), !insn.addr !50
  %7 = load i64, i64* %4, align 8, !insn.addr !51
  %8 = call i64 @function_good(i64 %7), !insn.addr !52
  store i64 0, i64* %storemerge.reg2mem, !insn.addr !53
  br label %dec_label_pc_130d, !insn.addr !53

dec_label_pc_130d:                                ; preds = %dec_label_pc_12c2, %dec_label_pc_12e2
  %storemerge.reload = load i64, i64* %storemerge.reg2mem
  ret i64 %storemerge.reload, !insn.addr !54

; uselistorder directives
  uselistorder i64* %storemerge.reg2mem, { 0, 2, 1 }
  uselistorder i64 0, { 0, 1, 2, 6, 4, 3, 7, 5 }
  uselistorder label %dec_label_pc_130d, { 1, 0 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_1310:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !55

; uselistorder directives
  uselistorder i32 1, { 1, 6, 2, 7, 3, 8, 4, 0, 9, 5 }
}

declare i8* @strncpy(i8*, i8*, i32) local_unnamed_addr

declare void @__stack_chk_fail() local_unnamed_addr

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
!6 = !{i64 4180}
!7 = !{i64 4196}
!8 = !{i64 4212}
!9 = !{i64 4255}
!10 = !{i64 4261}
!11 = !{i64 4312}
!12 = !{i64 4376}
!13 = !{i64 4388}
!14 = !{i64 4395}
!15 = !{i64 4398}
!16 = !{i64 4409}
!17 = !{i64 4411}
!18 = !{i64 4418}
!19 = !{i64 4423}
!20 = !{i64 4428}
!21 = !{i64 4436}
!22 = !{i64 4440}
!23 = !{i64 4452}
!24 = !{i64 4457}
!25 = !{i64 4479}
!26 = !{i64 4498}
!27 = !{i64 4524}
!28 = !{i64 4533}
!29 = !{i64 4537}
!30 = !{i64 4556}
!31 = !{i64 4565}
!32 = !{i64 4567}
!33 = !{i64 4573}
!34 = !{i64 4574}
!35 = !{i64 4597}
!36 = !{i64 4616}
!37 = !{i64 4648}
!38 = !{i64 4660}
!39 = !{i64 4664}
!40 = !{i64 4780}
!41 = !{i64 4789}
!42 = !{i64 4791}
!43 = !{i64 4801}
!44 = !{i64 4802}
!45 = !{i64 4814}
!46 = !{i64 4825}
!47 = !{i64 4834}
!48 = !{i64 4838}
!49 = !{i64 4842}
!50 = !{i64 4848}
!51 = !{i64 4861}
!52 = !{i64 4867}
!53 = !{i64 4872}
!54 = !{i64 4878}
!55 = !{i64 4892}
