source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

@global_var_4010 = global i64 0
@global_var_2004 = constant [19 x i8] c"Weak hash result: \00"
@global_var_2017 = constant [5 x i8] c"%02x\00"
@global_var_201c = constant [21 x i8] c"Strong hash result: \00"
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

define i32 @function_1080(i32 %c) local_unnamed_addr {
dec_label_pc_1080:
  %0 = call i32 @putchar(i32 %c), !insn.addr !7
  ret i32 %0, !insn.addr !7
}

define i32 @function_1090(i8* %s) local_unnamed_addr {
dec_label_pc_1090:
  %0 = call i32 @strlen(i8* %s), !insn.addr !8
  ret i32 %0, !insn.addr !8
}

define void @function_10a0() local_unnamed_addr {
dec_label_pc_10a0:
  call void @__stack_chk_fail(), !insn.addr !9
  ret void, !insn.addr !9
}

define i32 @function_10b0(i8* %format, ...) local_unnamed_addr {
dec_label_pc_10b0:
  %0 = call i32 (i8*, ...) @printf(i8* %format), !insn.addr !10
  ret i32 %0, !insn.addr !10
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_10c0:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !11
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !11
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !11
  %3 = call i32 @__libc_start_main(i64 5171, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !11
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

define i64 @mdc2_final(i64* %arg1, i64* %arg2, i64 %arg3) local_unnamed_addr {
dec_label_pc_11a9:
  %storemerge.off07.reg2mem = alloca i8, !insn.addr !26
  %storemerge.off038.reg2mem = alloca i32, !insn.addr !26
  %indvars.iv.reg2mem = alloca i64, !insn.addr !26
  %0 = ptrtoint i64* %arg2 to i64
  %1 = ptrtoint i64* %arg1 to i64
  store i64 0, i64* %indvars.iv.reg2mem
  store i32 0, i32* %storemerge.off038.reg2mem
  store i8 0, i8* %storemerge.off07.reg2mem
  br label %dec_label_pc_11c6

dec_label_pc_11c6:                                ; preds = %dec_label_pc_11c6, %dec_label_pc_11a9
  %storemerge.off07.reload = load i8, i8* %storemerge.off07.reg2mem
  %storemerge.off038.reload = load i32, i32* %storemerge.off038.reg2mem
  %indvars.iv.reload = load i64, i64* %indvars.iv.reg2mem
  %2 = urem i64 %indvars.iv.reload, %arg3
  %3 = add i64 %2, %0, !insn.addr !27
  %4 = inttoptr i64 %3 to i8*, !insn.addr !28
  %5 = load i8, i8* %4, align 1, !insn.addr !28
  %6 = xor i8 %5, %storemerge.off07.reload, !insn.addr !29
  %7 = add i64 %indvars.iv.reload, %1, !insn.addr !30
  %8 = inttoptr i64 %7 to i8*, !insn.addr !31
  store i8 %6, i8* %8, align 1, !insn.addr !31
  %indvars.iv.next = add nuw nsw i64 %indvars.iv.reload, 1
  %9 = add nuw nsw i32 %storemerge.off038.reload, 1, !insn.addr !32
  %extract.t = trunc i32 %9 to i8
  %exitcond = icmp eq i64 %indvars.iv.next, 16
  store i64 %indvars.iv.next, i64* %indvars.iv.reg2mem, !insn.addr !33
  store i32 %9, i32* %storemerge.off038.reg2mem, !insn.addr !33
  store i8 %extract.t, i8* %storemerge.off07.reg2mem, !insn.addr !33
  br i1 %exitcond, label %dec_label_pc_1202, label %dec_label_pc_11c6, !insn.addr !33

dec_label_pc_1202:                                ; preds = %dec_label_pc_11c6
  ret i64 %7, !insn.addr !34

; uselistorder directives
  uselistorder i64 %indvars.iv.reload, { 0, 2, 1 }
  uselistorder i64* %indvars.iv.reg2mem, { 1, 0, 2 }
  uselistorder i32* %storemerge.off038.reg2mem, { 1, 0, 2 }
  uselistorder i8* %storemerge.off07.reg2mem, { 1, 0, 2 }
}

define i64 @sha256_final(i64* %arg1, i64* %arg2, i64 %arg3) local_unnamed_addr {
dec_label_pc_1206:
  %storemerge.off07.reg2mem = alloca i8, !insn.addr !35
  %storemerge.off038.reg2mem = alloca i32, !insn.addr !35
  %indvars.iv.reg2mem = alloca i64, !insn.addr !35
  %0 = ptrtoint i64* %arg2 to i64
  %1 = ptrtoint i64* %arg1 to i64
  store i64 0, i64* %indvars.iv.reg2mem
  store i32 0, i32* %storemerge.off038.reg2mem
  store i8 0, i8* %storemerge.off07.reg2mem
  br label %dec_label_pc_1223

dec_label_pc_1223:                                ; preds = %dec_label_pc_1223, %dec_label_pc_1206
  %storemerge.off07.reload = load i8, i8* %storemerge.off07.reg2mem
  %storemerge.off038.reload = load i32, i32* %storemerge.off038.reg2mem
  %indvars.iv.reload = load i64, i64* %indvars.iv.reg2mem
  %2 = urem i64 %indvars.iv.reload, %arg3
  %3 = add i64 %2, %0, !insn.addr !36
  %4 = inttoptr i64 %3 to i8*, !insn.addr !37
  %5 = load i8, i8* %4, align 1, !insn.addr !37
  %6 = add i8 %5, %storemerge.off07.reload, !insn.addr !38
  %7 = add i64 %indvars.iv.reload, %1, !insn.addr !39
  %8 = inttoptr i64 %7 to i8*, !insn.addr !40
  store i8 %6, i8* %8, align 1, !insn.addr !40
  %indvars.iv.next = add nuw nsw i64 %indvars.iv.reload, 1
  %9 = add nuw nsw i32 %storemerge.off038.reload, 1, !insn.addr !41
  %extract.t = trunc i32 %9 to i8
  %exitcond = icmp eq i64 %indvars.iv.next, 32
  store i64 %indvars.iv.next, i64* %indvars.iv.reg2mem, !insn.addr !42
  store i32 %9, i32* %storemerge.off038.reg2mem, !insn.addr !42
  store i8 %extract.t, i8* %storemerge.off07.reg2mem, !insn.addr !42
  br i1 %exitcond, label %dec_label_pc_126f, label %dec_label_pc_1223, !insn.addr !42

dec_label_pc_126f:                                ; preds = %dec_label_pc_1223
  ret i64 %7, !insn.addr !43

; uselistorder directives
  uselistorder i64 %indvars.iv.reload, { 0, 2, 1 }
  uselistorder i64* %indvars.iv.reg2mem, { 1, 0, 2 }
  uselistorder i32* %storemerge.off038.reg2mem, { 1, 0, 2 }
  uselistorder i8* %storemerge.off07.reg2mem, { 1, 0, 2 }
}

define i64 @function_bad() local_unnamed_addr {
dec_label_pc_1273:
  %rax.0.reg2mem = alloca i64, !insn.addr !44
  %indvars.iv.reg2mem = alloca i64, !insn.addr !44
  %stack_var_-72 = alloca i64, align 8
  %stack_var_-56 = alloca i64, align 8
  %stack_var_-8 = alloca i64, align 8
  %0 = ptrtoint i64* %stack_var_-8 to i64, !insn.addr !45
  %1 = call i64 @__readfsqword(i64 40), !insn.addr !46
  store i64 8532478965287118163, i64* %stack_var_-56, align 8, !insn.addr !47
  %2 = bitcast i64* %stack_var_-56 to i8*, !insn.addr !48
  %3 = call i32 @strlen(i8* nonnull %2), !insn.addr !48
  %4 = sext i32 %3 to i64, !insn.addr !48
  %5 = call i64 @mdc2_final(i64* nonnull %stack_var_-72, i64* nonnull %stack_var_-56, i64 %4), !insn.addr !49
  %6 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([19 x i8], [19 x i8]* @global_var_2004, i64 0, i64 0)), !insn.addr !50
  %7 = add i64 %0, -64, !insn.addr !51
  store i64 0, i64* %indvars.iv.reg2mem
  br label %dec_label_pc_1305

dec_label_pc_1305:                                ; preds = %dec_label_pc_1305, %dec_label_pc_1273
  %indvars.iv.reload = load i64, i64* %indvars.iv.reg2mem
  %8 = add i64 %7, %indvars.iv.reload, !insn.addr !51
  %9 = inttoptr i64 %8 to i8*, !insn.addr !51
  %10 = load i8, i8* %9, align 1, !insn.addr !51
  %11 = zext i8 %10 to i32, !insn.addr !52
  %12 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([5 x i8], [5 x i8]* @global_var_2017, i64 0, i64 0), i32 %11), !insn.addr !53
  %indvars.iv.next = add nuw nsw i64 %indvars.iv.reload, 1
  %exitcond = icmp eq i64 %indvars.iv.next, 16
  store i64 %indvars.iv.next, i64* %indvars.iv.reg2mem, !insn.addr !54
  br i1 %exitcond, label %dec_label_pc_1332, label %dec_label_pc_1305, !insn.addr !54

dec_label_pc_1332:                                ; preds = %dec_label_pc_1305
  %13 = call i32 @putchar(i32 10), !insn.addr !55
  %14 = call i64 @__readfsqword(i64 40), !insn.addr !56
  %15 = icmp eq i64 %1, %14, !insn.addr !56
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !57
  br i1 %15, label %dec_label_pc_1351, label %dec_label_pc_134c, !insn.addr !57

dec_label_pc_134c:                                ; preds = %dec_label_pc_1332
  call void @__stack_chk_fail(), !insn.addr !58
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !58
  br label %dec_label_pc_1351, !insn.addr !58

dec_label_pc_1351:                                ; preds = %dec_label_pc_134c, %dec_label_pc_1332
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !59

; uselistorder directives
  uselistorder i64* %indvars.iv.reg2mem, { 1, 0, 2 }
}

