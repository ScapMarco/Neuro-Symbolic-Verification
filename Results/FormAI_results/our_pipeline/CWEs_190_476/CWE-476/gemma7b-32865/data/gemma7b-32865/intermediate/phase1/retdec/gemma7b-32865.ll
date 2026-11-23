source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

@global_var_4010 = global i64 0
@global_var_2004 = constant [4 x i8] c"%c \00"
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

define void @function_1080(i64* %ptr) local_unnamed_addr {
dec_label_pc_1080:
  call void @free(i64* %ptr), !insn.addr !7
  ret void, !insn.addr !7
}

define i32 @function_1090(i32 %c) local_unnamed_addr {
dec_label_pc_1090:
  %0 = call i32 @putchar(i32 %c), !insn.addr !8
  ret i32 %0, !insn.addr !8
}

define i32 @function_10a0(i8* %format, ...) local_unnamed_addr {
dec_label_pc_10a0:
  %0 = call i32 (i8*, ...) @printf(i8* %format), !insn.addr !9
  ret i32 %0, !insn.addr !9
}

define i64* @function_10b0(i32 %size) local_unnamed_addr {
dec_label_pc_10b0:
  %0 = call i64* @malloc(i32 %size), !insn.addr !10
  ret i64* %0, !insn.addr !10
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_10c0:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !11
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !11
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !11
  %3 = call i32 @__libc_start_main(i64 4702, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !11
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

define i64 @draw_ascii_art(i64 %arg1, i64 %arg2) local_unnamed_addr {
dec_label_pc_11a9:
  %storemerge.lcssa.reg2mem = alloca i64, !insn.addr !26
  %indvars.iv7.reg2mem = alloca i64, !insn.addr !26
  %.reg2mem = alloca i8, !insn.addr !26
  %indvars.iv.reg2mem = alloca i64, !insn.addr !26
  %0 = trunc i64 %arg2 to i32, !insn.addr !27
  %1 = icmp sgt i32 %0, 0, !insn.addr !28
  store i64 0, i64* %storemerge.lcssa.reg2mem, !insn.addr !28
  br i1 %1, label %dec_label_pc_1210.preheader.preheader, label %dec_label_pc_125a, !insn.addr !28

dec_label_pc_1210.preheader.preheader:            ; preds = %dec_label_pc_11a9
  %wide.trip.count = and i64 %arg2, 4294967295
  store i64 0, i64* %indvars.iv7.reg2mem
  br label %dec_label_pc_1210.preheader

dec_label_pc_11d1:                                ; preds = %dec_label_pc_1210.preheader, %dec_label_pc_11d1
  %.reload = load i8, i8* %.reg2mem
  %indvars.iv.reload = load i64, i64* %indvars.iv.reg2mem
  %2 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([4 x i8], [4 x i8]* @global_var_2004, i64 0, i64 0), i8 %.reload), !insn.addr !29
  %indvars.iv.next = add nuw nsw i64 %indvars.iv.reload, 1
  %3 = load i64, i64* %13, align 8, !insn.addr !30
  %4 = add i64 %3, %indvars.iv.next, !insn.addr !31
  %5 = inttoptr i64 %4 to i8*, !insn.addr !32
  %6 = load i8, i8* %5, align 1, !insn.addr !32
  %7 = sext i8 %6 to i64, !insn.addr !33
  %8 = icmp slt i64 %indvars.iv.next, %7, !insn.addr !34
  %9 = icmp ult i64 %indvars.iv.next, 80, !insn.addr !35
  %or.cond = icmp eq i1 %9, %8
  store i64 %indvars.iv.next, i64* %indvars.iv.reg2mem, !insn.addr !34
  store i8 %6, i8* %.reg2mem, !insn.addr !34
  br i1 %or.cond, label %dec_label_pc_11d1, label %dec_label_pc_1240, !insn.addr !34

dec_label_pc_1240:                                ; preds = %dec_label_pc_11d1, %dec_label_pc_1210.preheader
  %10 = call i32 @putchar(i32 10), !insn.addr !36
  %indvars.iv.next8 = add nuw nsw i64 %indvars.iv7.reload, 1
  %exitcond = icmp eq i64 %indvars.iv.next8, %wide.trip.count
  store i64 %indvars.iv.next8, i64* %indvars.iv7.reg2mem, !insn.addr !28
  store i64 %wide.trip.count, i64* %storemerge.lcssa.reg2mem, !insn.addr !28
  br i1 %exitcond, label %dec_label_pc_125a, label %dec_label_pc_1210.preheader, !insn.addr !28

dec_label_pc_1210.preheader:                      ; preds = %dec_label_pc_1210.preheader.preheader, %dec_label_pc_1240
  %indvars.iv7.reload = load i64, i64* %indvars.iv7.reg2mem
  %11 = mul i64 %indvars.iv7.reload, 8, !insn.addr !37
  %12 = add i64 %11, %arg1, !insn.addr !38
  %13 = inttoptr i64 %12 to i64*, !insn.addr !30
  %14 = load i64, i64* %13, align 8, !insn.addr !30
  %15 = inttoptr i64 %14 to i8*, !insn.addr !32
  %16 = load i8, i8* %15, align 1, !insn.addr !32
  %17 = icmp sgt i8 %16, 0, !insn.addr !34
  store i64 0, i64* %indvars.iv.reg2mem, !insn.addr !34
  store i8 %16, i8* %.reg2mem, !insn.addr !34
  br i1 %17, label %dec_label_pc_11d1, label %dec_label_pc_1240, !insn.addr !34

dec_label_pc_125a:                                ; preds = %dec_label_pc_1240, %dec_label_pc_11a9
  %storemerge.lcssa.reload = load i64, i64* %storemerge.lcssa.reg2mem
  ret i64 %storemerge.lcssa.reload, !insn.addr !39

; uselistorder directives
  uselistorder i64 %indvars.iv7.reload, { 1, 0 }
  uselistorder i64 %indvars.iv.next, { 0, 3, 2, 1 }
  uselistorder i64* %indvars.iv.reg2mem, { 1, 2, 0 }
  uselistorder i8* %.reg2mem, { 1, 2, 0 }
  uselistorder i64* %indvars.iv7.reg2mem, { 0, 2, 1 }
  uselistorder label %dec_label_pc_1210.preheader, { 1, 0 }
  uselistorder label %dec_label_pc_1240, { 1, 0 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_125e:
  %indvars.iv.reg2mem = alloca i64, !insn.addr !40
  %indvars.iv4.reg2mem = alloca i64, !insn.addr !40
  %0 = call i64* @malloc(i32 640), !insn.addr !41
  %1 = ptrtoint i64* %0 to i64, !insn.addr !41
  store i64 0, i64* %indvars.iv4.reg2mem
  br label %dec_label_pc_1291

dec_label_pc_1291:                                ; preds = %dec_label_pc_1291, %dec_label_pc_125e
  %indvars.iv4.reload = load i64, i64* %indvars.iv4.reg2mem
  %2 = mul i64 %indvars.iv4.reload, 8, !insn.addr !42
  %3 = add i64 %2, %1, !insn.addr !43
  %4 = call i64* @malloc(i32 80), !insn.addr !44
  %5 = ptrtoint i64* %4 to i64, !insn.addr !44
  %6 = inttoptr i64 %3 to i64*, !insn.addr !45
  store i64 %5, i64* %6, align 8, !insn.addr !45
  %indvars.iv.next5 = add nuw nsw i64 %indvars.iv4.reload, 1
  %exitcond6 = icmp eq i64 %indvars.iv.next5, 80
  store i64 %indvars.iv.next5, i64* %indvars.iv4.reg2mem, !insn.addr !46
  br i1 %exitcond6, label %dec_label_pc_12bd, label %dec_label_pc_1291, !insn.addr !46

dec_label_pc_12bd:                                ; preds = %dec_label_pc_1291
  %7 = load i64, i64* %0, align 8, !insn.addr !47
  %8 = inttoptr i64 %7 to i8*, !insn.addr !48
  store i8 -8, i8* %8, align 1, !insn.addr !48
  %9 = load i64, i64* %0, align 8, !insn.addr !49
  %10 = add i64 %9, 1, !insn.addr !50
  %11 = inttoptr i64 %10 to i8*, !insn.addr !51
  store i8 -4, i8* %11, align 1, !insn.addr !51
  %12 = load i64, i64* %0, align 8, !insn.addr !52
  %13 = add i64 %12, 2, !insn.addr !53
  %14 = inttoptr i64 %13 to i8*, !insn.addr !54
  store i8 -4, i8* %14, align 1, !insn.addr !54
  %15 = load i64, i64* %0, align 8, !insn.addr !55
  %16 = add i64 %15, 3, !insn.addr !56
  %17 = inttoptr i64 %16 to i8*, !insn.addr !57
  store i8 -8, i8* %17, align 1, !insn.addr !57
  %18 = load i64, i64* %0, align 8, !insn.addr !58
  %19 = add i64 %18, 4, !insn.addr !59
  %20 = inttoptr i64 %19 to i8*, !insn.addr !60
  store i8 -8, i8* %20, align 1, !insn.addr !60
  %21 = load i64, i64* %0, align 8, !insn.addr !61
  %22 = add i64 %21, 5, !insn.addr !62
  %23 = inttoptr i64 %22 to i8*, !insn.addr !63
  store i8 -8, i8* %23, align 1, !insn.addr !63
  %24 = load i64, i64* %0, align 8, !insn.addr !64
  %25 = add i64 %24, 6, !insn.addr !65
  %26 = inttoptr i64 %25 to i8*, !insn.addr !66
  store i8 -4, i8* %26, align 1, !insn.addr !66
  %27 = load i64, i64* %0, align 8, !insn.addr !67
  %28 = add i64 %27, 7, !insn.addr !68
  %29 = inttoptr i64 %28 to i8*, !insn.addr !69
  store i8 -4, i8* %29, align 1, !insn.addr !69
  %30 = load i64, i64* %0, align 8, !insn.addr !70
  %31 = add i64 %30, 8, !insn.addr !71
  %32 = inttoptr i64 %31 to i8*, !insn.addr !72
  store i8 -8, i8* %32, align 1, !insn.addr !72
  %33 = load i64, i64* %0, align 8, !insn.addr !73
  %34 = add i64 %33, 9, !insn.addr !74
  %35 = inttoptr i64 %34 to i8*, !insn.addr !75
  store i8 -8, i8* %35, align 1, !insn.addr !75
  %36 = load i64, i64* %0, align 8, !insn.addr !76
  %37 = add i64 %36, 10, !insn.addr !77
  %38 = inttoptr i64 %37 to i8*, !insn.addr !78
  store i8 -4, i8* %38, align 1, !insn.addr !78
  %39 = call i64 @draw_ascii_art(i64 %1, i64 0), !insn.addr !79
  store i64 0, i64* %indvars.iv.reg2mem
  br label %dec_label_pc_136d

dec_label_pc_136d:                                ; preds = %dec_label_pc_136d, %dec_label_pc_12bd
  %indvars.iv.reload = load i64, i64* %indvars.iv.reg2mem
  %40 = mul i64 %indvars.iv.reload, 8, !insn.addr !80
  %41 = add i64 %40, %1, !insn.addr !81
  %42 = inttoptr i64 %41 to i64*, !insn.addr !82
  %43 = load i64, i64* %42, align 8, !insn.addr !82
  %44 = inttoptr i64 %43 to i64*, !insn.addr !83
  call void @free(i64* %44), !insn.addr !83
  %indvars.iv.next = add nuw nsw i64 %indvars.iv.reload, 1
  %exitcond = icmp eq i64 %indvars.iv.next, 80
  store i64 %indvars.iv.next, i64* %indvars.iv.reg2mem, !insn.addr !84
  br i1 %exitcond, label %dec_label_pc_1396, label %dec_label_pc_136d, !insn.addr !84

dec_label_pc_1396:                                ; preds = %dec_label_pc_136d
  call void @free(i64* %0), !insn.addr !85
  ret i64 0, !insn.addr !86

; uselistorder directives
  uselistorder i64 %1, { 0, 2, 1 }
  uselistorder i64* %indvars.iv4.reg2mem, { 1, 0, 2 }
  uselistorder i64* %indvars.iv.reg2mem, { 1, 0, 2 }
  uselistorder void (i64*)* @free, { 1, 0, 2 }
  uselistorder i64 80, { 1, 0, 2 }
  uselistorder i64 1, { 1, 4, 0, 2, 3 }
  uselistorder i64 8, { 0, 3, 1, 2 }
  uselistorder i64 0, { 6, 0, 8, 1, 4, 9, 10, 3, 2, 12, 7, 5, 13, 11 }
  uselistorder i64* (i32)* @malloc, { 1, 0, 2 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_13b0:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !87

; uselistorder directives
  uselistorder i32 1, { 1, 3, 2, 7, 6, 5, 4, 0, 9, 8 }
}

declare void @free(i64*) local_unnamed_addr

declare i32 @putchar(i32) local_unnamed_addr

declare i32 @printf(i8*, ...) local_unnamed_addr

declare i64* @malloc(i32) local_unnamed_addr

declare i32 @__libc_start_main(i64, i32, i8**, void ()*, void ()*, void ()*) local_unnamed_addr

declare void @__gmon_start__() local_unnamed_addr

declare void @__cxa_finalize(i64*) local_unnamed_addr

declare i64 @__asm_hlt() local_unnamed_addr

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
!27 = !{i64 4689}
!28 = !{i64 4692}
!29 = !{i64 4615}
!30 = !{i64 4644}
!31 = !{i64 4652}
!32 = !{i64 4655}
!33 = !{i64 4658}
!34 = !{i64 4664}
!35 = !{i64 4670}
!36 = !{i64 4677}
!37 = !{i64 4629}
!38 = !{i64 4641}
!39 = !{i64 4701}
!40 = !{i64 4702}
!41 = !{i64 4735}
!42 = !{i64 4758}
!43 = !{i64 4770}
!44 = !{i64 4779}
!45 = !{i64 4784}
!46 = !{i64 4795}
!47 = !{i64 4801}
!48 = !{i64 4804}
!49 = !{i64 4811}
!50 = !{i64 4814}
!51 = !{i64 4818}
!52 = !{i64 4825}
!53 = !{i64 4828}
!54 = !{i64 4832}
!55 = !{i64 4839}
!56 = !{i64 4842}
!57 = !{i64 4846}
!58 = !{i64 4853}
!59 = !{i64 4856}
!60 = !{i64 4860}
!61 = !{i64 4867}
!62 = !{i64 4870}
!63 = !{i64 4874}
!64 = !{i64 4881}
!65 = !{i64 4884}
!66 = !{i64 4888}
!67 = !{i64 4895}
!68 = !{i64 4898}
!69 = !{i64 4902}
!70 = !{i64 4909}
!71 = !{i64 4912}
!72 = !{i64 4916}
!73 = !{i64 4923}
!74 = !{i64 4926}
!75 = !{i64 4930}
!76 = !{i64 4937}
!77 = !{i64 4940}
!78 = !{i64 4944}
!79 = !{i64 4959}
!80 = !{i64 4978}
!81 = !{i64 4990}
!82 = !{i64 4993}
!83 = !{i64 4999}
!84 = !{i64 5012}
!85 = !{i64 5021}
!86 = !{i64 5036}
!87 = !{i64 5052}
