source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

%_IO_FILE = type { i32 }

@global_var_4010 = global i64 0
@global_var_2008 = constant [3 x i8] c"rb\00"
@global_var_200b = constant [13 x i8] c"/dev/urandom\00"
@global_var_2018 = constant [35 x i8] c"Insecure session token generated: \00"
@global_var_203b = constant [5 x i8] c"%02x\00"
@global_var_2040 = constant [33 x i8] c"Secure session token generated: \00"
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

define void @function_10a0(i64* %d) local_unnamed_addr {
dec_label_pc_10a0:
  call void @__cxa_finalize(i64* %d), !insn.addr !6
  ret void, !insn.addr !6
}

define i32 @function_10b0(i32 %c) local_unnamed_addr {
dec_label_pc_10b0:
  %0 = call i32 @putchar(i32 %c), !insn.addr !7
  ret i32 %0, !insn.addr !7
}

define i32 @function_10c0(i64* %ptr, i32 %size, i32 %n, %_IO_FILE* %stream) local_unnamed_addr {
dec_label_pc_10c0:
  %0 = call i32 @fread(i64* %ptr, i32 %size, i32 %n, %_IO_FILE* %stream), !insn.addr !8
  ret i32 %0, !insn.addr !8
}

define i32 @function_10d0(%_IO_FILE* %stream) local_unnamed_addr {
dec_label_pc_10d0:
  %0 = call i32 @fclose(%_IO_FILE* %stream), !insn.addr !9
  ret i32 %0, !insn.addr !9
}

define void @function_10e0() local_unnamed_addr {
dec_label_pc_10e0:
  call void @__stack_chk_fail(), !insn.addr !10
  ret void, !insn.addr !10
}

define i32 @function_10f0(i8* %format, ...) local_unnamed_addr {
dec_label_pc_10f0:
  %0 = call i32 (i8*, ...) @printf(i8* %format), !insn.addr !11
  ret i32 %0, !insn.addr !11
}

define %_IO_FILE* @function_1100(i8* %filename, i8* %modes) local_unnamed_addr {
dec_label_pc_1100:
  %0 = call %_IO_FILE* @fopen(i8* %filename, i8* %modes), !insn.addr !12
  ret %_IO_FILE* %0, !insn.addr !12
}

