source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

@global_var_4010 = global i64 0
@global_var_2004 = constant [13 x i8] c"MD5 result: \00"
@global_var_2011 = constant [5 x i8] c"%02x\00"
@global_var_2016 = constant [16 x i8] c"SHA256 result: \00"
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

define i32 @function_1070(i32 %c) local_unnamed_addr {
dec_label_pc_1070:
  %0 = call i32 @putchar(i32 %c), !insn.addr !7
  ret i32 %0, !insn.addr !7
}

define void @function_1080() local_unnamed_addr {
dec_label_pc_1080:
  call void @__stack_chk_fail(), !insn.addr !8
  ret void, !insn.addr !8
}

define i32 @function_1090(i8* %format, ...) local_unnamed_addr {
dec_label_pc_1090:
  %0 = call i32 (i8*, ...) @printf(i8* %format), !insn.addr !9
  ret i32 %0, !insn.addr !9
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_10a0:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !10
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !10
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !10
  %3 = call i32 @__libc_start_main(i64 4997, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !10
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

define i64 @md5_transform(i64* %arg1, i64* %arg2) local_unnamed_addr {
dec_label_pc_1189:
  %indvars.iv.reg2mem = alloca i64, !insn.addr !25
  %0 = ptrtoint i64* %arg2 to i64
  %1 = ptrtoint i64* %arg1 to i64
  store i64 0, i64* %indvars.iv.reg2mem
  br label %dec_label_pc_11a2

dec_label_pc_11a2:                                ; preds = %dec_label_pc_11a2, %dec_label_pc_1189
  %indvars.iv.reload = load i64, i64* %indvars.iv.reg2mem
  %2 = add i64 %indvars.iv.reload, %1, !insn.addr !26
  %3 = inttoptr i64 %2 to i8*, !insn.addr !27
  %4 = load i8, i8* %3, align 1, !insn.addr !27
  %5 = add i64 %indvars.iv.reload, %0, !insn.addr !28
  %6 = xor i8 %4, 85
  %7 = inttoptr i64 %5 to i8*, !insn.addr !29
  store i8 %6, i8* %7, align 1, !insn.addr !29
  %indvars.iv.next = add nuw nsw i64 %indvars.iv.reload, 1
  %exitcond = icmp eq i64 %indvars.iv.next, 16
  store i64 %indvars.iv.next, i64* %indvars.iv.reg2mem, !insn.addr !30
  br i1 %exitcond, label %dec_label_pc_11ce, label %dec_label_pc_11a2, !insn.addr !30

dec_label_pc_11ce:                                ; preds = %dec_label_pc_11a2
  ret i64 %5, !insn.addr !31

; uselistorder directives
  uselistorder i64 %indvars.iv.reload, { 0, 2, 1 }
  uselistorder i64* %indvars.iv.reg2mem, { 1, 0, 2 }
}

define i64 @sha256_transform(i64* %arg1, i64* %arg2) local_unnamed_addr {
dec_label_pc_11d2:
  %indvars.iv.reg2mem = alloca i64, !insn.addr !32
  %0 = ptrtoint i64* %arg2 to i64
  %1 = ptrtoint i64* %arg1 to i64
  store i64 0, i64* %indvars.iv.reg2mem
  br label %dec_label_pc_11eb

dec_label_pc_11eb:                                ; preds = %dec_label_pc_11eb, %dec_label_pc_11d2
  %indvars.iv.reload = load i64, i64* %indvars.iv.reg2mem
  %2 = add i64 %indvars.iv.reload, %1, !insn.addr !33
  %3 = inttoptr i64 %2 to i8*, !insn.addr !34
  %4 = load i8, i8* %3, align 1, !insn.addr !34
  %5 = add i64 %indvars.iv.reload, %0, !insn.addr !35
  %6 = xor i8 %4, -86, !insn.addr !36
  %7 = inttoptr i64 %5 to i8*, !insn.addr !37
  store i8 %6, i8* %7, align 1, !insn.addr !37
  %indvars.iv.next = add nuw nsw i64 %indvars.iv.reload, 1
  %exitcond = icmp eq i64 %indvars.iv.next, 32
  store i64 %indvars.iv.next, i64* %indvars.iv.reg2mem, !insn.addr !38
  br i1 %exitcond, label %dec_label_pc_1217, label %dec_label_pc_11eb, !insn.addr !38

dec_label_pc_1217:                                ; preds = %dec_label_pc_11eb
  ret i64 %5, !insn.addr !39

; uselistorder directives
  uselistorder i64 %indvars.iv.reload, { 0, 2, 1 }
  uselistorder i64* %indvars.iv.reg2mem, { 1, 0, 2 }
}

define i64 @function_bad() local_unnamed_addr {
dec_label_pc_121b:
  %rax.0.reg2mem = alloca i64, !insn.addr !40
  %indvars.iv.reg2mem = alloca i64, !insn.addr !40
  %stack_var_-40 = alloca i64, align 8
  %stack_var_-55 = alloca i64, align 8
  %stack_var_-8 = alloca i64, align 8
  %0 = ptrtoint i64* %stack_var_-8 to i64, !insn.addr !41
  %1 = call i64 @__readfsqword(i64 40), !insn.addr !42
  store i64 8532478965287118195, i64* %stack_var_-55, align 8, !insn.addr !43
  %2 = call i64 @md5_transform(i64* nonnull %stack_var_-55, i64* nonnull %stack_var_-40), !insn.addr !44
  %3 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([13 x i8], [13 x i8]* @global_var_2004, i64 0, i64 0)), !insn.addr !45
  %4 = add i64 %0, -32, !insn.addr !46
  store i64 0, i64* %indvars.iv.reg2mem
  br label %dec_label_pc_1282

dec_label_pc_1282:                                ; preds = %dec_label_pc_1282, %dec_label_pc_121b
  %indvars.iv.reload = load i64, i64* %indvars.iv.reg2mem
  %5 = add i64 %4, %indvars.iv.reload, !insn.addr !46
  %6 = inttoptr i64 %5 to i8*, !insn.addr !46
  %7 = load i8, i8* %6, align 1, !insn.addr !46
  %8 = zext i8 %7 to i32, !insn.addr !47
  %9 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([5 x i8], [5 x i8]* @global_var_2011, i64 0, i64 0), i32 %8), !insn.addr !48
  %indvars.iv.next = add nuw nsw i64 %indvars.iv.reload, 1
  %exitcond = icmp eq i64 %indvars.iv.next, 16
  store i64 %indvars.iv.next, i64* %indvars.iv.reg2mem, !insn.addr !49
  br i1 %exitcond, label %dec_label_pc_12af, label %dec_label_pc_1282, !insn.addr !49

dec_label_pc_12af:                                ; preds = %dec_label_pc_1282
  %10 = call i32 @putchar(i32 10), !insn.addr !50
  %11 = call i64 @__readfsqword(i64 40), !insn.addr !51
  %12 = icmp eq i64 %1, %11, !insn.addr !51
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !52
  br i1 %12, label %dec_label_pc_12ce, label %dec_label_pc_12c9, !insn.addr !52

dec_label_pc_12c9:                                ; preds = %dec_label_pc_12af
  call void @__stack_chk_fail(), !insn.addr !53
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !53
  br label %dec_label_pc_12ce, !insn.addr !53

dec_label_pc_12ce:                                ; preds = %dec_label_pc_12c9, %dec_label_pc_12af
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !54

; uselistorder directives
  uselistorder i64* %indvars.iv.reg2mem, { 1, 0, 2 }
}

