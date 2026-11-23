source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

@global_var_4010 = global i64 0
@global_var_2004 = constant [15 x i8] c"Converted: %s\0A\00"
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

define void @function_1070(i64* %d) local_unnamed_addr {
dec_label_pc_1070:
  call void @__cxa_finalize(i64* %d), !insn.addr !6
  ret void, !insn.addr !6
}

define i32 @function_1080(i32* %pwcs, i8* %s, i32 %n) local_unnamed_addr {
dec_label_pc_1080:
  %0 = call i32 @mbstowcs(i32* %pwcs, i8* %s, i32 %n), !insn.addr !7
  ret i32 %0, !insn.addr !7
}

define void @function_1090() local_unnamed_addr {
dec_label_pc_1090:
  call void @__stack_chk_fail(), !insn.addr !8
  ret void, !insn.addr !8
}

define i32 @function_10a0(i8* %format, ...) local_unnamed_addr {
dec_label_pc_10a0:
  %0 = call i32 (i8*, ...) @printf(i8* %format), !insn.addr !9
  ret i32 %0, !insn.addr !9
}

define i32 @function_10b0(i8* %s, i32 %wchar) local_unnamed_addr {
dec_label_pc_10b0:
  %0 = call i32 @wctomb(i8* %s, i32 %wchar), !insn.addr !10
  ret i32 %0, !insn.addr !10
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_10c0:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !11
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !11
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !11
  %3 = call i32 @__libc_start_main(i64 4759, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !11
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

define i64 @function_bad(i64* %arg1) local_unnamed_addr {
dec_label_pc_11a9:
  %0 = alloca i64
  %rax.0.reg2mem = alloca i64, !insn.addr !26
  %1 = load i64, i64* %0
  %stack_var_-26 = alloca i64, align 8
  %2 = call i64 @__readfsqword(i64 40), !insn.addr !27
  %3 = trunc i64 %1 to i32
  %4 = bitcast i64* %stack_var_-26 to i8*, !insn.addr !28
  %5 = call i32 @wctomb(i8* nonnull %4, i32 %3), !insn.addr !28
  %6 = icmp slt i32 %5, 1, !insn.addr !29
  br i1 %6, label %dec_label_pc_1200, label %dec_label_pc_11e5, !insn.addr !29

dec_label_pc_11e5:                                ; preds = %dec_label_pc_11a9
  %7 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([15 x i8], [15 x i8]* @global_var_2004, i64 0, i64 0), i64* nonnull %stack_var_-26), !insn.addr !30
  br label %dec_label_pc_1200, !insn.addr !30

dec_label_pc_1200:                                ; preds = %dec_label_pc_11e5, %dec_label_pc_11a9
  %8 = call i64 @__readfsqword(i64 40), !insn.addr !31
  %9 = icmp eq i64 %2, %8, !insn.addr !31
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !32
  br i1 %9, label %dec_label_pc_1215, label %dec_label_pc_1210, !insn.addr !32

dec_label_pc_1210:                                ; preds = %dec_label_pc_1200
  call void @__stack_chk_fail(), !insn.addr !33
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !33
  br label %dec_label_pc_1215, !insn.addr !33

dec_label_pc_1215:                                ; preds = %dec_label_pc_1210, %dec_label_pc_1200
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !34
}

define i64 @function_good(i64* %arg1) local_unnamed_addr {
dec_label_pc_1217:
  %0 = alloca i64
  %rax.0.reg2mem = alloca i64, !insn.addr !35
  %1 = load i64, i64* %0
  %stack_var_-26 = alloca i64, align 8
  %stack_var_-8 = alloca i64, align 8
  %2 = call i64 @__readfsqword(i64 40), !insn.addr !36
  %3 = trunc i64 %1 to i32
  %4 = bitcast i64* %stack_var_-26 to i8*, !insn.addr !37
  %5 = call i32 @wctomb(i8* nonnull %4, i32 %3), !insn.addr !37
  %6 = icmp sgt i32 %5, 0, !insn.addr !38
  %7 = icmp ult i32 %5, 10
  %or.cond = icmp eq i1 %6, %7
  br i1 %or.cond, label %dec_label_pc_125b, label %dec_label_pc_1280, !insn.addr !38

dec_label_pc_125b:                                ; preds = %dec_label_pc_1217
  %8 = ptrtoint i64* %stack_var_-8 to i64, !insn.addr !39
  %9 = sext i32 %5 to i64, !insn.addr !40
  %10 = add i64 %8, -18, !insn.addr !41
  %11 = add i64 %10, %9, !insn.addr !41
  %12 = inttoptr i64 %11 to i8*, !insn.addr !41
  store i8 0, i8* %12, align 1, !insn.addr !41
  %13 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([15 x i8], [15 x i8]* @global_var_2004, i64 0, i64 0), i64* nonnull %stack_var_-26), !insn.addr !42
  br label %dec_label_pc_1280, !insn.addr !42

dec_label_pc_1280:                                ; preds = %dec_label_pc_1217, %dec_label_pc_125b
  %14 = call i64 @__readfsqword(i64 40), !insn.addr !43
  %15 = icmp eq i64 %2, %14, !insn.addr !43
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !44
  br i1 %15, label %dec_label_pc_1295, label %dec_label_pc_1290, !insn.addr !44

dec_label_pc_1290:                                ; preds = %dec_label_pc_1280
  call void @__stack_chk_fail(), !insn.addr !45
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !45
  br label %dec_label_pc_1295, !insn.addr !45

dec_label_pc_1295:                                ; preds = %dec_label_pc_1290, %dec_label_pc_1280
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !46

; uselistorder directives
  uselistorder i32 %5, { 1, 2, 0 }
  uselistorder label %dec_label_pc_1280, { 1, 0 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_1297:
  %rax.0.reg2mem = alloca i64, !insn.addr !47
  %storemerge.reg2mem = alloca i64, !insn.addr !47
  %stack_var_-24 = alloca i64, align 8
  %0 = trunc i64 %argc to i32, !insn.addr !48
  %1 = call i64 @__readfsqword(i64 40), !insn.addr !49
  %2 = icmp sgt i32 %0, 1, !insn.addr !50
  store i64 1, i64* %storemerge.reg2mem, !insn.addr !50
  br i1 %2, label %dec_label_pc_12c6, label %dec_label_pc_1302, !insn.addr !50

dec_label_pc_12c6:                                ; preds = %dec_label_pc_1297
  %3 = ptrtoint i8** %argv to i64, !insn.addr !51
  %4 = add i64 %3, 8, !insn.addr !52
  %5 = inttoptr i64 %4 to i64*, !insn.addr !53
  %6 = load i64, i64* %5, align 8, !insn.addr !53
  %7 = bitcast i64* %stack_var_-24 to i32*, !insn.addr !54
  %8 = inttoptr i64 %6 to i8*, !insn.addr !54
  %9 = call i32 @mbstowcs(i32* nonnull %7, i8* %8, i32 2), !insn.addr !54
  %10 = call i64 @function_bad(i64* nonnull %stack_var_-24), !insn.addr !55
  %11 = call i64 @function_good(i64* nonnull %stack_var_-24), !insn.addr !56
  store i64 0, i64* %storemerge.reg2mem, !insn.addr !57
  br label %dec_label_pc_1302, !insn.addr !57

dec_label_pc_1302:                                ; preds = %dec_label_pc_1297, %dec_label_pc_12c6
  %storemerge.reload = load i64, i64* %storemerge.reg2mem
  %12 = call i64 @__readfsqword(i64 40), !insn.addr !58
  %13 = icmp eq i64 %1, %12, !insn.addr !58
  store i64 %storemerge.reload, i64* %rax.0.reg2mem, !insn.addr !59
  br i1 %13, label %dec_label_pc_1316, label %dec_label_pc_1311, !insn.addr !59

dec_label_pc_1311:                                ; preds = %dec_label_pc_1302
  call void @__stack_chk_fail(), !insn.addr !60
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !60
  br label %dec_label_pc_1316, !insn.addr !60

dec_label_pc_1316:                                ; preds = %dec_label_pc_1311, %dec_label_pc_1302
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !61

; uselistorder directives
  uselistorder i64* %storemerge.reg2mem, { 0, 2, 1 }
  uselistorder void ()* @__stack_chk_fail, { 2, 0, 1, 3 }
  uselistorder i64 0, { 0, 1, 2, 5, 6, 8, 4, 3, 9, 7 }
  uselistorder label %dec_label_pc_1302, { 1, 0 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_1318:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !62

; uselistorder directives
  uselistorder i32 1, { 3, 10, 11, 5, 4, 13, 12, 6, 2, 9, 14, 7, 1, 0, 15, 8 }
}

declare i32 @mbstowcs(i32*, i8*, i32) local_unnamed_addr

declare void @__stack_chk_fail() local_unnamed_addr

declare i32 @printf(i8*, ...) local_unnamed_addr

declare i32 @wctomb(i8*, i32) local_unnamed_addr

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
!26 = !{i64 4521}
!27 = !{i64 4537}
!28 = !{i64 4567}
!29 = !{i64 4579}
!30 = !{i64 4603}
!31 = !{i64 4613}
!32 = !{i64 4622}
!33 = !{i64 4624}
!34 = !{i64 4630}
!35 = !{i64 4631}
!36 = !{i64 4647}
!37 = !{i64 4677}
!38 = !{i64 4689}
!39 = !{i64 4636}
!40 = !{i64 4702}
!41 = !{i64 4704}
!42 = !{i64 4731}
!43 = !{i64 4741}
!44 = !{i64 4750}
!45 = !{i64 4752}
!46 = !{i64 4758}
!47 = !{i64 4759}
!48 = !{i64 4771}
!49 = !{i64 4778}
!50 = !{i64 4797}
!51 = !{i64 4806}
!52 = !{i64 4810}
!53 = !{i64 4814}
!54 = !{i64 4832}
!55 = !{i64 4844}
!56 = !{i64 4856}
!57 = !{i64 4861}
!58 = !{i64 4870}
!59 = !{i64 4879}
!60 = !{i64 4881}
!61 = !{i64 4887}
!62 = !{i64 4900}