define i32 @function_1110() local_unnamed_addr {
dec_label_pc_1110:
  %0 = call i32 @rand(), !insn.addr !13
  ret i32 %0, !insn.addr !13
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_1120:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !14
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !14
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !14
  %3 = call i32 @__libc_start_main(i64 5173, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !14
  %4 = call i64 @__asm_hlt(), !insn.addr !15
  unreachable, !insn.addr !15
}

define i64 @deregister_tm_clones() local_unnamed_addr {
dec_label_pc_1150:
  ret i64 ptrtoint (i64* @global_var_4010 to i64), !insn.addr !16
}

define i64 @register_tm_clones() local_unnamed_addr {
dec_label_pc_1180:
  ret i64 0, !insn.addr !17
}

define i64 @__do_global_dtors_aux() local_unnamed_addr {
dec_label_pc_11c0:
  %0 = alloca i64
  %1 = load i64, i64* %0
  %2 = load i8, i8* bitcast (i64* @global_var_4010 to i8*), align 8, !insn.addr !18
  %3 = icmp eq i8 %2, 0, !insn.addr !18
  %4 = icmp eq i1 %3, false, !insn.addr !19
  br i1 %4, label %dec_label_pc_11f8, label %dec_label_pc_11cd, !insn.addr !19

dec_label_pc_11cd:                                ; preds = %dec_label_pc_11c0
  %5 = load i64, i64* inttoptr (i64 16376 to i64*), align 8, !insn.addr !20
  %6 = icmp eq i64 %5, 0, !insn.addr !20
  br i1 %6, label %dec_label_pc_11e7, label %dec_label_pc_11db, !insn.addr !21

dec_label_pc_11db:                                ; preds = %dec_label_pc_11cd
  %7 = load i64, i64* inttoptr (i64 16392 to i64*), align 8, !insn.addr !22
  %8 = inttoptr i64 %7 to i64*, !insn.addr !23
  call void @__cxa_finalize(i64* %8), !insn.addr !23
  br label %dec_label_pc_11e7, !insn.addr !23

dec_label_pc_11e7:                                ; preds = %dec_label_pc_11db, %dec_label_pc_11cd
  %9 = call i64 @deregister_tm_clones(), !insn.addr !24
  store i8 1, i8* bitcast (i64* @global_var_4010 to i8*), align 8, !insn.addr !25
  ret i64 %9, !insn.addr !26

dec_label_pc_11f8:                                ; preds = %dec_label_pc_11c0
  ret i64 %1, !insn.addr !27
}

define i64 @frame_dummy() local_unnamed_addr {
dec_label_pc_1200:
  %0 = call i64 @register_tm_clones(), !insn.addr !28
  ret i64 %0, !insn.addr !28
}

define i64 @random_fill(i64* %arg1, i64 %arg2) local_unnamed_addr {
dec_label_pc_1209:
  %storemerge1.reg2mem = alloca i64, !insn.addr !29
  %0 = ptrtoint i64* %arg1 to i64
  %1 = icmp eq i64 %arg2, 0, !insn.addr !30
  store i64 0, i64* %storemerge1.reg2mem, !insn.addr !31
  br i1 %1, label %dec_label_pc_1263, label %dec_label_pc_1227, !insn.addr !31

dec_label_pc_1227:                                ; preds = %dec_label_pc_1209, %dec_label_pc_1227
  %storemerge1.reload = load i64, i64* %storemerge1.reg2mem
  %2 = call i32 @rand(), !insn.addr !32
  %3 = mul i64 %storemerge1.reload, 4, !insn.addr !33
  %4 = add i64 %3, %0, !insn.addr !34
  %5 = srem i32 %2, 256, !insn.addr !35
  %6 = inttoptr i64 %4 to i32*, !insn.addr !36
  store i32 %5, i32* %6, align 4, !insn.addr !36
  %7 = add nuw i64 %storemerge1.reload, 1, !insn.addr !37
  %exitcond = icmp eq i64 %7, %arg2
  store i64 %7, i64* %storemerge1.reg2mem, !insn.addr !31
  br i1 %exitcond, label %dec_label_pc_1263, label %dec_label_pc_1227, !insn.addr !31

dec_label_pc_1263:                                ; preds = %dec_label_pc_1227, %dec_label_pc_1209
  ret i64 %arg2, !insn.addr !38

; uselistorder directives
  uselistorder i64* %storemerge1.reg2mem, { 2, 0, 1 }
  uselistorder label %dec_label_pc_1227, { 1, 0 }
}

define i64 @random_secure(i64* %arg1, i64 %arg2) local_unnamed_addr {
dec_label_pc_1267:
  %rax.0.reg2mem = alloca i64, !insn.addr !39
  %storemerge2.reg2mem = alloca i64, !insn.addr !39
  %0 = call %_IO_FILE* @fopen(i8* getelementptr inbounds ([13 x i8], [13 x i8]* @global_var_200b, i64 0, i64 0), i8* getelementptr inbounds ([3 x i8], [3 x i8]* @global_var_2008, i64 0, i64 0)), !insn.addr !40
  %1 = icmp eq %_IO_FILE* %0, null, !insn.addr !41
  br i1 %1, label %dec_label_pc_1302.preheader, label %dec_label_pc_129f, !insn.addr !42

dec_label_pc_1302.preheader:                      ; preds = %dec_label_pc_1267
  %2 = ptrtoint i64* %arg1 to i64
  %3 = icmp eq i64 %arg2, 0, !insn.addr !43
  store i64 0, i64* %storemerge2.reg2mem, !insn.addr !44
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !44
  br i1 %3, label %dec_label_pc_130c, label %dec_label_pc_12d0, !insn.addr !44

dec_label_pc_129f:                                ; preds = %dec_label_pc_1267
  %4 = trunc i64 %arg2 to i32, !insn.addr !45
  %5 = call i32 @fread(i64* %arg1, i32 4, i32 %4, %_IO_FILE* nonnull %0), !insn.addr !45
  %6 = call i32 @fclose(%_IO_FILE* nonnull %0), !insn.addr !46
  %7 = sext i32 %6 to i64, !insn.addr !46
  store i64 %7, i64* %rax.0.reg2mem, !insn.addr !47
  br label %dec_label_pc_130c, !insn.addr !47

dec_label_pc_12d0:                                ; preds = %dec_label_pc_1302.preheader, %dec_label_pc_12d0
  %storemerge2.reload = load i64, i64* %storemerge2.reg2mem
  %8 = call i32 @rand(), !insn.addr !48
  %9 = mul i64 %storemerge2.reload, 4, !insn.addr !49
  %10 = add i64 %9, %2, !insn.addr !50
  %11 = srem i32 %8, 256, !insn.addr !51
  %12 = inttoptr i64 %10 to i32*, !insn.addr !52
  store i32 %11, i32* %12, align 4, !insn.addr !52
  %13 = add nuw i64 %storemerge2.reload, 1, !insn.addr !53
  %exitcond = icmp eq i64 %13, %arg2
  store i64 %13, i64* %storemerge2.reg2mem, !insn.addr !44
  store i64 %arg2, i64* %rax.0.reg2mem, !insn.addr !44
  br i1 %exitcond, label %dec_label_pc_130c, label %dec_label_pc_12d0, !insn.addr !44

dec_label_pc_130c:                                ; preds = %dec_label_pc_12d0, %dec_label_pc_1302.preheader, %dec_label_pc_129f
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !54

; uselistorder directives
  uselistorder %_IO_FILE* %0, { 1, 0, 2 }
  uselistorder i64* %storemerge2.reg2mem, { 2, 0, 1 }
  uselistorder i64* %rax.0.reg2mem, { 0, 1, 3, 2 }
  uselistorder i32 ()* @rand, { 1, 0, 2 }
  uselistorder i64 %arg2, { 0, 1, 3, 2 }
  uselistorder label %dec_label_pc_130c, { 0, 2, 1 }
  uselistorder label %dec_label_pc_12d0, { 1, 0 }
}

define i64 @function_bad() local_unnamed_addr {
dec_label_pc_130f:
  %rax.0.reg2mem = alloca i64, !insn.addr !55
  %indvars.iv.reg2mem = alloca i64, !insn.addr !55
  %stack_var_-88 = alloca i64, align 8
  %stack_var_-8 = alloca i64, align 8
  %0 = ptrtoint i64* %stack_var_-8 to i64, !insn.addr !56
  %1 = call i64 @__readfsqword(i64 40), !insn.addr !57
  %2 = call i64 @random_fill(i64* nonnull %stack_var_-88, i64 16), !insn.addr !58
  %3 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([35 x i8], [35 x i8]* @global_var_2018, i64 0, i64 0)), !insn.addr !59
  %4 = add i64 %0, -80, !insn.addr !60
  store i64 0, i64* %indvars.iv.reg2mem
  br label %dec_label_pc_1358

dec_label_pc_1358:                                ; preds = %dec_label_pc_1358, %dec_label_pc_130f
  %indvars.iv.reload = load i64, i64* %indvars.iv.reg2mem
  %5 = mul i64 %indvars.iv.reload, 4, !insn.addr !60
  %6 = add i64 %4, %5, !insn.addr !60
  %7 = inttoptr i64 %6 to i32*, !insn.addr !60
  %8 = load i32, i32* %7, align 4, !insn.addr !60
  %9 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([5 x i8], [5 x i8]* @global_var_203b, i64 0, i64 0), i32 %8), !insn.addr !61
  %indvars.iv.next = add nuw nsw i64 %indvars.iv.reload, 1
  %exitcond = icmp eq i64 %indvars.iv.next, 16
  store i64 %indvars.iv.next, i64* %indvars.iv.reg2mem, !insn.addr !62
  br i1 %exitcond, label %dec_label_pc_1381, label %dec_label_pc_1358, !insn.addr !62

