source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

@global_var_4010 = global i64 0
@global_var_2004 = constant [20 x i8] c"Converted %d bytes\0A\00"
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
  %3 = call i32 @__libc_start_main(i64 4752, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !11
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
  br i1 %6, label %dec_label_pc_11fe, label %dec_label_pc_11e5, !insn.addr !29

dec_label_pc_11e5:                                ; preds = %dec_label_pc_11a9
  %7 = zext i32 %5 to i64, !insn.addr !30
  %8 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([20 x i8], [20 x i8]* @global_var_2004, i64 0, i64 0), i64 %7), !insn.addr !31
  br label %dec_label_pc_11fe, !insn.addr !31

dec_label_pc_11fe:                                ; preds = %dec_label_pc_11e5, %dec_label_pc_11a9
  %9 = call i64 @__readfsqword(i64 40), !insn.addr !32
  %10 = icmp eq i64 %2, %9, !insn.addr !32
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !33
  br i1 %10, label %dec_label_pc_1213, label %dec_label_pc_120e, !insn.addr !33

dec_label_pc_120e:                                ; preds = %dec_label_pc_11fe
  call void @__stack_chk_fail(), !insn.addr !34
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !34
  br label %dec_label_pc_1213, !insn.addr !34

dec_label_pc_1213:                                ; preds = %dec_label_pc_120e, %dec_label_pc_11fe
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !35
}

define i64 @function_good(i64* %arg1) local_unnamed_addr {
dec_label_pc_1215:
  %0 = alloca i64
  %rax.0.reg2mem = alloca i64, !insn.addr !36
  %1 = load i64, i64* %0
  %stack_var_-26 = alloca i64, align 8
  %2 = call i64 @__readfsqword(i64 40), !insn.addr !37
  %3 = icmp eq i64* %arg1, null, !insn.addr !38
  br i1 %3, label %dec_label_pc_1279, label %dec_label_pc_123b, !insn.addr !39

dec_label_pc_123b:                                ; preds = %dec_label_pc_1215
  %4 = trunc i64 %1 to i32
  %5 = bitcast i64* %stack_var_-26 to i8*, !insn.addr !40
  %6 = call i32 @wctomb(i8* nonnull %5, i32 %4), !insn.addr !40
  %7 = icmp sgt i32 %6, 0, !insn.addr !41
  %8 = icmp ult i32 %6, 10
  %or.cond = icmp eq i1 %7, %8
  br i1 %or.cond, label %dec_label_pc_1260, label %dec_label_pc_1279, !insn.addr !41

dec_label_pc_1260:                                ; preds = %dec_label_pc_123b
  %9 = zext i32 %6 to i64, !insn.addr !42
  %10 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([20 x i8], [20 x i8]* @global_var_2004, i64 0, i64 0), i64 %9), !insn.addr !43
  br label %dec_label_pc_1279, !insn.addr !43

dec_label_pc_1279:                                ; preds = %dec_label_pc_123b, %dec_label_pc_1260, %dec_label_pc_1215
  %11 = call i64 @__readfsqword(i64 40), !insn.addr !44
  %12 = icmp eq i64 %2, %11, !insn.addr !44
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !45
  br i1 %12, label %dec_label_pc_128e, label %dec_label_pc_1289, !insn.addr !45

dec_label_pc_1289:                                ; preds = %dec_label_pc_1279
  call void @__stack_chk_fail(), !insn.addr !46
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !46
  br label %dec_label_pc_128e, !insn.addr !46

dec_label_pc_128e:                                ; preds = %dec_label_pc_1289, %dec_label_pc_1279
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !47

; uselistorder directives
  uselistorder i32 %6, { 1, 2, 0 }
  uselistorder label %dec_label_pc_1279, { 1, 0, 2 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_1290:
  %rax.0.reg2mem = alloca i64, !insn.addr !48
  %stack_var_-24 = alloca i64, align 8
  %0 = trunc i64 %argc to i32, !insn.addr !49
  %1 = call i64 @__readfsqword(i64 40), !insn.addr !50
  %2 = icmp slt i32 %0, 2, !insn.addr !51
  br i1 %2, label %dec_label_pc_12e3, label %dec_label_pc_12b8, !insn.addr !51

dec_label_pc_12b8:                                ; preds = %dec_label_pc_1290
  %3 = ptrtoint i8** %argv to i64, !insn.addr !52
  %4 = add i64 %3, 8, !insn.addr !53
  %5 = inttoptr i64 %4 to i64*, !insn.addr !54
  %6 = load i64, i64* %5, align 8, !insn.addr !54
  %7 = bitcast i64* %stack_var_-24 to i32*, !insn.addr !55
  %8 = inttoptr i64 %6 to i8*, !insn.addr !55
  %9 = call i32 @mbstowcs(i32* nonnull %7, i8* %8, i32 2), !insn.addr !55
  %10 = call i64 @function_bad(i64* nonnull %stack_var_-24), !insn.addr !56
  br label %dec_label_pc_12e3, !insn.addr !56

dec_label_pc_12e3:                                ; preds = %dec_label_pc_12b8, %dec_label_pc_1290
  store i64 65, i64* %stack_var_-24, align 8, !insn.addr !57
  %11 = call i64 @function_good(i64* nonnull %stack_var_-24), !insn.addr !58
  %12 = call i64 @__readfsqword(i64 40), !insn.addr !59
  %13 = icmp eq i64 %1, %12, !insn.addr !59
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !60
  br i1 %13, label %dec_label_pc_1316, label %dec_label_pc_1311, !insn.addr !60

dec_label_pc_1311:                                ; preds = %dec_label_pc_12e3
  call void @__stack_chk_fail(), !insn.addr !61
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !61
  br label %dec_label_pc_1316, !insn.addr !61

dec_label_pc_1316:                                ; preds = %dec_label_pc_1311, %dec_label_pc_12e3
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !62

; uselistorder directives
  uselistorder i64* %stack_var_-24, { 0, 3, 1, 2 }
  uselistorder void ()* @__stack_chk_fail, { 2, 0, 1, 3 }
  uselistorder i64 0, { 0, 1, 2, 5, 6, 8, 4, 3, 9, 7 }
  uselistorder i32 2, { 1, 0 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_1318:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !63

; uselistorder directives
  uselistorder i32 1, { 3, 9, 4, 10, 5, 2, 8, 11, 6, 1, 0, 12, 7 }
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
!30 = !{i64 4584}
!31 = !{i64 4601}
!32 = !{i64 4611}
!33 = !{i64 4620}
!34 = !{i64 4622}
!35 = !{i64 4628}
!36 = !{i64 4629}
!37 = !{i64 4645}
!38 = !{i64 4660}
!39 = !{i64 4665}
!40 = !{i64 4682}
!41 = !{i64 4694}
!42 = !{i64 4707}
!43 = !{i64 4724}
!44 = !{i64 4734}
!45 = !{i64 4743}
!46 = !{i64 4745}
!47 = !{i64 4751}
!48 = !{i64 4752}
!49 = !{i64 4764}
!50 = !{i64 4771}
!51 = !{i64 4790}
!52 = !{i64 4792}
!53 = !{i64 4796}
!54 = !{i64 4800}
!55 = !{i64 4818}
!56 = !{i64 4830}
!57 = !{i64 4835}
!58 = !{i64 4856}
!59 = !{i64 4870}
!60 = !{i64 4879}
!61 = !{i64 4881}
!62 = !{i64 4887}
!63 = !{i64 4900}