define i64 @function_good() local_unnamed_addr {
dec_label_pc_1353:
  %rax.0.reg2mem = alloca i64, !insn.addr !60
  %indvars.iv.reg2mem = alloca i64, !insn.addr !60
  %stack_var_-56 = alloca i64, align 8
  %stack_var_-88 = alloca i64, align 8
  %stack_var_-8 = alloca i64, align 8
  %0 = ptrtoint i64* %stack_var_-8 to i64, !insn.addr !61
  %1 = call i64 @__readfsqword(i64 40), !insn.addr !62
  store i64 8532478965287118163, i64* %stack_var_-88, align 8, !insn.addr !63
  %2 = bitcast i64* %stack_var_-88 to i8*, !insn.addr !64
  %3 = call i32 @strlen(i8* nonnull %2), !insn.addr !64
  %4 = sext i32 %3 to i64, !insn.addr !64
  %5 = call i64 @sha256_final(i64* nonnull %stack_var_-56, i64* nonnull %stack_var_-88, i64 %4), !insn.addr !65
  %6 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([21 x i8], [21 x i8]* @global_var_201c, i64 0, i64 0)), !insn.addr !66
  %7 = add i64 %0, -48, !insn.addr !67
  store i64 0, i64* %indvars.iv.reg2mem
  br label %dec_label_pc_13e5