dec_label_pc_1381:                                ; preds = %dec_label_pc_1358
  %10 = call i32 @putchar(i32 10), !insn.addr !63
  %11 = call i64 @__readfsqword(i64 40), !insn.addr !64
  %12 = icmp eq i64 %1, %11, !insn.addr !64
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !65
  br i1 %12, label %dec_label_pc_13a0, label %dec_label_pc_139b, !insn.addr !65

dec_label_pc_139b:                                ; preds = %dec_label_pc_1381
  call void @__stack_chk_fail(), !insn.addr !66
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !66
  br label %dec_label_pc_13a0, !insn.addr !66

dec_label_pc_13a0:                                ; preds = %dec_label_pc_139b, %dec_label_pc_1381
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !67

; uselistorder directives
  uselistorder i64* %indvars.iv.reg2mem, { 1, 0, 2 }
}

define i64 @function_good() local_unnamed_addr {
dec_label_pc_13a2:
  %rax.0.reg2mem = alloca i64, !insn.addr !68
  %indvars.iv.reg2mem = alloca i64, !insn.addr !68
  %stack_var_-88 = alloca i64, align 8
  %stack_var_-8 = alloca i64, align 8
  %0 = ptrtoint i64* %stack_var_-8 to i64, !insn.addr !69
  %1 = call i64 @__readfsqword(i64 40), !insn.addr !70
  %2 = call i64 @random_secure(i64* nonnull %stack_var_-88, i64 16), !insn.addr !71
  %3 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([33 x i8], [33 x i8]* @global_var_2040, i64 0, i64 0)), !insn.addr !72
  %4 = add i64 %0, -80, !insn.addr !73
  store i64 0, i64* %indvars.iv.reg2mem
  br label %dec_label_pc_13eb

