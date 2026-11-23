source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

@global_var_4010 = global i64 0
@global_var_2004 = constant [16 x i8] c"MD5 result: %s\0A\00"
@global_var_2014 = constant [20 x i8] c"SHA-256 result: %s\0A\00"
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

define i32 @function_1080(i8* %format, ...) local_unnamed_addr {
dec_label_pc_1080:
  %0 = call i32 (i8*, ...) @printf(i8* %format), !insn.addr !8
  ret i32 %0, !insn.addr !8
}

define i8* @function_1090(i8* %dest, i8* %src) local_unnamed_addr {
dec_label_pc_1090:
  %0 = call i8* @strcat(i8* %dest, i8* %src), !insn.addr !9
  ret i8* %0, !insn.addr !9
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_10a0:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !10
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !10
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !10
  %3 = call i32 @__libc_start_main(i64 4883, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !10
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

define i64 @md5_init(i64* %arg1, i64* %arg2) local_unnamed_addr {
dec_label_pc_1189:
  %0 = ptrtoint i64* %arg2 to i64
  store i64 7526466503168058477, i64* %arg2, align 8, !insn.addr !25
  %1 = add i64 %0, 5, !insn.addr !26
  %2 = inttoptr i64 %1 to i64*, !insn.addr !26
  store i64 26852751315596129, i64* %2, align 8, !insn.addr !26
  %3 = bitcast i64* %arg2 to i8*, !insn.addr !27
  %4 = bitcast i64* %arg1 to i8*, !insn.addr !27
  %5 = call i8* @strcat(i8* %3, i8* %4), !insn.addr !27
  %6 = ptrtoint i8* %5 to i64, !insn.addr !27
  ret i64 %6, !insn.addr !28
}

define i64 @sha256(i64* %arg1, i64* %arg2) local_unnamed_addr {
dec_label_pc_11d2:
  %0 = ptrtoint i64* %arg2 to i64
  store i64 7520789504838428787, i64* %arg2, align 8, !insn.addr !29
  %1 = add i64 %0, 8, !insn.addr !30
  %2 = inttoptr i64 %1 to i64*, !insn.addr !30
  store i64 26852751315596129, i64* %2, align 8, !insn.addr !30
  %3 = bitcast i64* %arg2 to i8*, !insn.addr !31
  %4 = bitcast i64* %arg1 to i8*, !insn.addr !31
  %5 = call i8* @strcat(i8* %3, i8* %4), !insn.addr !31
  %6 = ptrtoint i8* %5 to i64, !insn.addr !31
  ret i64 %6, !insn.addr !32

; uselistorder directives
  uselistorder i8* (i8*, i8*)* @strcat, { 1, 0, 2 }
}

define i64 @function_bad() local_unnamed_addr {
dec_label_pc_121b:
  %rax.0.reg2mem = alloca i64, !insn.addr !33
  %stack_var_-120 = alloca i64, align 8
  %stack_var_-135 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !34
  store i64 8532478965287118195, i64* %stack_var_-135, align 8, !insn.addr !35
  %1 = call i64 @md5_init(i64* nonnull %stack_var_-135, i64* nonnull %stack_var_-120), !insn.addr !36
  %2 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([16 x i8], [16 x i8]* @global_var_2004, i64 0, i64 0), i64* nonnull %stack_var_-120), !insn.addr !37
  %3 = call i64 @__readfsqword(i64 40), !insn.addr !38
  %4 = icmp eq i64 %0, %3, !insn.addr !38
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !39
  br i1 %4, label %dec_label_pc_1295, label %dec_label_pc_1290, !insn.addr !39

dec_label_pc_1290:                                ; preds = %dec_label_pc_121b
  call void @__stack_chk_fail(), !insn.addr !40
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !40
  br label %dec_label_pc_1295, !insn.addr !40

dec_label_pc_1295:                                ; preds = %dec_label_pc_1290, %dec_label_pc_121b
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !41
}

define i64 @function_good() local_unnamed_addr {
dec_label_pc_1297:
  %rax.0.reg2mem = alloca i64, !insn.addr !42
  %stack_var_-120 = alloca i64, align 8
  %stack_var_-135 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !43
  store i64 8532478965287118195, i64* %stack_var_-135, align 8, !insn.addr !44
  %1 = call i64 @sha256(i64* nonnull %stack_var_-135, i64* nonnull %stack_var_-120), !insn.addr !45
  %2 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([20 x i8], [20 x i8]* @global_var_2014, i64 0, i64 0), i64* nonnull %stack_var_-120), !insn.addr !46
  %3 = call i64 @__readfsqword(i64 40), !insn.addr !47
  %4 = icmp eq i64 %0, %3, !insn.addr !47
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !48
  br i1 %4, label %dec_label_pc_1311, label %dec_label_pc_130c, !insn.addr !48

dec_label_pc_130c:                                ; preds = %dec_label_pc_1297
  call void @__stack_chk_fail(), !insn.addr !49
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !49
  br label %dec_label_pc_1311, !insn.addr !49

dec_label_pc_1311:                                ; preds = %dec_label_pc_130c, %dec_label_pc_1297
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !50
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_1313:
  %0 = call i64 @function_bad(), !insn.addr !51
  %1 = call i64 @function_good(), !insn.addr !52
  ret i64 0, !insn.addr !53

; uselistorder directives
  uselistorder i64 0, { 3, 0, 5, 6, 1, 7, 8, 10, 4, 2, 11, 9 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_1338:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !54

; uselistorder directives
  uselistorder i32 1, { 1, 6, 5, 2, 8, 7, 3, 0, 9, 4 }
}

declare void @__stack_chk_fail() local_unnamed_addr

declare i32 @printf(i8*, ...) local_unnamed_addr

declare i8* @strcat(i8*, i8*) local_unnamed_addr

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
!25 = !{i64 4523}
!26 = !{i64 4536}
!27 = !{i64 4554}
!28 = !{i64 4561}
!29 = !{i64 4606}
!30 = !{i64 4609}
!31 = !{i64 4627}
!32 = !{i64 4634}
!33 = !{i64 4635}
!34 = !{i64 4647}
!35 = !{i64 4672}
!36 = !{i64 4704}
!37 = !{i64 4731}
!38 = !{i64 4741}
!39 = !{i64 4750}
!40 = !{i64 4752}
!41 = !{i64 4758}
!42 = !{i64 4759}
!43 = !{i64 4771}
!44 = !{i64 4796}
!45 = !{i64 4828}
!46 = !{i64 4855}
!47 = !{i64 4865}
!48 = !{i64 4874}
!49 = !{i64 4876}
!50 = !{i64 4882}
!51 = !{i64 4896}
!52 = !{i64 4906}
!53 = !{i64 4917}
!54 = !{i64 4932}
