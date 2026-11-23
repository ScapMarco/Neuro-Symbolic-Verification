source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

%_IO_FILE = type { i32 }

@global_var_4010 = global i64 0
@global_var_2004 = constant [18 x i8] c"Enter file name: \00"
@global_var_2016 = constant [3 x i8] c"%s\00"
@global_var_2019 = constant [20 x i8] c"Recovered data: %s\0A\00"
@global_var_202f = constant [23 x i8] c"Error opening file %s\0A\00"
@global_var_2046 = constant [24 x i8] c"Error allocating memory\00"
@0 = external global i32
@1 = internal constant [2 x i8] c"r\00"
@2 = constant i8* getelementptr inbounds ([2 x i8], [2 x i8]* @1, i64 0, i64 0)
@global_var_202d = constant [2 x i8] c"r\00"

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

define void @function_1100(i64* %d) local_unnamed_addr {
dec_label_pc_1100:
  call void @__cxa_finalize(i64* %d), !insn.addr !6
  ret void, !insn.addr !6
}

define void @function_1110(i64* %ptr) local_unnamed_addr {
dec_label_pc_1110:
  call void @free(i64* %ptr), !insn.addr !7
  ret void, !insn.addr !7
}

define i32 @function_1120(i8* %s) local_unnamed_addr {
dec_label_pc_1120:
  %0 = call i32 @puts(i8* %s), !insn.addr !8
  ret i32 %0, !insn.addr !8
}

define i32 @function_1130(i64* %ptr, i32 %size, i32 %n, %_IO_FILE* %stream) local_unnamed_addr {
dec_label_pc_1130:
  %0 = call i32 @fread(i64* %ptr, i32 %size, i32 %n, %_IO_FILE* %stream), !insn.addr !9
  ret i32 %0, !insn.addr !9
}

define i32 @function_1140(%_IO_FILE* %stream) local_unnamed_addr {
dec_label_pc_1140:
  %0 = call i32 @fclose(%_IO_FILE* %stream), !insn.addr !10
  ret i32 %0, !insn.addr !10
}

define void @function_1150() local_unnamed_addr {
dec_label_pc_1150:
  call void @__stack_chk_fail(), !insn.addr !11
  ret void, !insn.addr !11
}

define i32 @function_1160(i8* %format, ...) local_unnamed_addr {
dec_label_pc_1160:
  %0 = call i32 (i8*, ...) @printf(i8* %format), !insn.addr !12
  ret i32 %0, !insn.addr !12
}

define void @function_1170(%_IO_FILE* %stream) local_unnamed_addr {
dec_label_pc_1170:
  call void @rewind(%_IO_FILE* %stream), !insn.addr !13
  ret void, !insn.addr !13
}

define i32 @function_1180(%_IO_FILE* %stream) local_unnamed_addr {
dec_label_pc_1180:
  %0 = call i32 @ftell(%_IO_FILE* %stream), !insn.addr !14
  ret i32 %0, !insn.addr !14
}

define i64* @function_1190(i32 %size) local_unnamed_addr {
dec_label_pc_1190:
  %0 = call i64* @malloc(i32 %size), !insn.addr !15
  ret i64* %0, !insn.addr !15
}

define i32 @function_11a0(%_IO_FILE* %stream, i32 %off, i32 %whence) local_unnamed_addr {
dec_label_pc_11a0:
  %0 = call i32 @fseek(%_IO_FILE* %stream, i32 %off, i32 %whence), !insn.addr !16
  ret i32 %0, !insn.addr !16
}

define %_IO_FILE* @function_11b0(i8* %filename, i8* %modes) local_unnamed_addr {
dec_label_pc_11b0:
  %0 = call %_IO_FILE* @fopen(i8* %filename, i8* %modes), !insn.addr !17
  ret %_IO_FILE* %0, !insn.addr !17
}

define i32 @function_11c0(i8* %format, ...) local_unnamed_addr {
dec_label_pc_11c0:
  %0 = call i32 (i8*, ...) @scanf(i8* %format), !insn.addr !18
  ret i32 %0, !insn.addr !18
}