dec_label_pc_13eb:                                ; preds = %dec_label_pc_13eb, %dec_label_pc_13a2
  %indvars.iv.reload = load i64, i64* %indvars.iv.reg2mem
  %5 = mul i64 %indvars.iv.reload, 4, !insn.addr !73
  %6 = add i64 %4, %5, !insn.addr !73
  %7 = inttoptr i64 %6 to i32*, !insn.addr !73
  %8 = load i32, i32* %7, align 4, !insn.addr !73
  %9 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([5 x i8], [5 x i8]* @global_var_203b, i64 0, i64 0), i32 %8), !insn.addr !74
  %indvars.iv.next = add nuw nsw i64 %indvars.iv.reload, 1
  %exitcond = icmp eq i64 %indvars.iv.next, 16
  store i64 %indvars.iv.next, i64* %indvars.iv.reg2mem, !insn.addr !75
  br i1 %exitcond, label %dec_label_pc_1414, label %dec_label_pc_13eb, !insn.addr !75

dec_label_pc_1414:                                ; preds = %dec_label_pc_13eb
  %10 = call i32 @putchar(i32 10), !insn.addr !76
  %11 = call i64 @__readfsqword(i64 40), !insn.addr !77
  %12 = icmp eq i64 %1, %11, !insn.addr !77
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !78
  br i1 %12, label %dec_label_pc_1433, label %dec_label_pc_142e, !insn.addr !78

dec_label_pc_142e:                                ; preds = %dec_label_pc_1414
  call void @__stack_chk_fail(), !insn.addr !79
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !79
  br label %dec_label_pc_1433, !insn.addr !79

dec_label_pc_1433:                                ; preds = %dec_label_pc_142e, %dec_label_pc_1414
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !80