define i64 @function_good() local_unnamed_addr {
dec_label_pc_12d0:
  %rax.0.reg2mem = alloca i64, !insn.addr !55
  %indvars.iv.reg2mem = alloca i64, !insn.addr !55
  %stack_var_-56 = alloca i64, align 8
  %stack_var_-71 = alloca i64, align 8
  %stack_var_-8 = alloca i64, align 8
  %0 = ptrtoint i64* %stack_var_-8 to i64, !insn.addr !56
  %1 = call i64 @__readfsqword(i64 40), !insn.addr !57
  store i64 8532478965287118195, i64* %stack_var_-71, align 8, !insn.addr !58
  %2 = call i64 @sha256_transform(i64* nonnull %stack_var_-71, i64* nonnull %stack_var_-56), !insn.addr !59
  %3 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([16 x i8], [16 x i8]* @global_var_2016, i64 0, i64 0)), !insn.addr !60
  %4 = add i64 %0, -48, !insn.addr !61
  store i64 0, i64* %indvars.iv.reg2mem
  br label %dec_label_pc_1337

dec_label_pc_1337:                                ; preds = %dec_label_pc_1337, %dec_label_pc_12d0
  %indvars.iv.reload = load i64, i64* %indvars.iv.reg2mem
  %5 = add i64 %4, %indvars.iv.reload, !insn.addr !61
  %6 = inttoptr i64 %5 to i8*, !insn.addr !61
  %7 = load i8, i8* %6, align 1, !insn.addr !61
  %8 = zext i8 %7 to i32, !insn.addr !62
  %9 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([5 x i8], [5 x i8]* @global_var_2011, i64 0, i64 0), i32 %8), !insn.addr !63
  %indvars.iv.next = add nuw nsw i64 %indvars.iv.reload, 1
  %exitcond = icmp eq i64 %indvars.iv.next, 32
  store i64 %indvars.iv.next, i64* %indvars.iv.reg2mem, !insn.addr !64
  br i1 %exitcond, label %dec_label_pc_1364, label %dec_label_pc_1337, !insn.addr !64