define void @function_11d0(i32 %status) local_unnamed_addr {
dec_label_pc_11d0:
  call void @exit(i32 %status), !insn.addr !19
  ret void, !insn.addr !19
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_11e0:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !20
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !20
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !20
  %3 = call i32 @__libc_start_main(i64 4809, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !20
  %4 = call i64 @__asm_hlt(), !insn.addr !21
  unreachable, !insn.addr !21
}

define i64 @deregister_tm_clones() local_unnamed_addr {
dec_label_pc_1210:
  ret i64 ptrtoint (i64* @global_var_4010 to i64), !insn.addr !22
}

define i64 @register_tm_clones() local_unnamed_addr {
dec_label_pc_1240:
  ret i64 0, !insn.addr !23
}

define i64 @__do_global_dtors_aux() local_unnamed_addr {
dec_label_pc_1280:
  %0 = alloca i64
  %1 = load i64, i64* %0
  %2 = load i8, i8* bitcast (i64* @global_var_4010 to i8*), align 8, !insn.addr !24
  %3 = icmp eq i8 %2, 0, !insn.addr !24
  %4 = icmp eq i1 %3, false, !insn.addr !25
  br i1 %4, label %dec_label_pc_12b8, label %dec_label_pc_128d, !insn.addr !25

dec_label_pc_128d:                                ; preds = %dec_label_pc_1280
  %5 = load i64, i64* inttoptr (i64 16376 to i64*), align 8, !insn.addr !26
  %6 = icmp eq i64 %5, 0, !insn.addr !26
  br i1 %6, label %dec_label_pc_12a7, label %dec_label_pc_129b, !insn.addr !27

dec_label_pc_129b:                                ; preds = %dec_label_pc_128d
  %7 = load i64, i64* inttoptr (i64 16392 to i64*), align 8, !insn.addr !28
  %8 = inttoptr i64 %7 to i64*, !insn.addr !29
  call void @__cxa_finalize(i64* %8), !insn.addr !29
  br label %dec_label_pc_12a7, !insn.addr !29

dec_label_pc_12a7:                                ; preds = %dec_label_pc_129b, %dec_label_pc_128d
  %9 = call i64 @deregister_tm_clones(), !insn.addr !30
  store i8 1, i8* bitcast (i64* @global_var_4010 to i8*), align 8, !insn.addr !31
  ret i64 %9, !insn.addr !32

dec_label_pc_12b8:                                ; preds = %dec_label_pc_1280
  ret i64 %1, !insn.addr !33
}

define i64 @frame_dummy() local_unnamed_addr {
dec_label_pc_12c0:
  %0 = call i64 @register_tm_clones(), !insn.addr !34
  ret i64 %0, !insn.addr !34
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_12c9:
  %rax.0.reg2mem = alloca i64, !insn.addr !35
  %stack_var_-280 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !36
  %1 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([18 x i8], [18 x i8]* @global_var_2004, i64 0, i64 0)), !insn.addr !37
  %2 = call i32 (i8*, ...) @scanf(i8* getelementptr inbounds ([3 x i8], [3 x i8]* @global_var_2016, i64 0, i64 0), i64* nonnull %stack_var_-280), !insn.addr !38
  %3 = call i64 @recover_data(i64* nonnull %stack_var_-280), !insn.addr !39
  %4 = inttoptr i64 %3 to i8*, !insn.addr !40
  %5 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([20 x i8], [20 x i8]* @global_var_2019, i64 0, i64 0), i8* %4), !insn.addr !40
  %6 = inttoptr i64 %3 to i64*, !insn.addr !41
  call void @free(i64* %6), !insn.addr !41
  %7 = call i64 @__readfsqword(i64 40), !insn.addr !42
  %8 = icmp eq i64 %0, %7, !insn.addr !42
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !43
  br i1 %8, label %dec_label_pc_1375, label %dec_label_pc_1370, !insn.addr !43

dec_label_pc_1370:                                ; preds = %dec_label_pc_12c9
  call void @__stack_chk_fail(), !insn.addr !44
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !44
  br label %dec_label_pc_1375, !insn.addr !44

dec_label_pc_1375:                                ; preds = %dec_label_pc_1370, %dec_label_pc_12c9
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !45

; uselistorder directives
  uselistorder i64* %stack_var_-280, { 1, 0 }
}

