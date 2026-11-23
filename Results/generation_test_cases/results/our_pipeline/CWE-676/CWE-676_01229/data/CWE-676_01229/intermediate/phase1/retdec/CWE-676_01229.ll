source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

@global_var_4010 = global i64 0
@global_var_2004 = constant [5 x i8] c"test\00"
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

define i8* @function_1080(i8* %dest, i8* %src, i32 %n) local_unnamed_addr {
dec_label_pc_1080:
  %0 = call i8* @strncpy(i8* %dest, i8* %src, i32 %n), !insn.addr !7
  ret i8* %0, !insn.addr !7
}

define i8* @function_1090(i8* %dest, i8* %src) local_unnamed_addr {
dec_label_pc_1090:
  %0 = call i8* @strcpy(i8* %dest, i8* %src), !insn.addr !8
  ret i8* %0, !insn.addr !8
}

define i32 @function_10a0(i8* %s) local_unnamed_addr {
dec_label_pc_10a0:
  %0 = call i32 @puts(i8* %s), !insn.addr !9
  ret i32 %0, !insn.addr !9
}

define void @function_10b0() local_unnamed_addr {
dec_label_pc_10b0:
  call void @__stack_chk_fail(), !insn.addr !10
  ret void, !insn.addr !10
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_10c0:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !11
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !11
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !11
  %3 = call i32 @__libc_start_main(i64 4998, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !11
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

define i64 @sink_function(i64 %arg1) local_unnamed_addr {
dec_label_pc_11a9:
  %rax.0.reg2mem = alloca i64, !insn.addr !26
  %stack_var_-40 = alloca i64, align 8
  %0 = ptrtoint i64* %stack_var_-40 to i64, !insn.addr !27
  %1 = call i64 @__readfsqword(i64 40), !insn.addr !28
  %2 = add i64 %0, -97, !insn.addr !29
  %3 = and i64 %2, -16, !insn.addr !30
  %4 = inttoptr i64 %3 to i8*, !insn.addr !31
  %5 = inttoptr i64 %arg1 to i8*, !insn.addr !31
  %6 = call i8* @strcpy(i8* %4, i8* %5), !insn.addr !31
  %7 = call i32 @puts(i8* %4), !insn.addr !32
  %8 = call i64 @__readfsqword(i64 40), !insn.addr !33
  %9 = icmp eq i64 %1, %8, !insn.addr !33
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !34
  br i1 %9, label %dec_label_pc_127e, label %dec_label_pc_1279, !insn.addr !34

dec_label_pc_1279:                                ; preds = %dec_label_pc_11a9
  call void @__stack_chk_fail(), !insn.addr !35
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !35
  br label %dec_label_pc_127e, !insn.addr !35

dec_label_pc_127e:                                ; preds = %dec_label_pc_1279, %dec_label_pc_11a9
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !36
}

define i64 @function_bad(i64 %arg1) local_unnamed_addr {
dec_label_pc_1280:
  %0 = call i64 @sink_function(i64 %arg1), !insn.addr !37
  ret i64 %0, !insn.addr !38
}

define i64 @function_good(i64 %arg1) local_unnamed_addr {
dec_label_pc_129f:
  %rax.0.reg2mem = alloca i64, !insn.addr !39
  %stack_var_-40 = alloca i64, align 8
  %0 = ptrtoint i64* %stack_var_-40 to i64, !insn.addr !40
  %1 = call i64 @__readfsqword(i64 40), !insn.addr !41
  %2 = add i64 %0, -97, !insn.addr !42
  %3 = and i64 %2, -16, !insn.addr !43
  %4 = inttoptr i64 %3 to i8*, !insn.addr !44
  %5 = inttoptr i64 %arg1 to i8*, !insn.addr !44
  %6 = call i8* @strncpy(i8* %4, i8* %5, i32 99), !insn.addr !44
  %7 = add i64 %3, 99, !insn.addr !45
  %8 = inttoptr i64 %7 to i8*, !insn.addr !46
  store i8 0, i8* %8, align 1, !insn.addr !46
  %9 = call i32 @puts(i8* %4), !insn.addr !47
  %10 = call i64 @__readfsqword(i64 40), !insn.addr !48
  %11 = icmp eq i64 %1, %10, !insn.addr !48
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !49
  br i1 %11, label %dec_label_pc_1384, label %dec_label_pc_137f, !insn.addr !49

dec_label_pc_137f:                                ; preds = %dec_label_pc_129f
  call void @__stack_chk_fail(), !insn.addr !50
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !50
  br label %dec_label_pc_1384, !insn.addr !50

dec_label_pc_1384:                                ; preds = %dec_label_pc_137f, %dec_label_pc_129f
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !51

; uselistorder directives
  uselistorder i64 %3, { 1, 0 }
  uselistorder i32 (i8*)* @puts, { 1, 0, 2 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_1386:
  %0 = trunc i64 %argc to i32, !insn.addr !52
  %1 = icmp slt i32 %0, 2, !insn.addr !53
  br i1 %1, label %dec_label_pc_13b4, label %dec_label_pc_139f, !insn.addr !53

dec_label_pc_139f:                                ; preds = %dec_label_pc_1386
  %2 = ptrtoint i8** %argv to i64, !insn.addr !54
  %3 = add i64 %2, 8, !insn.addr !55
  %4 = inttoptr i64 %3 to i64*, !insn.addr !56
  %5 = load i64, i64* %4, align 8, !insn.addr !56
  %6 = call i64 @function_bad(i64 %5), !insn.addr !57
  br label %dec_label_pc_13c3, !insn.addr !58

dec_label_pc_13b4:                                ; preds = %dec_label_pc_1386
  %7 = call i64 @function_bad(i64 ptrtoint ([5 x i8]* @global_var_2004 to i64)), !insn.addr !59
  br label %dec_label_pc_13c3, !insn.addr !59

dec_label_pc_13c3:                                ; preds = %dec_label_pc_13b4, %dec_label_pc_139f
  %8 = call i64 @function_good(i64 ptrtoint ([5 x i8]* @global_var_2004 to i64)), !insn.addr !60
  ret i64 0, !insn.addr !61

; uselistorder directives
  uselistorder i64 0, { 3, 0, 1, 6, 4, 2, 7, 5 }
  uselistorder i64 (i64)* @function_bad, { 1, 0 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_13dc:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !62

; uselistorder directives
  uselistorder i32 1, { 1, 5, 2, 6, 3, 0, 7, 4 }
}

declare i8* @strncpy(i8*, i8*, i32) local_unnamed_addr

declare i8* @strcpy(i8*, i8*) local_unnamed_addr

declare i32 @puts(i8*) local_unnamed_addr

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
!27 = !{i64 4529}
!28 = !{i64 4537}
!29 = !{i64 4666}
!30 = !{i64 4670}
!31 = !{i64 4696}
!32 = !{i64 4708}
!33 = !{i64 4718}
!34 = !{i64 4727}
!35 = !{i64 4729}
!36 = !{i64 4735}
!37 = !{i64 4759}
!38 = !{i64 4766}
!39 = !{i64 4767}
!40 = !{i64 4775}
!41 = !{i64 4783}
!42 = !{i64 4912}
!43 = !{i64 4916}
!44 = !{i64 4947}
!45 = !{i64 4956}
!46 = !{i64 4960}
!47 = !{i64 4970}
!48 = !{i64 4980}
!49 = !{i64 4989}
!50 = !{i64 4991}
!51 = !{i64 4997}
!52 = !{i64 5010}
!53 = !{i64 5021}
!54 = !{i64 5023}
!55 = !{i64 5027}
!56 = !{i64 5031}
!57 = !{i64 5037}
!58 = !{i64 5042}
!59 = !{i64 5054}
!60 = !{i64 5069}
!61 = !{i64 5080}
!62 = !{i64 5096}
