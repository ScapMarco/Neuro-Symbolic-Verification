source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

%_IO_FILE = type { i32 }

@global_var_4010 = global i64 0
@global_var_2004 = constant [3 x i8] c"rb\00"
@global_var_2007 = constant [3 x i8] c"wb\00"
@global_var_200a = constant [22 x i8] c"watermarked_image.jpg\00"
@0 = external global i32
@global_var_400 = global i32 0
@global_var_3ff = global i1 false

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

define void @function_10c0(i64* %d) local_unnamed_addr {
dec_label_pc_10c0:
  call void @__cxa_finalize(i64* %d), !insn.addr !6
  ret void, !insn.addr !6
}

define void @function_10d0(i64* %ptr) local_unnamed_addr {
dec_label_pc_10d0:
  call void @free(i64* %ptr), !insn.addr !7
  ret void, !insn.addr !7
}

define i32 @function_10e0(i64* %ptr, i32 %size, i32 %n, %_IO_FILE* %stream) local_unnamed_addr {
dec_label_pc_10e0:
  %0 = call i32 @fread(i64* %ptr, i32 %size, i32 %n, %_IO_FILE* %stream), !insn.addr !8
  ret i32 %0, !insn.addr !8
}

define void @function_10f0() local_unnamed_addr {
dec_label_pc_10f0:
  call void @__stack_chk_fail(), !insn.addr !9
  ret void, !insn.addr !9
}

define void @function_1100(%_IO_FILE* %stream) local_unnamed_addr {
dec_label_pc_1100:
  call void @rewind(%_IO_FILE* %stream), !insn.addr !10
  ret void, !insn.addr !10
}

define i32 @function_1110(%_IO_FILE* %stream) local_unnamed_addr {
dec_label_pc_1110:
  %0 = call i32 @ftell(%_IO_FILE* %stream), !insn.addr !11
  ret i32 %0, !insn.addr !11
}

define i64* @function_1120(i32 %size) local_unnamed_addr {
dec_label_pc_1120:
  %0 = call i64* @malloc(i32 %size), !insn.addr !12
  ret i64* %0, !insn.addr !12
}

define i32 @function_1130(%_IO_FILE* %stream, i32 %off, i32 %whence) local_unnamed_addr {
dec_label_pc_1130:
  %0 = call i32 @fseek(%_IO_FILE* %stream, i32 %off, i32 %whence), !insn.addr !13
  ret i32 %0, !insn.addr !13
}

define %_IO_FILE* @function_1140(i8* %filename, i8* %modes) local_unnamed_addr {
dec_label_pc_1140:
  %0 = call %_IO_FILE* @fopen(i8* %filename, i8* %modes), !insn.addr !14
  ret %_IO_FILE* %0, !insn.addr !14
}