define i64 @recover_data(i64* %arg1) local_unnamed_addr {
dec_label_pc_1377:
  %indvars.iv.reg2mem = alloca i64, !insn.addr !46
  %0 = bitcast i64* %arg1 to i8*, !insn.addr !47
  %1 = call %_IO_FILE* @fopen(i8* %0, i8* getelementptr inbounds ([2 x i8], [2 x i8]* @global_var_202d, i64 0, i64 0)), !insn.addr !47
  %2 = icmp eq %_IO_FILE* %1, null, !insn.addr !48
  %3 = icmp eq i1 %2, false, !insn.addr !49
  br i1 %3, label %dec_label_pc_13cd, label %dec_label_pc_13a8, !insn.addr !49

dec_label_pc_13a8:                                ; preds = %dec_label_pc_1377
  %4 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([23 x i8], [23 x i8]* @global_var_202f, i64 0, i64 0), i64* %arg1), !insn.addr !50
  call void @exit(i32 1), !insn.addr !51
  unreachable, !insn.addr !51

dec_label_pc_13cd:                                ; preds = %dec_label_pc_1377
  %5 = call i32 @fseek(%_IO_FILE* %1, i32 0, i32 2), !insn.addr !52
  %6 = call i32 @ftell(%_IO_FILE* %1), !insn.addr !53
  call void @rewind(%_IO_FILE* %1), !insn.addr !54
  %7 = add i32 %6, 1, !insn.addr !55
  %8 = call i64* @malloc(i32 %7), !insn.addr !56
  %9 = icmp eq i64* %8, null, !insn.addr !57
  %10 = icmp eq i1 %9, false, !insn.addr !58
  br i1 %10, label %dec_label_pc_1432, label %dec_label_pc_1419, !insn.addr !58

dec_label_pc_1419:                                ; preds = %dec_label_pc_13cd
  %11 = call i32 @puts(i8* getelementptr inbounds ([24 x i8], [24 x i8]* @global_var_2046, i64 0, i64 0)), !insn.addr !59
  call void @exit(i32 1), !insn.addr !60
  unreachable, !insn.addr !60

dec_label_pc_1432:                                ; preds = %dec_label_pc_13cd
  %12 = ptrtoint i64* %8 to i64, !insn.addr !56
  %13 = call i32 @fread(i64* %8, i32 1, i32 100000, %_IO_FILE* %1), !insn.addr !61
  %14 = sext i32 %13 to i64, !insn.addr !62
  %15 = add i64 %14, %12, !insn.addr !63
  %16 = inttoptr i64 %15 to i8*, !insn.addr !64
  store i8 0, i8* %16, align 1, !insn.addr !64
  %17 = call i32 @fclose(%_IO_FILE* %1), !insn.addr !65
  %18 = icmp sgt i32 %13, 0, !insn.addr !66
  br i1 %18, label %dec_label_pc_1477.preheader, label %dec_label_pc_14a7, !insn.addr !66

dec_label_pc_1477.preheader:                      ; preds = %dec_label_pc_1432
  %wide.trip.count = zext i32 %13 to i64
  store i64 0, i64* %indvars.iv.reg2mem
  br label %dec_label_pc_1477

dec_label_pc_1477:                                ; preds = %dec_label_pc_1477.preheader, %dec_label_pc_149b
  %indvars.iv.reload = load i64, i64* %indvars.iv.reg2mem
  %19 = add i64 %indvars.iv.reload, %12, !insn.addr !67
  %20 = inttoptr i64 %19 to i8*, !insn.addr !68
  %21 = load i8, i8* %20, align 1, !insn.addr !68
  %22 = icmp eq i8 %21, 0, !insn.addr !69
  %23 = icmp eq i1 %22, false, !insn.addr !70
  br i1 %23, label %dec_label_pc_149b, label %dec_label_pc_148b, !insn.addr !70

dec_label_pc_148b:                                ; preds = %dec_label_pc_1477
  store i8 120, i8* %20, align 1, !insn.addr !71
  br label %dec_label_pc_149b, !insn.addr !71

dec_label_pc_149b:                                ; preds = %dec_label_pc_148b, %dec_label_pc_1477
  %indvars.iv.next = add nuw nsw i64 %indvars.iv.reload, 1
  %exitcond = icmp eq i64 %indvars.iv.next, %wide.trip.count
  store i64 %indvars.iv.next, i64* %indvars.iv.reg2mem, !insn.addr !66
  br i1 %exitcond, label %dec_label_pc_14a7, label %dec_label_pc_1477, !insn.addr !66