dec_label_pc_1364:                                ; preds = %dec_label_pc_1337
  %10 = call i32 @putchar(i32 10), !insn.addr !65
  %11 = call i64 @__readfsqword(i64 40), !insn.addr !66
  %12 = icmp eq i64 %1, %11, !insn.addr !66
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !67
  br i1 %12, label %dec_label_pc_1383, label %dec_label_pc_137e, !insn.addr !67

dec_label_pc_137e:                                ; preds = %dec_label_pc_1364
  call void @__stack_chk_fail(), !insn.addr !68
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !68
  br label %dec_label_pc_1383, !insn.addr !68

dec_label_pc_1383:                                ; preds = %dec_label_pc_137e, %dec_label_pc_1364
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !69

; uselistorder directives
  uselistorder i64* %indvars.iv.reg2mem, { 1, 0, 2 }
  uselistorder i32 (i32)* @putchar, { 1, 0, 2 }
  uselistorder i32 (i8*, ...)* @printf, { 3, 0, 2, 1, 4 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_1385:
  %0 = call i64 @function_bad(), !insn.addr !70
  %1 = call i64 @function_good(), !insn.addr !71
  ret i64 0, !insn.addr !72

; uselistorder directives
  uselistorder i64 0, { 7, 0, 1, 9, 10, 2, 11, 12, 3, 13, 14, 4, 5, 16, 8, 6, 17, 15 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_13a8:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !73

; uselistorder directives
  uselistorder i32 1, { 1, 11, 10, 9, 3, 2, 14, 13, 12, 5, 4, 6, 7, 0, 15, 8 }
}

declare i32 @putchar(i32) local_unnamed_addr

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
!26 = !{i64 4524}
!27 = !{i64 4527}
!28 = !{i64 4540}
!29 = !{i64 4546}
!30 = !{i64 4556}
!31 = !{i64 4561}
!32 = !{i64 4562}
!33 = !{i64 4597}
!34 = !{i64 4600}
!35 = !{i64 4613}
!36 = !{i64 4616}
!37 = !{i64 4619}
!38 = !{i64 4629}
!39 = !{i64 4634}
!40 = !{i64 4635}
!41 = !{i64 4640}
!42 = !{i64 4647}
!43 = !{i64 4672}
!44 = !{i64 4704}
!45 = !{i64 4724}
!46 = !{i64 4743}
!47 = !{i64 4751}
!48 = !{i64 4768}
!49 = !{i64 4781}
!50 = !{i64 4788}
!51 = !{i64 4798}
!52 = !{i64 4807}
!53 = !{i64 4809}
!54 = !{i64 4815}
!55 = !{i64 4816}
!56 = !{i64 4821}
!57 = !{i64 4828}
!58 = !{i64 4853}
!59 = !{i64 4885}
!60 = !{i64 4905}
!61 = !{i64 4924}
!62 = !{i64 4932}
!63 = !{i64 4949}
!64 = !{i64 4962}
!65 = !{i64 4969}
!66 = !{i64 4979}
!67 = !{i64 4988}
!68 = !{i64 4990}
!69 = !{i64 4996}
!70 = !{i64 5010}
!71 = !{i64 5020}
!72 = !{i64 5031}
!73 = !{i64 5044}