; uselistorder directives
  uselistorder i64* %indvars.iv.reg2mem, { 1, 0, 2 }
  uselistorder void ()* @__stack_chk_fail, { 1, 0, 2 }
  uselistorder i32 (i8*, ...)* @printf, { 1, 3, 0, 2, 4 }
  uselistorder i64 16, { 0, 2, 1, 3 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_1435:
  %0 = call i64 @function_bad(), !insn.addr !81
  %1 = call i64 @function_good(), !insn.addr !82
  ret i64 0, !insn.addr !83

; uselistorder directives
  uselistorder i64 0, { 8, 0, 1, 12, 13, 2, 14, 15, 3, 16, 17, 4, 5, 10, 18, 19, 20, 21, 6, 11, 23, 9, 7, 24, 22 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_1458:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !84

; uselistorder directives
  uselistorder i32 1, { 1, 11, 10, 3, 2, 13, 12, 5, 4, 7, 6, 8, 0, 14, 9 }
}

declare i32 @putchar(i32) local_unnamed_addr

declare i32 @fread(i64*, i32, i32, %_IO_FILE*) local_unnamed_addr

declare i32 @fclose(%_IO_FILE*) local_unnamed_addr

declare void @__stack_chk_fail() local_unnamed_addr

declare i32 @printf(i8*, ...) local_unnamed_addr

declare %_IO_FILE* @fopen(i8*, i8*) local_unnamed_addr

declare i32 @rand() local_unnamed_addr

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
!6 = !{i64 4260}
!7 = !{i64 4276}
!8 = !{i64 4292}
!9 = !{i64 4308}
!10 = !{i64 4324}
!11 = !{i64 4340}
!12 = !{i64 4356}
!13 = !{i64 4372}
!14 = !{i64 4415}
!15 = !{i64 4421}
!16 = !{i64 4472}
!17 = !{i64 4536}
!18 = !{i64 4548}
!19 = !{i64 4555}
!20 = !{i64 4558}
!21 = !{i64 4569}
!22 = !{i64 4571}
!23 = !{i64 4578}
!24 = !{i64 4583}
!25 = !{i64 4588}
!26 = !{i64 4596}
!27 = !{i64 4600}
!28 = !{i64 4612}
!29 = !{i64 4617}
!30 = !{i64 4701}
!31 = !{i64 4705}
!32 = !{i64 4647}
!33 = !{i64 4658}
!34 = !{i64 4670}
!35 = !{i64 4686}
!36 = !{i64 4690}
!37 = !{i64 4692}
!38 = !{i64 4710}
!39 = !{i64 4711}
!40 = !{i64 4751}
!41 = !{i64 4760}
!42 = !{i64 4765}
!43 = !{i64 4870}
!44 = !{i64 4874}
!45 = !{i64 4787}
!46 = !{i64 4799}
!47 = !{i64 4804}
!48 = !{i64 4816}
!49 = !{i64 4827}
!50 = !{i64 4839}
!51 = !{i64 4855}
!52 = !{i64 4859}
!53 = !{i64 4861}
!54 = !{i64 4878}
!55 = !{i64 4879}
!56 = !{i64 4884}
!57 = !{i64 4891}
!58 = !{i64 4918}
!59 = !{i64 4938}
!60 = !{i64 4957}
!61 = !{i64 4978}
!62 = !{i64 4991}
!63 = !{i64 4998}
!64 = !{i64 5008}
!65 = !{i64 5017}
!66 = !{i64 5019}
!67 = !{i64 5025}
!68 = !{i64 5026}
!69 = !{i64 5031}
!70 = !{i64 5038}
!71 = !{i64 5065}
!72 = !{i64 5085}
!73 = !{i64 5104}
!74 = !{i64 5125}
!75 = !{i64 5138}
!76 = !{i64 5145}
!77 = !{i64 5155}
!78 = !{i64 5164}
!79 = !{i64 5166}
!80 = !{i64 5172}
!81 = !{i64 5186}
!82 = !{i64 5196}
!83 = !{i64 5207}
!84 = !{i64 5220}