dec_label_pc_14a7:                                ; preds = %dec_label_pc_149b, %dec_label_pc_1432
  ret i64 %12, !insn.addr !72

; uselistorder directives
  uselistorder i64 %12, { 2, 0, 1 }
  uselistorder i64* %8, { 0, 2, 1 }
  uselistorder %_IO_FILE* %1, { 0, 1, 4, 3, 2, 5 }
  uselistorder i64* %indvars.iv.reg2mem, { 2, 0, 1 }
  uselistorder void (i32)* @exit, { 1, 0, 2 }
  uselistorder i32 (i8*, ...)* @printf, { 2, 1, 0, 3 }
  uselistorder i64 0, { 0, 8, 9, 10, 11, 3, 4, 1, 12, 13, 14, 15, 16, 17, 19, 5, 2, 20, 6, 7, 18 }
  uselistorder label %dec_label_pc_1477, { 1, 0 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_14b0:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !73

; uselistorder directives
  uselistorder i32 1, { 1, 5, 6, 10, 7, 2, 8, 3, 0, 9, 4 }
}

declare void @free(i64*) local_unnamed_addr

declare i32 @puts(i8*) local_unnamed_addr

declare i32 @fread(i64*, i32, i32, %_IO_FILE*) local_unnamed_addr

declare i32 @fclose(%_IO_FILE*) local_unnamed_addr

declare void @__stack_chk_fail() local_unnamed_addr

declare i32 @printf(i8*, ...) local_unnamed_addr

declare void @rewind(%_IO_FILE*) local_unnamed_addr

declare i32 @ftell(%_IO_FILE*) local_unnamed_addr

declare i64* @malloc(i32) local_unnamed_addr

declare i32 @fseek(%_IO_FILE*, i32, i32) local_unnamed_addr

declare %_IO_FILE* @fopen(i8*, i8*) local_unnamed_addr

declare i32 @scanf(i8*, ...) local_unnamed_addr

declare void @exit(i32) local_unnamed_addr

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
!6 = !{i64 4356}
!7 = !{i64 4372}
!8 = !{i64 4388}
!9 = !{i64 4404}
!10 = !{i64 4420}
!11 = !{i64 4436}
!12 = !{i64 4452}
!13 = !{i64 4468}
!14 = !{i64 4484}
!15 = !{i64 4500}
!16 = !{i64 4516}
!17 = !{i64 4532}
!18 = !{i64 4548}
!19 = !{i64 4564}
!20 = !{i64 4607}
!21 = !{i64 4613}
!22 = !{i64 4664}
!23 = !{i64 4728}
!24 = !{i64 4740}
!25 = !{i64 4747}
!26 = !{i64 4750}
!27 = !{i64 4761}
!28 = !{i64 4763}
!29 = !{i64 4770}
!30 = !{i64 4775}
!31 = !{i64 4780}
!32 = !{i64 4788}
!33 = !{i64 4792}
!34 = !{i64 4804}
!35 = !{i64 4809}
!36 = !{i64 4824}
!37 = !{i64 4854}
!38 = !{i64 4884}
!39 = !{i64 4899}
!40 = !{i64 4936}
!41 = !{i64 4951}
!42 = !{i64 4965}
!43 = !{i64 4974}
!44 = !{i64 4976}
!45 = !{i64 4982}
!46 = !{i64 4983}
!47 = !{i64 5016}
!48 = !{i64 5025}
!49 = !{i64 5030}
!50 = !{i64 5054}
!51 = !{i64 5064}
!52 = !{i64 5086}
!53 = !{i64 5098}
!54 = !{i64 5113}
!55 = !{i64 5121}
!56 = !{i64 5129}
!57 = !{i64 5138}
!58 = !{i64 5143}
!59 = !{i64 5155}
!60 = !{i64 5165}
!61 = !{i64 5194}
!62 = !{i64 5205}
!63 = !{i64 5212}
!64 = !{i64 5215}
!65 = !{i64 5225}
!66 = !{i64 5285}
!67 = !{i64 5249}
!68 = !{i64 5252}
!69 = !{i64 5255}
!70 = !{i64 5257}
!71 = !{i64 5272}
!72 = !{i64 5292}
!73 = !{i64 5308}
