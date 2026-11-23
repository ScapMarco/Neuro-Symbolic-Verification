source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

@global_var_4010 = global i64 0
@0 = constant [5 x i32] %wide-string
@1 = external global i32
@global_var_2004 = constant [5 x i32] %wide-string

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

define void @function_1090(i64* %d) local_unnamed_addr {
dec_label_pc_1090:
  call void @__cxa_finalize(i64* %d), !insn.addr !6
  ret void, !insn.addr !6
}

define void @function_10a0(i64* %ptr) local_unnamed_addr {
dec_label_pc_10a0:
  call void @free(i64* %ptr), !insn.addr !7
  ret void, !insn.addr !7
}

define i32 @function_10b0(i32* %pwcs, i8* %s, i32 %n) local_unnamed_addr {
dec_label_pc_10b0:
  %0 = call i32 @mbstowcs(i32* %pwcs, i8* %s, i32 %n), !insn.addr !8
  ret i32 %0, !insn.addr !8
}

define void @function_10c0() local_unnamed_addr {
dec_label_pc_10c0:
  call void @__stack_chk_fail(), !insn.addr !9
  ret void, !insn.addr !9
}

define i32* @function_10d0(i32* %dest, i32* %src, i32 %n) local_unnamed_addr {
dec_label_pc_10d0:
  %0 = call i32* @wcsncpy(i32* %dest, i32* %src, i32 %n), !insn.addr !10
  ret i32* %0, !insn.addr !10
}

define i64* @function_10e0(i32 %size) local_unnamed_addr {
dec_label_pc_10e0:
  %0 = call i64* @malloc(i32 %size), !insn.addr !11
  ret i64* %0, !insn.addr !11
}

