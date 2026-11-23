source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

@global_var_4010 = global i64 0
@global_var_2004 = constant [14 x i8] c"MD5 hash: %s\0A\00"
@global_var_2012 = constant [18 x i8] c"SHA-256 hash: %s\0A\00"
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

define void @function_1060() local_unnamed_addr {
dec_label_pc_1060:
  call void @__stack_chk_fail(), !insn.addr !7
  ret void, !insn.addr !7
}

define i32 @function_1070(i8* %format, ...) local_unnamed_addr {
dec_label_pc_1070:
  %0 = call i32 (i8*, ...) @printf(i8* %format), !insn.addr !8
  ret i32 %0, !insn.addr !8
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_1080:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !9
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !9
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !9
  %3 = call i32 @__libc_start_main(i64 4891, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !9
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

define i64 @md5_init(i32* %arg1, i64* %arg2) local_unnamed_addr {
dec_label_pc_1169:
  %0 = ptrtoint i64* %arg2 to i64
  store i64 4135539451683222628, i64* %arg2, align 8, !insn.addr !24
  %1 = add i64 %0, 8, !insn.addr !25
  %2 = inttoptr i64 %1 to i64*, !insn.addr !25
  store i64 3760561086151026232, i64* %2, align 8, !insn.addr !25
  %3 = add i64 %0, 16, !insn.addr !26
  %4 = inttoptr i64 %3 to i64*, !insn.addr !26
  store i64 4051332218926676325, i64* %4, align 8, !insn.addr !26
  %5 = add i64 %0, 24, !insn.addr !27
  %6 = inttoptr i64 %5 to i64*, !insn.addr !27
  store i64 7293353321415730021, i64* %6, align 8, !insn.addr !27
  %7 = add i64 %0, 32, !insn.addr !28
  %8 = inttoptr i64 %7 to i8*, !insn.addr !28
  store i8 0, i8* %8, align 1, !insn.addr !28
  ret i64 %0, !insn.addr !29

; uselistorder directives
  uselistorder i64 %0, { 4, 3, 2, 1, 0 }
}

define i64 @sha256(i32* %arg1, i64* %arg2) local_unnamed_addr {
dec_label_pc_11bb:
  %0 = ptrtoint i64* %arg2 to i64
  store i64 3617574001303499621, i64* %arg2, align 8, !insn.addr !30
  %1 = add i64 %0, 8, !insn.addr !31
  %2 = inttoptr i64 %1 to i64*, !insn.addr !31
  store i64 3760896227603265593, i64* %2, align 8, !insn.addr !31
  %3 = add i64 %0, 16, !insn.addr !32
  %4 = inttoptr i64 %3 to i64*, !insn.addr !32
  store i64 4063148903160504633, i64* %4, align 8, !insn.addr !32
  %5 = add i64 %0, 24, !insn.addr !33
  %6 = inttoptr i64 %5 to i64*, !insn.addr !33
  store i64 3761131733592193337, i64* %6, align 8, !insn.addr !33
  %7 = add i64 %0, 32, !insn.addr !34
  %8 = inttoptr i64 %7 to i64*, !insn.addr !34
  store i64 3775477963728959282, i64* %8, align 8, !insn.addr !34
  %9 = add i64 %0, 40, !insn.addr !35
  %10 = inttoptr i64 %9 to i64*, !insn.addr !35
  store i64 7148394830097888310, i64* %10, align 8, !insn.addr !35
  %11 = add i64 %0, 48, !insn.addr !36
  %12 = inttoptr i64 %11 to i64*, !insn.addr !36
  store i64 7075499407444620385, i64* %12, align 8, !insn.addr !36
  %13 = add i64 %0, 56, !insn.addr !37
  %14 = inttoptr i64 %13 to i64*, !insn.addr !37
  store i64 3834032652176144439, i64* %14, align 8, !insn.addr !37
  %15 = add i64 %0, 64, !insn.addr !38
  %16 = inttoptr i64 %15 to i8*, !insn.addr !38
  store i8 0, i8* %16, align 1, !insn.addr !38
  ret i64 %0, !insn.addr !39

; uselistorder directives
  uselistorder i64 %0, { 8, 1, 7, 6, 5, 4, 3, 2, 0 }
}

define i64 @function_bad() local_unnamed_addr {
dec_label_pc_1245:
  %rax.0.reg2mem = alloca i64, !insn.addr !40
  %stack_var_-56 = alloca i64, align 8
  %stack_var_-61 = alloca i32, align 4
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !41
  store i32 1953719668, i32* %stack_var_-61, align 4, !insn.addr !42
  %1 = call i64 @md5_init(i32* nonnull %stack_var_-61, i64* nonnull %stack_var_-56), !insn.addr !43
  %2 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([14 x i8], [14 x i8]* @global_var_2004, i64 0, i64 0), i64* nonnull %stack_var_-56), !insn.addr !44
  %3 = call i64 @__readfsqword(i64 40), !insn.addr !45
  %4 = icmp eq i64 %0, %3, !insn.addr !45
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !46
  br i1 %4, label %dec_label_pc_12ae, label %dec_label_pc_12a9, !insn.addr !46

dec_label_pc_12a9:                                ; preds = %dec_label_pc_1245
  call void @__stack_chk_fail(), !insn.addr !47
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !47
  br label %dec_label_pc_12ae, !insn.addr !47

dec_label_pc_12ae:                                ; preds = %dec_label_pc_12a9, %dec_label_pc_1245
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !48
}

define i64 @function_good() local_unnamed_addr {
dec_label_pc_12b0:
  %rax.0.reg2mem = alloca i64, !insn.addr !49
  %stack_var_-88 = alloca i64, align 8
  %stack_var_-93 = alloca i32, align 4
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !50
  store i32 1953719668, i32* %stack_var_-93, align 4, !insn.addr !51
  %1 = call i64 @sha256(i32* nonnull %stack_var_-93, i64* nonnull %stack_var_-88), !insn.addr !52
  %2 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([18 x i8], [18 x i8]* @global_var_2012, i64 0, i64 0), i64* nonnull %stack_var_-88), !insn.addr !53
  %3 = call i64 @__readfsqword(i64 40), !insn.addr !54
  %4 = icmp eq i64 %0, %3, !insn.addr !54
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !55
  br i1 %4, label %dec_label_pc_1319, label %dec_label_pc_1314, !insn.addr !55

dec_label_pc_1314:                                ; preds = %dec_label_pc_12b0
  call void @__stack_chk_fail(), !insn.addr !56
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !56
  br label %dec_label_pc_1319, !insn.addr !56

dec_label_pc_1319:                                ; preds = %dec_label_pc_1314, %dec_label_pc_12b0
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !57

; uselistorder directives
  uselistorder void ()* @__stack_chk_fail, { 1, 0, 2 }
  uselistorder i32 (i8*, ...)* @printf, { 1, 0, 2 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_131b:
  %0 = call i64 @function_bad(), !insn.addr !58
  %1 = call i64 @function_good(), !insn.addr !59
  ret i64 0, !insn.addr !60

; uselistorder directives
  uselistorder i64 0, { 3, 0, 5, 6, 1, 7, 8, 10, 4, 2, 11, 9 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_1340:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !61

; uselistorder directives
  uselistorder i32 1, { 1, 6, 5, 2, 8, 7, 3, 0, 9, 4 }
}

declare void @__stack_chk_fail() local_unnamed_addr

declare i32 @printf(i8*, ...) local_unnamed_addr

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
!24 = !{i64 4497}
!25 = !{i64 4500}
!26 = !{i64 4524}
!27 = !{i64 4528}
!28 = !{i64 4532}
!29 = !{i64 4538}
!30 = !{i64 4579}
!31 = !{i64 4582}
!32 = !{i64 4606}
!33 = !{i64 4610}
!34 = !{i64 4634}
!35 = !{i64 4638}
!36 = !{i64 4662}
!37 = !{i64 4666}
!38 = !{i64 4670}
!39 = !{i64 4676}
!40 = !{i64 4677}
!41 = !{i64 4689}
!42 = !{i64 4704}
!43 = !{i64 4729}
!44 = !{i64 4756}
!45 = !{i64 4766}
!46 = !{i64 4775}
!47 = !{i64 4777}
!48 = !{i64 4783}
!49 = !{i64 4784}
!50 = !{i64 4796}
!51 = !{i64 4811}
!52 = !{i64 4836}
!53 = !{i64 4863}
!54 = !{i64 4873}
!55 = !{i64 4882}
!56 = !{i64 4884}
!57 = !{i64 4890}
!58 = !{i64 4904}
!59 = !{i64 4914}
!60 = !{i64 4925}
!61 = !{i64 4940}