dec_label_pc_13e5:                                ; preds = %dec_label_pc_13e5, %dec_label_pc_1353
  %indvars.iv.reload = load i64, i64* %indvars.iv.reg2mem
  %8 = add i64 %7, %indvars.iv.reload, !insn.addr !67
  %9 = inttoptr i64 %8 to i8*, !insn.addr !67
  %10 = load i8, i8* %9, align 1, !insn.addr !67
  %11 = zext i8 %10 to i32, !insn.addr !68
  %12 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([5 x i8], [5 x i8]* @global_var_2017, i64 0, i64 0), i32 %11), !insn.addr !69
  %indvars.iv.next = add nuw nsw i64 %indvars.iv.reload, 1
  %exitcond = icmp eq i64 %indvars.iv.next, 32
  store i64 %indvars.iv.next, i64* %indvars.iv.reg2mem, !insn.addr !70
  br i1 %exitcond, label %dec_label_pc_1412, label %dec_label_pc_13e5, !insn.addr !70

dec_label_pc_1412:                                ; preds = %dec_label_pc_13e5
  %13 = call i32 @putchar(i32 10), !insn.addr !71
  %14 = call i64 @__readfsqword(i64 40), !insn.addr !72
  %15 = icmp eq i64 %1, %14, !insn.addr !72
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !73
  br i1 %15, label %dec_label_pc_1431, label %dec_label_pc_142c, !insn.addr !73