define i32 @function_10f0(i32* %format, ...) local_unnamed_addr {
dec_label_pc_10f0:
  %0 = call i32 (i32*, ...) @wprintf(i32* %format), !insn.addr !12
  ret i32 %0, !insn.addr !12
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_1100:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !13
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !13
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !13
  %3 = call i32 @__libc_start_main(i64 4909, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !13
  %4 = call i64 @__asm_hlt(), !insn.addr !14
  unreachable, !insn.addr !14
}

define i64 @deregister_tm_clones() local_unnamed_addr {
dec_label_pc_1130:
  ret i64 ptrtoint (i64* @global_var_4010 to i64), !insn.addr !15
}

define i64 @register_tm_clones() local_unnamed_addr {
dec_label_pc_1160:
  ret i64 0, !insn.addr !16
}

define i64 @__do_global_dtors_aux() local_unnamed_addr {
dec_label_pc_11a0:
  %0 = alloca i64
  %1 = load i64, i64* %0
  %2 = load i8, i8* bitcast (i64* @global_var_4010 to i8*), align 8, !insn.addr !17
  %3 = icmp eq i8 %2, 0, !insn.addr !17
  %4 = icmp eq i1 %3, false, !insn.addr !18
  br i1 %4, label %dec_label_pc_11d8, label %dec_label_pc_11ad, !insn.addr !18

dec_label_pc_11ad:                                ; preds = %dec_label_pc_11a0
  %5 = load i64, i64* inttoptr (i64 16376 to i64*), align 8, !insn.addr !19
  %6 = icmp eq i64 %5, 0, !insn.addr !19
  br i1 %6, label %dec_label_pc_11c7, label %dec_label_pc_11bb, !insn.addr !20

dec_label_pc_11bb:                                ; preds = %dec_label_pc_11ad
  %7 = load i64, i64* inttoptr (i64 16392 to i64*), align 8, !insn.addr !21
  %8 = inttoptr i64 %7 to i64*, !insn.addr !22
  call void @__cxa_finalize(i64* %8), !insn.addr !22
  br label %dec_label_pc_11c7, !insn.addr !22

dec_label_pc_11c7:                                ; preds = %dec_label_pc_11bb, %dec_label_pc_11ad
  %9 = call i64 @deregister_tm_clones(), !insn.addr !23
  store i8 1, i8* bitcast (i64* @global_var_4010 to i8*), align 8, !insn.addr !24
  ret i64 %9, !insn.addr !25

dec_label_pc_11d8:                                ; preds = %dec_label_pc_11a0
  ret i64 %1, !insn.addr !26
}

define i64 @frame_dummy() local_unnamed_addr {
dec_label_pc_11e0:
  %0 = call i64 @register_tm_clones(), !insn.addr !27
  ret i64 %0, !insn.addr !27
}

define i64 @function_bad(i64 %arg1) local_unnamed_addr {
dec_label_pc_11e9:
  %rax.0.reg2mem = alloca i64, !insn.addr !28
  %stack_var_-424 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !29
  %1 = bitcast i64* %stack_var_-424 to i32*, !insn.addr !30
  %2 = inttoptr i64 %arg1 to i32*, !insn.addr !30
  %3 = call i32* @wcsncpy(i32* nonnull %1, i32* %2, i32 400), !insn.addr !30
  %4 = call i32* @wcsncpy(i32* nonnull %1, i32* %2, i32 8), !insn.addr !31
  %5 = call i32 (i32*, ...) @wprintf(i32* getelementptr inbounds ([5 x i32], [5 x i32]* @global_var_2004, i64 0, i64 0)), !insn.addr !32
  %6 = call i64 @__readfsqword(i64 40), !insn.addr !33
  %7 = icmp eq i64 %0, %6, !insn.addr !33
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !34
  br i1 %7, label %dec_label_pc_1287, label %dec_label_pc_1282, !insn.addr !34

dec_label_pc_1282:                                ; preds = %dec_label_pc_11e9
  call void @__stack_chk_fail(), !insn.addr !35
  store i64 ptrtoint (i32* @1 to i64), i64* %rax.0.reg2mem, !insn.addr !35
  br label %dec_label_pc_1287, !insn.addr !35

dec_label_pc_1287:                                ; preds = %dec_label_pc_1282, %dec_label_pc_11e9
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !36
}

define i64 @function_good(i64 %arg1) local_unnamed_addr {
dec_label_pc_1289:
  %rax.0.reg2mem = alloca i64, !insn.addr !37
  %stack_var_-424 = alloca i64, align 8
  %stack_var_-8 = alloca i64, align 8
  %0 = ptrtoint i64* %stack_var_-8 to i64, !insn.addr !38
  %1 = call i64 @__readfsqword(i64 40), !insn.addr !39
  %2 = bitcast i64* %stack_var_-424 to i32*, !insn.addr !40
  %3 = inttoptr i64 %arg1 to i32*, !insn.addr !40
  %4 = call i32* @wcsncpy(i32* nonnull %2, i32* %3, i32 99), !insn.addr !40
  %5 = add i64 %0, -20, !insn.addr !41
  %6 = inttoptr i64 %5 to i32*, !insn.addr !41
  store i32 0, i32* %6, align 4, !insn.addr !41
  %7 = call i32 (i32*, ...) @wprintf(i32* getelementptr inbounds ([5 x i32], [5 x i32]* @global_var_2004, i64 0, i64 0)), !insn.addr !42
  %8 = call i64 @__readfsqword(i64 40), !insn.addr !43
  %9 = icmp eq i64 %1, %8, !insn.addr !43
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !44
  br i1 %9, label %dec_label_pc_132b, label %dec_label_pc_1326, !insn.addr !44

dec_label_pc_1326:                                ; preds = %dec_label_pc_1289
  call void @__stack_chk_fail(), !insn.addr !45
  store i64 ptrtoint (i32* @1 to i64), i64* %rax.0.reg2mem, !insn.addr !45
  br label %dec_label_pc_132b, !insn.addr !45

dec_label_pc_132b:                                ; preds = %dec_label_pc_1326, %dec_label_pc_1289
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !46

; uselistorder directives
  uselistorder void ()* @__stack_chk_fail, { 1, 0, 2 }
  uselistorder i32 (i32*, ...)* @wprintf, { 1, 0, 2 }
  uselistorder i32* (i32*, i32*, i32)* @wcsncpy, { 2, 1, 0, 3 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_132d:
  %storemerge.reg2mem = alloca i64, !insn.addr !47
  %0 = trunc i64 %argc to i32, !insn.addr !48
  %1 = icmp sgt i32 %0, 1, !insn.addr !49
  store i64 1, i64* %storemerge.reg2mem, !insn.addr !49
  br i1 %1, label %dec_label_pc_134d, label %dec_label_pc_13a3, !insn.addr !49

dec_label_pc_134d:                                ; preds = %dec_label_pc_132d
  %2 = call i64* @malloc(i32 400), !insn.addr !50
  %3 = ptrtoint i64* %2 to i64, !insn.addr !50
  %4 = ptrtoint i8** %argv to i64, !insn.addr !51
  %5 = add i64 %4, 8, !insn.addr !52
  %6 = inttoptr i64 %5 to i64*, !insn.addr !53
  %7 = load i64, i64* %6, align 8, !insn.addr !53
  %8 = bitcast i64* %2 to i32*, !insn.addr !54
  %9 = inttoptr i64 %7 to i8*, !insn.addr !54
  %10 = call i32 @mbstowcs(i32* %8, i8* %9, i32 100), !insn.addr !54
  %11 = call i64 @function_bad(i64 %3), !insn.addr !55
  %12 = call i64 @function_good(i64 %3), !insn.addr !56
  call void @free(i64* %2), !insn.addr !57
  store i64 0, i64* %storemerge.reg2mem, !insn.addr !58
  br label %dec_label_pc_13a3, !insn.addr !58

dec_label_pc_13a3:                                ; preds = %dec_label_pc_132d, %dec_label_pc_134d
  %storemerge.reload = load i64, i64* %storemerge.reg2mem
  ret i64 %storemerge.reload, !insn.addr !59

; uselistorder directives
  uselistorder i64* %storemerge.reg2mem, { 0, 2, 1 }
  uselistorder i64 0, { 0, 1, 2, 4, 5, 8, 6, 3, 9, 7 }
  uselistorder label %dec_label_pc_13a3, { 1, 0 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_13a8:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !60

; uselistorder directives
  uselistorder i32 1, { 1, 6, 2, 8, 7, 3, 9, 4, 0, 10, 5 }
}

declare void @free(i64*) local_unnamed_addr

declare i32 @mbstowcs(i32*, i8*, i32) local_unnamed_addr

declare void @__stack_chk_fail() local_unnamed_addr

declare i32* @wcsncpy(i32*, i32*, i32) local_unnamed_addr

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
!6 = !{i64 4244}
!7 = !{i64 4260}
!8 = !{i64 4276}
!9 = !{i64 4292}
!10 = !{i64 4308}
!11 = !{i64 4324}
!12 = !{i64 4340}
!13 = !{i64 4383}
!14 = !{i64 4389}
!15 = !{i64 4440}
!16 = !{i64 4504}
!17 = !{i64 4516}
!18 = !{i64 4523}
!19 = !{i64 4526}
!20 = !{i64 4537}
!21 = !{i64 4539}
!22 = !{i64 4546}
!23 = !{i64 4551}
!24 = !{i64 4556}
!25 = !{i64 4564}
!26 = !{i64 4568}
!27 = !{i64 4580}
!28 = !{i64 4585}
!29 = !{i64 4607}
!30 = !{i64 4652}
!31 = !{i64 4687}
!32 = !{i64 4717}
!33 = !{i64 4727}
!34 = !{i64 4736}
!35 = !{i64 4738}
!36 = !{i64 4744}
!37 = !{i64 4745}
!38 = !{i64 4750}
!39 = !{i64 4767}
!40 = !{i64 4829}
!41 = !{i64 4845}
!42 = !{i64 4881}
!43 = !{i64 4891}
!44 = !{i64 4900}
!45 = !{i64 4902}
!46 = !{i64 4908}
!47 = !{i64 4909}
!48 = !{i64 4921}
!49 = !{i64 4932}
!50 = !{i64 4946}
!51 = !{i64 4955}
!52 = !{i64 4959}
!53 = !{i64 4963}
!54 = !{i64 4981}
!55 = !{i64 4993}
!56 = !{i64 5005}
!57 = !{i64 5017}
!58 = !{i64 5022}
!59 = !{i64 5028}
!60 = !{i64 5044}