define i32 @function_1150(i64* %ptr, i32 %size, i32 %n, %_IO_FILE* %s) local_unnamed_addr {
dec_label_pc_1150:
  %0 = call i32 @fwrite(i64* %ptr, i32 %size, i32 %n, %_IO_FILE* %s), !insn.addr !15
  ret i32 %0, !insn.addr !15
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_1160:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !16
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !16
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !16
  %3 = call i32 @__libc_start_main(i64 4681, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !16
  %4 = call i64 @__asm_hlt(), !insn.addr !17
  unreachable, !insn.addr !17
}

define i64 @deregister_tm_clones() local_unnamed_addr {
dec_label_pc_1190:
  ret i64 ptrtoint (i64* @global_var_4010 to i64), !insn.addr !18
}

define i64 @register_tm_clones() local_unnamed_addr {
dec_label_pc_11c0:
  ret i64 0, !insn.addr !19
}

define i64 @__do_global_dtors_aux() local_unnamed_addr {
dec_label_pc_1200:
  %0 = alloca i64
  %1 = load i64, i64* %0
  %2 = load i8, i8* bitcast (i64* @global_var_4010 to i8*), align 8, !insn.addr !20
  %3 = icmp eq i8 %2, 0, !insn.addr !20
  %4 = icmp eq i1 %3, false, !insn.addr !21
  br i1 %4, label %dec_label_pc_1238, label %dec_label_pc_120d, !insn.addr !21

dec_label_pc_120d:                                ; preds = %dec_label_pc_1200
  %5 = load i64, i64* inttoptr (i64 16376 to i64*), align 8, !insn.addr !22
  %6 = icmp eq i64 %5, 0, !insn.addr !22
  br i1 %6, label %dec_label_pc_1227, label %dec_label_pc_121b, !insn.addr !23

dec_label_pc_121b:                                ; preds = %dec_label_pc_120d
  %7 = load i64, i64* inttoptr (i64 16392 to i64*), align 8, !insn.addr !24
  %8 = inttoptr i64 %7 to i64*, !insn.addr !25
  call void @__cxa_finalize(i64* %8), !insn.addr !25
  br label %dec_label_pc_1227, !insn.addr !25

dec_label_pc_1227:                                ; preds = %dec_label_pc_121b, %dec_label_pc_120d
  %9 = call i64 @deregister_tm_clones(), !insn.addr !26
  store i8 1, i8* bitcast (i64* @global_var_4010 to i8*), align 8, !insn.addr !27
  ret i64 %9, !insn.addr !28

dec_label_pc_1238:                                ; preds = %dec_label_pc_1200
  ret i64 %1, !insn.addr !29
}

define i64 @frame_dummy() local_unnamed_addr {
dec_label_pc_1240:
  %0 = call i64 @register_tm_clones(), !insn.addr !30
  ret i64 %0, !insn.addr !30
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_1249:
  %rax.0.reg2mem = alloca i64, !insn.addr !31
  %indvars.iv.reg2mem = alloca i64, !insn.addr !31
  %.reg2mem16 = alloca i8, !insn.addr !31
  %.reg2mem14 = alloca i8, !insn.addr !31
  %.reg2mem12 = alloca i8, !insn.addr !31
  %storemerge23.reg2mem = alloca i32, !insn.addr !31
  %.reg2mem10 = alloca i8, !insn.addr !31
  %storemerge14.reg2mem = alloca i32, !insn.addr !31
  %.reg2mem8 = alloca i8, !insn.addr !31
  %.reg2mem = alloca i8, !insn.addr !31
  %stack_var_-1032 = alloca i64, align 8
  %stack_var_-1048 = alloca i64, align 8
  %stack_var_-2040 = alloca i64, align 8
  %stack_var_-8 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !32
  %1 = bitcast i64* %stack_var_-2040 to i8*, !insn.addr !33
  call void @__asm_rep_stosq_memset(i8* nonnull %1, i64 0, i64 124), !insn.addr !33
  store i64 7306916042979113325, i64* %stack_var_-1048, align 8, !insn.addr !34
  %2 = bitcast i64* %stack_var_-1032 to i8*, !insn.addr !35
  call void @__asm_rep_stosq_memset(i8* nonnull %2, i64 0, i64 126), !insn.addr !35
  %3 = bitcast i64* %stack_var_-1048 to i8*, !insn.addr !36
  %4 = call %_IO_FILE* @fopen(i8* nonnull %3, i8* getelementptr inbounds ([3 x i8], [3 x i8]* @global_var_2004, i64 0, i64 0)), !insn.addr !36
  %5 = call i32 @fseek(%_IO_FILE* %4, i32 0, i32 2), !insn.addr !37
  %6 = call i32 @ftell(%_IO_FILE* %4), !insn.addr !38
  %7 = add i32 %6, ptrtoint (i32* @global_var_400 to i32), !insn.addr !39
  %8 = call i64* @malloc(i32 %7), !insn.addr !40
  call void @rewind(%_IO_FILE* %4), !insn.addr !41
  %9 = call i32 @fread(i64* %8, i32 %6, i32 1, %_IO_FILE* %4), !insn.addr !42
  %10 = icmp sgt i32 %6, 0, !insn.addr !43
  br i1 %10, label %dec_label_pc_1462.preheader.lr.ph, label %dec_label_pc_148b, !insn.addr !43

dec_label_pc_1462.preheader.lr.ph:                ; preds = %dec_label_pc_1249
  %11 = ptrtoint i64* %8 to i64, !insn.addr !40
  %12 = ptrtoint i64* %stack_var_-8 to i64, !insn.addr !44
  %13 = add i64 %12, -2064
  %wide.trip.count = zext i32 %6 to i64
  store i64 0, i64* %indvars.iv.reg2mem
  br label %dec_label_pc_1462.preheader

dec_label_pc_13a8:                                ; preds = %dec_label_pc_13a8.lr.ph, %dec_label_pc_145b
  %storemerge14.reload = load i32, i32* %storemerge14.reg2mem
  %.reload9 = load i8, i8* %.reg2mem8, !insn.addr !45
  %.reload = load i8, i8* %.reg2mem
  %14 = sext i32 %storemerge14.reload to i64, !insn.addr !46
  %15 = add i64 %13, %14, !insn.addr !47
  %16 = inttoptr i64 %15 to i8*, !insn.addr !47
  %17 = load i8, i8* %16, align 1, !insn.addr !47
  %18 = icmp eq i8 %.reload9, %17, !insn.addr !48
  %19 = icmp eq i1 %18, false, !insn.addr !49
  %brmerge = or i1 %19, icmp slt (i32 ptrtoint (i1* @global_var_3ff to i32), i32 0)
  store i8 %.reload, i8* %.reg2mem10, !insn.addr !49
  store i32 0, i32* %storemerge23.reg2mem, !insn.addr !49
  store i8 %.reload, i8* %.reg2mem14, !insn.addr !49
  store i8 %.reload9, i8* %.reg2mem16, !insn.addr !49
  br i1 %brmerge, label %dec_label_pc_145b, label %dec_label_pc_13e2, !insn.addr !49

dec_label_pc_13e2:                                ; preds = %dec_label_pc_13a8, %dec_label_pc_1448
  %storemerge23.reload = load i32, i32* %storemerge23.reg2mem
  %.reload11 = load i8, i8* %.reg2mem10, !insn.addr !50
  %20 = sext i32 %storemerge23.reload to i64, !insn.addr !51
  %21 = add i64 %13, %20, !insn.addr !52
  %22 = inttoptr i64 %21 to i8*, !insn.addr !52
  %23 = load i8, i8* %22, align 1, !insn.addr !52
  %24 = icmp eq i8 %.reload11, %23, !insn.addr !53
  %25 = icmp eq i1 %24, false, !insn.addr !54
  %26 = icmp eq i32 %storemerge23.reload, %storemerge14.reload, !insn.addr !55
  %or.cond = or i1 %26, %25
  store i8 %.reload11, i8* %.reg2mem12, !insn.addr !54
  br i1 %or.cond, label %dec_label_pc_1448, label %dec_label_pc_141a, !insn.addr !54

dec_label_pc_141a:                                ; preds = %dec_label_pc_13e2
  %27 = xor i8 %.reload11, 27
  store i8 %27, i8* %33, align 1, !insn.addr !56
  store i8 %27, i8* %.reg2mem12, !insn.addr !56
  br label %dec_label_pc_1448, !insn.addr !56

dec_label_pc_1448:                                ; preds = %dec_label_pc_141a, %dec_label_pc_13e2
  %.reload13 = load i8, i8* %.reg2mem12
  %28 = add i32 %storemerge23.reload, 1, !insn.addr !57
  %29 = icmp sgt i32 %28, ptrtoint (i1* @global_var_3ff to i32), !insn.addr !58
  store i8 %.reload13, i8* %.reg2mem10, !insn.addr !58
  store i32 %28, i32* %storemerge23.reg2mem, !insn.addr !58
  store i8 %.reload13, i8* %.reg2mem14, !insn.addr !58
  store i8 %.reload13, i8* %.reg2mem16, !insn.addr !58
  br i1 %29, label %dec_label_pc_145b, label %dec_label_pc_13e2, !insn.addr !58

dec_label_pc_145b:                                ; preds = %dec_label_pc_1448, %dec_label_pc_13a8
  %.reload17 = load i8, i8* %.reg2mem16
  %.reload15 = load i8, i8* %.reg2mem14
  %30 = add i32 %storemerge14.reload, 1, !insn.addr !59
  %31 = icmp sgt i32 %30, ptrtoint (i1* @global_var_3ff to i32), !insn.addr !60
  store i8 %.reload15, i8* %.reg2mem, !insn.addr !60
  store i8 %.reload17, i8* %.reg2mem8, !insn.addr !60
  store i32 %30, i32* %storemerge14.reg2mem, !insn.addr !60
  br i1 %31, label %dec_label_pc_1472, label %dec_label_pc_13a8, !insn.addr !60

dec_label_pc_1472:                                ; preds = %dec_label_pc_145b, %dec_label_pc_1462.preheader
  %indvars.iv.next = add nuw nsw i64 %indvars.iv.reload, 1
  %exitcond = icmp eq i64 %indvars.iv.next, %wide.trip.count
  store i64 %indvars.iv.next, i64* %indvars.iv.reg2mem, !insn.addr !43
  br i1 %exitcond, label %dec_label_pc_148b, label %dec_label_pc_1462.preheader, !insn.addr !43

dec_label_pc_1462.preheader:                      ; preds = %dec_label_pc_1472, %dec_label_pc_1462.preheader.lr.ph
  %indvars.iv.reload = load i64, i64* %indvars.iv.reg2mem
  br i1 icmp slt (i32 ptrtoint (i1* @global_var_3ff to i32), i32 0), label %dec_label_pc_1472, label %dec_label_pc_13a8.lr.ph, !insn.addr !60

dec_label_pc_13a8.lr.ph:                          ; preds = %dec_label_pc_1462.preheader
  %32 = add i64 %indvars.iv.reload, %11, !insn.addr !61
  %33 = inttoptr i64 %32 to i8*, !insn.addr !45
  %.pre = load i8, i8* %33, align 1
  store i8 %.pre, i8* %.reg2mem
  store i8 %.pre, i8* %.reg2mem8
  store i32 0, i32* %storemerge14.reg2mem
  br label %dec_label_pc_13a8

dec_label_pc_148b:                                ; preds = %dec_label_pc_1472, %dec_label_pc_1249
  %34 = call %_IO_FILE* @fopen(i8* getelementptr inbounds ([22 x i8], [22 x i8]* @global_var_200a, i64 0, i64 0), i8* getelementptr inbounds ([3 x i8], [3 x i8]* @global_var_2007, i64 0, i64 0)), !insn.addr !62
  %35 = call i32 @fwrite(i64* %8, i32 %6, i32 1, %_IO_FILE* %34), !insn.addr !63
  call void @free(i64* %8), !insn.addr !64
  %36 = call i64 @__readfsqword(i64 40), !insn.addr !65
  %37 = icmp eq i64 %0, %36, !insn.addr !65
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !66
  br i1 %37, label %dec_label_pc_14fa, label %dec_label_pc_14f5, !insn.addr !66

dec_label_pc_14f5:                                ; preds = %dec_label_pc_148b
  call void @__stack_chk_fail(), !insn.addr !67
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !67
  br label %dec_label_pc_14fa, !insn.addr !67

dec_label_pc_14fa:                                ; preds = %dec_label_pc_14f5, %dec_label_pc_148b
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !68

; uselistorder directives
  uselistorder i64 %indvars.iv.reload, { 1, 0 }
  uselistorder i8 %.reload11, { 1, 0, 2 }
  uselistorder i32 %storemerge23.reload, { 1, 0, 2 }
  uselistorder i32 %storemerge14.reload, { 2, 0, 1 }
  uselistorder i64* %8, { 0, 1, 3, 2 }
  uselistorder i32 %6, { 2, 0, 1, 3, 4 }
  uselistorder i8* %.reg2mem, { 2, 1, 0 }
  uselistorder i8* %.reg2mem8, { 2, 1, 0 }
  uselistorder i32* %storemerge14.reg2mem, { 2, 1, 0 }
  uselistorder i8* %.reg2mem10, { 2, 0, 1 }
  uselistorder i32* %storemerge23.reg2mem, { 2, 0, 1 }
  uselistorder i8* %.reg2mem12, { 0, 2, 1 }
  uselistorder i32 ptrtoint (i1* @global_var_3ff to i32), { 2, 1, 0 }
  uselistorder i1 icmp slt (i32 ptrtoint (i1* @global_var_3ff to i32), i32 0), { 1, 0 }
  uselistorder i1 false, { 1, 2, 3, 0 }
  uselistorder i32 0, { 1, 0, 3, 2, 4, 5 }
  uselistorder i64 0, { 0, 4, 5, 6, 7, 1, 8, 9, 10, 11, 13, 3, 2, 14, 12 }
  uselistorder label %dec_label_pc_1472, { 1, 0 }
  uselistorder label %dec_label_pc_13e2, { 1, 0 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_14fc:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !69

; uselistorder directives
  uselistorder i32 1, { 1, 13, 21, 20, 14, 18, 17, 16, 15, 11, 10, 9, 8, 7, 6, 5, 4, 3, 2, 0, 19, 12 }
}

declare void @free(i64*) local_unnamed_addr

declare i32 @fread(i64*, i32, i32, %_IO_FILE*) local_unnamed_addr

declare void @__stack_chk_fail() local_unnamed_addr

declare void @rewind(%_IO_FILE*) local_unnamed_addr

declare i32 @ftell(%_IO_FILE*) local_unnamed_addr

declare i64* @malloc(i32) local_unnamed_addr

declare i32 @fseek(%_IO_FILE*, i32, i32) local_unnamed_addr

declare %_IO_FILE* @fopen(i8*, i8*) local_unnamed_addr

declare i32 @fwrite(i64*, i32, i32, %_IO_FILE*) local_unnamed_addr

declare i32 @__libc_start_main(i64, i32, i8**, void ()*, void ()*, void ()*) local_unnamed_addr

declare void @__gmon_start__() local_unnamed_addr

declare void @__cxa_finalize(i64*) local_unnamed_addr

declare i64 @__asm_hlt() local_unnamed_addr

declare void @__asm_rep_stosq_memset(i8*, i64, i64) local_unnamed_addr

declare i64 @__readfsqword(i64) local_unnamed_addr

!0 = !{i64 4096}
!1 = !{i64 4104}
!2 = !{i64 4111}
!3 = !{i64 4114}
!4 = !{i64 4116}
!5 = !{i64 4122}
!6 = !{i64 4292}
!7 = !{i64 4308}
!8 = !{i64 4324}
!9 = !{i64 4340}
!10 = !{i64 4356}
!11 = !{i64 4372}
!12 = !{i64 4388}
!13 = !{i64 4404}
!14 = !{i64 4420}
!15 = !{i64 4436}
!16 = !{i64 4479}
!17 = !{i64 4485}
!18 = !{i64 4536}
!19 = !{i64 4600}
!20 = !{i64 4612}
!21 = !{i64 4619}
!22 = !{i64 4622}
!23 = !{i64 4633}
!24 = !{i64 4635}
!25 = !{i64 4642}
!26 = !{i64 4647}
!27 = !{i64 4652}
!28 = !{i64 4660}
!29 = !{i64 4664}
!30 = !{i64 4676}
!31 = !{i64 4681}
!32 = !{i64 4696}
!33 = !{i64 4787}
!34 = !{i64 4805}
!35 = !{i64 4839}
!36 = !{i64 4862}
!37 = !{i64 4894}
!38 = !{i64 4909}
!39 = !{i64 4926}
!40 = !{i64 4936}
!41 = !{i64 4958}
!42 = !{i64 4997}
!43 = !{i64 5253}
!44 = !{i64 4686}
!45 = !{i64 5051}
!46 = !{i64 5060}
!47 = !{i64 5062}
!48 = !{i64 5070}
!49 = !{i64 5072}
!50 = !{i64 5109}
!51 = !{i64 5118}
!52 = !{i64 5120}
!53 = !{i64 5128}
!54 = !{i64 5130}
!55 = !{i64 5138}
!56 = !{i64 5190}
!57 = !{i64 5192}
!58 = !{i64 5209}
!59 = !{i64 5211}
!60 = !{i64 5228}
!61 = !{i64 5048}
!62 = !{i64 5279}
!63 = !{i64 5325}
!64 = !{i64 5340}
!65 = !{i64 5354}
!66 = !{i64 5363}
!67 = !{i64 5365}
!68 = !{i64 5371}
!69 = !{i64 5384}