dec_label_pc_142c:                                ; preds = %dec_label_pc_1412
  call void @__stack_chk_fail(), !insn.addr !74
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !74
  br label %dec_label_pc_1431, !insn.addr !74

dec_label_pc_1431:                                ; preds = %dec_label_pc_142c, %dec_label_pc_1412
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !75

; uselistorder directives
  uselistorder i64* %indvars.iv.reg2mem, { 1, 0, 2 }
  uselistorder i32 (i32)* @putchar, { 1, 0, 2 }
  uselistorder i32 (i8*, ...)* @printf, { 3, 1, 2, 0, 4 }
  uselistorder i32 (i8*)* @strlen, { 1, 0, 2 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_1433:
  %0 = call i64 @function_bad(), !insn.addr !76
  %1 = call i64 @function_good(), !insn.addr !77
  ret i64 0, !insn.addr !78

; uselistorder directives
  uselistorder i64 0, { 7, 0, 1, 9, 10, 2, 11, 12, 3, 13, 14, 4, 5, 16, 8, 6, 17, 15 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_1458:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !79

; uselistorder directives
  uselistorder i32 1, { 1, 15, 14, 13, 3, 2, 18, 17, 16, 5, 4, 20, 8, 7, 6, 21, 11, 10, 9, 0, 19, 12 }
}

declare i32 @putchar(i32) local_unnamed_addr

declare i32 @strlen(i8*) local_unnamed_addr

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
!27 = !{i64 4568}
!28 = !{i64 4571}
!29 = !{i64 4581}
!30 = !{i64 4593}
!31 = !{i64 4598}
!32 = !{i64 4600}
!33 = !{i64 4608}
!34 = !{i64 4613}
!35 = !{i64 4614}
!36 = !{i64 4661}
!37 = !{i64 4664}
!38 = !{i64 4673}
!39 = !{i64 4702}
!40 = !{i64 4707}
!41 = !{i64 4709}
!42 = !{i64 4717}
!43 = !{i64 4722}
!44 = !{i64 4723}
!45 = !{i64 4728}
!46 = !{i64 4735}
!47 = !{i64 4770}
!48 = !{i64 4813}
!49 = !{i64 4835}
!50 = !{i64 4855}
!51 = !{i64 4874}
!52 = !{i64 4882}
!53 = !{i64 4899}
!54 = !{i64 4912}
!55 = !{i64 4919}
!56 = !{i64 4929}
!57 = !{i64 4938}
!58 = !{i64 4940}
!59 = !{i64 4946}
!60 = !{i64 4947}
!61 = !{i64 4952}
!62 = !{i64 4959}
!63 = !{i64 4994}
!64 = !{i64 5037}
!65 = !{i64 5059}
!66 = !{i64 5079}
!67 = !{i64 5098}
!68 = !{i64 5106}
!69 = !{i64 5123}
!70 = !{i64 5136}
!71 = !{i64 5143}
!72 = !{i64 5153}
!73 = !{i64 5162}
!74 = !{i64 5164}
!75 = !{i64 5170}
!76 = !{i64 5184}
!77 = !{i64 5194}
!78 = !{i64 5205}
!79 = !{i64 5220}
