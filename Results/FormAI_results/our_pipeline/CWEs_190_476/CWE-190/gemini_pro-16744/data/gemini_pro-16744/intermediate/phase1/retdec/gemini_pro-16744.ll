source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

%_IO_FILE = type { i32 }

@global_var_2008 = constant [50 x i8] c"Usage: %s <input image> <output image> <message>\0A\00"
@global_var_203a = constant [3 x i8] c"rb\00"
@global_var_203d = constant [27 x i8] c"Error opening input image\0A\00"
@global_var_2058 = constant [3 x i8] c"wb\00"
@global_var_205b = constant [28 x i8] c"Error opening output image\0A\00"
@0 = external global i32
@global_var_4028 = local_unnamed_addr global i8 0
@global_var_4020 = local_unnamed_addr global %_IO_FILE* null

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

define i32 @function_10f0(%_IO_FILE* %stream) local_unnamed_addr {
dec_label_pc_10f0:
  %0 = call i32 @fclose(%_IO_FILE* %stream), !insn.addr !9
  ret i32 %0, !insn.addr !9
}

define i32 @function_1100(i8* %s) local_unnamed_addr {
dec_label_pc_1100:
  %0 = call i32 @strlen(i8* %s), !insn.addr !10
  ret i32 %0, !insn.addr !10
}

define void @function_1110() local_unnamed_addr {
dec_label_pc_1110:
  call void @__stack_chk_fail(), !insn.addr !11
  ret void, !insn.addr !11
}

define i32 @function_1120(%_IO_FILE* %stream, i8* %format, ...) local_unnamed_addr {
dec_label_pc_1120:
  %0 = call i32 (%_IO_FILE*, i8*, ...) @fprintf(%_IO_FILE* %stream, i8* %format), !insn.addr !12
  ret i32 %0, !insn.addr !12
}

define i64* @function_1130(i32 %size) local_unnamed_addr {
dec_label_pc_1130:
  %0 = call i64* @malloc(i32 %size), !insn.addr !13
  ret i64* %0, !insn.addr !13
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
  ret i64 16400, !insn.addr !18
}

define i64 @register_tm_clones() local_unnamed_addr {
dec_label_pc_11c0:
  ret i64 0, !insn.addr !19
}

define i64 @__do_global_dtors_aux() local_unnamed_addr {
dec_label_pc_1200:
  %0 = alloca i64
  %1 = load i64, i64* %0
  %2 = load i8, i8* @global_var_4028, align 1, !insn.addr !20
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
  store i8 1, i8* @global_var_4028, align 1, !insn.addr !27
  ret i64 %9, !insn.addr !28

dec_label_pc_1238:                                ; preds = %dec_label_pc_1200
  ret i64 %1, !insn.addr !29

; uselistorder directives
  uselistorder i8 0, { 1, 0 }
  uselistorder i8* @global_var_4028, { 1, 0 }
}

define i64 @frame_dummy() local_unnamed_addr {
dec_label_pc_1240:
  %0 = call i64 @register_tm_clones(), !insn.addr !30
  ret i64 %0, !insn.addr !30
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_1249:
  %0 = alloca i32
  %rax.1.reg2mem = alloca i64, !insn.addr !31
  %rax.0.reg2mem = alloca i64, !insn.addr !31
  %indvars.iv.reg2mem = alloca i64, !insn.addr !31
  %indvars.iv10.reg2mem = alloca i64, !insn.addr !31
  %1 = load i32, i32* %0
  %2 = load i32, i32* %0
  %stack_var_-72 = alloca i64, align 8
  %3 = trunc i64 %argc to i32, !insn.addr !32
  %4 = call i64 @__readfsqword(i64 40), !insn.addr !33
  %5 = icmp eq i32 %3, 4, !insn.addr !34
  br i1 %5, label %dec_label_pc_12af, label %dec_label_pc_127d, !insn.addr !35

dec_label_pc_127d:                                ; preds = %dec_label_pc_1249
  %6 = load %_IO_FILE*, %_IO_FILE** @global_var_4020, align 8, !insn.addr !36
  %7 = call i32 (%_IO_FILE*, i8*, ...) @fprintf(%_IO_FILE* %6, i8* getelementptr inbounds ([50 x i8], [50 x i8]* @global_var_2008, i64 0, i64 0), i8** %argv), !insn.addr !37
  store i64 1, i64* %rax.0.reg2mem, !insn.addr !38
  br label %dec_label_pc_1501, !insn.addr !38

dec_label_pc_12af:                                ; preds = %dec_label_pc_1249
  %8 = ptrtoint i8** %argv to i64, !insn.addr !39
  %9 = add i64 %8, 8, !insn.addr !40
  %10 = inttoptr i64 %9 to i64*, !insn.addr !41
  %11 = load i64, i64* %10, align 8, !insn.addr !41
  %12 = inttoptr i64 %11 to i8*, !insn.addr !42
  %13 = call %_IO_FILE* @fopen(i8* %12, i8* getelementptr inbounds ([3 x i8], [3 x i8]* @global_var_203a, i64 0, i64 0)), !insn.addr !42
  %14 = icmp eq %_IO_FILE* %13, null, !insn.addr !43
  %15 = icmp eq i1 %14, false, !insn.addr !44
  br i1 %15, label %dec_label_pc_1307, label %dec_label_pc_12da, !insn.addr !44

dec_label_pc_12da:                                ; preds = %dec_label_pc_12af
  %16 = load %_IO_FILE*, %_IO_FILE** @global_var_4020, align 8, !insn.addr !45
  %17 = call i32 @fwrite(i64* bitcast ([27 x i8]* @global_var_203d to i64*), i32 1, i32 26, %_IO_FILE* %16), !insn.addr !46
  store i64 1, i64* %rax.0.reg2mem, !insn.addr !47
  br label %dec_label_pc_1501, !insn.addr !47

dec_label_pc_1307:                                ; preds = %dec_label_pc_12af
  %18 = add i64 %8, 16, !insn.addr !48
  %19 = inttoptr i64 %18 to i64*, !insn.addr !49
  %20 = load i64, i64* %19, align 8, !insn.addr !49
  %21 = inttoptr i64 %20 to i8*, !insn.addr !50
  %22 = call %_IO_FILE* @fopen(i8* %21, i8* getelementptr inbounds ([3 x i8], [3 x i8]* @global_var_2058, i64 0, i64 0)), !insn.addr !50
  %23 = icmp eq %_IO_FILE* %22, null, !insn.addr !51
  %24 = icmp eq i1 %23, false, !insn.addr !52
  br i1 %24, label %dec_label_pc_135f, label %dec_label_pc_1332, !insn.addr !52

dec_label_pc_1332:                                ; preds = %dec_label_pc_1307
  %25 = load %_IO_FILE*, %_IO_FILE** @global_var_4020, align 8, !insn.addr !53
  %26 = call i32 @fwrite(i64* bitcast ([28 x i8]* @global_var_205b to i64*), i32 1, i32 27, %_IO_FILE* %25), !insn.addr !54
  store i64 1, i64* %rax.0.reg2mem, !insn.addr !55
  br label %dec_label_pc_1501, !insn.addr !55

dec_label_pc_135f:                                ; preds = %dec_label_pc_1307
  %27 = call i32 @fread(i64* nonnull %stack_var_-72, i32 54, i32 1, %_IO_FILE* %13), !insn.addr !56
  %28 = call i32 @fwrite(i64* nonnull %stack_var_-72, i32 54, i32 1, %_IO_FILE* %22), !insn.addr !57
  %29 = mul i32 %2, %1, !insn.addr !58
  %30 = mul i32 %29, 3, !insn.addr !59
  %31 = call i64* @malloc(i32 %30), !insn.addr !60
  %32 = call i32 @fread(i64* %31, i32 3, i32 %29, %_IO_FILE* %13), !insn.addr !61
  %33 = add i64 %8, 24, !insn.addr !62
  %34 = inttoptr i64 %33 to i64*, !insn.addr !63
  %35 = load i64, i64* %34, align 8, !insn.addr !63
  %36 = inttoptr i64 %35 to i8*, !insn.addr !64
  %37 = call i32 @strlen(i8* %36), !insn.addr !64
  %38 = icmp sgt i32 %37, 0, !insn.addr !65
  br i1 %38, label %dec_label_pc_1416.preheader, label %dec_label_pc_14b9, !insn.addr !65

dec_label_pc_1416.preheader:                      ; preds = %dec_label_pc_135f
  %39 = ptrtoint i64* %31 to i64, !insn.addr !60
  %wide.trip.count = zext i32 %37 to i64
  store i64 0, i64* %indvars.iv10.reg2mem
  br label %dec_label_pc_1416

dec_label_pc_1416:                                ; preds = %dec_label_pc_1416.preheader, %dec_label_pc_14a9
  %indvars.iv10.reload = load i64, i64* %indvars.iv10.reg2mem
  %40 = load i64, i64* %34, align 8, !insn.addr !66
  %41 = add i64 %40, %indvars.iv10.reload, !insn.addr !67
  %42 = inttoptr i64 %41 to i8*, !insn.addr !68
  %43 = load i8, i8* %42, align 1, !insn.addr !68
  %44 = sext i8 %43 to i32
  %45 = trunc i64 %indvars.iv10.reload to i32
  %46 = mul i32 %45, 8, !insn.addr !69
  %47 = sext i32 %46 to i64
  store i64 0, i64* %indvars.iv.reg2mem
  br label %dec_label_pc_143b

dec_label_pc_143b:                                ; preds = %dec_label_pc_143b, %dec_label_pc_1416
  %indvars.iv.reload = load i64, i64* %indvars.iv.reg2mem
  %48 = icmp eq i64 %indvars.iv.reload, 0, !insn.addr !70
  %49 = trunc i64 %indvars.iv.reload to i32
  %50 = lshr i32 %44, %49
  %51 = trunc i32 %50 to i8
  %rdx.0 = select i1 %48, i8 %43, i8 %51
  %52 = urem i8 %rdx.0, 2, !insn.addr !71
  %53 = add nuw nsw i64 %indvars.iv.reload, %47
  %54 = mul nsw i64 %53, 3, !insn.addr !72
  %55 = add i64 %54, %39, !insn.addr !73
  %56 = inttoptr i64 %55 to i8*, !insn.addr !74
  %57 = load i8, i8* %56, align 1, !insn.addr !74
  %58 = and i8 %57, -2
  %59 = or i8 %52, %58, !insn.addr !75
  store i8 %59, i8* %56, align 1, !insn.addr !76
  %indvars.iv.next = add nuw nsw i64 %indvars.iv.reload, 1
  %exitcond = icmp eq i64 %indvars.iv.next, 8
  store i64 %indvars.iv.next, i64* %indvars.iv.reg2mem, !insn.addr !77
  br i1 %exitcond, label %dec_label_pc_14a9, label %dec_label_pc_143b, !insn.addr !77

dec_label_pc_14a9:                                ; preds = %dec_label_pc_143b
  %indvars.iv.next11 = add nuw nsw i64 %indvars.iv10.reload, 1
  %exitcond12 = icmp eq i64 %indvars.iv.next11, %wide.trip.count
  store i64 %indvars.iv.next11, i64* %indvars.iv10.reg2mem, !insn.addr !65
  br i1 %exitcond12, label %dec_label_pc_14b9, label %dec_label_pc_1416, !insn.addr !65

dec_label_pc_14b9:                                ; preds = %dec_label_pc_14a9, %dec_label_pc_135f
  %60 = call i32 @fwrite(i64* %31, i32 3, i32 %29, %_IO_FILE* %22), !insn.addr !78
  call void @free(i64* %31), !insn.addr !79
  %61 = call i32 @fclose(%_IO_FILE* %13), !insn.addr !80
  %62 = call i32 @fclose(%_IO_FILE* %22), !insn.addr !81
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !82
  br label %dec_label_pc_1501, !insn.addr !82

dec_label_pc_1501:                                ; preds = %dec_label_pc_14b9, %dec_label_pc_1332, %dec_label_pc_12da, %dec_label_pc_127d
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  %63 = call i64 @__readfsqword(i64 40), !insn.addr !83
  %64 = icmp eq i64 %4, %63, !insn.addr !83
  store i64 %rax.0.reload, i64* %rax.1.reg2mem, !insn.addr !84
  br i1 %64, label %dec_label_pc_1515, label %dec_label_pc_1510, !insn.addr !84

dec_label_pc_1510:                                ; preds = %dec_label_pc_1501
  call void @__stack_chk_fail(), !insn.addr !85
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.1.reg2mem, !insn.addr !85
  br label %dec_label_pc_1515, !insn.addr !85

dec_label_pc_1515:                                ; preds = %dec_label_pc_1510, %dec_label_pc_1501
  %rax.1.reload = load i64, i64* %rax.1.reg2mem
  ret i64 %rax.1.reload, !insn.addr !86

; uselistorder directives
  uselistorder i64 %indvars.iv.reload, { 0, 3, 1, 2 }
  uselistorder i64* %31, { 0, 1, 3, 2 }
  uselistorder i64* %indvars.iv10.reg2mem, { 2, 0, 1 }
  uselistorder i64* %indvars.iv.reg2mem, { 1, 0, 2 }
  uselistorder i64* %rax.0.reg2mem, { 0, 4, 3, 2, 1 }
  uselistorder i32* %0, { 1, 0 }
  uselistorder i32 (%_IO_FILE*)* @fclose, { 1, 0, 2 }
  uselistorder i32 3, { 1, 2, 0 }
  uselistorder i32 (i64*, i32, i32, %_IO_FILE*)* @fread, { 1, 0, 2 }
  uselistorder i32 (i64*, i32, i32, %_IO_FILE*)* @fwrite, { 3, 2, 1, 0, 4 }
  uselistorder %_IO_FILE* (i8*, i8*)* @fopen, { 1, 0, 2 }
  uselistorder i64 1, { 3, 4, 2, 1, 0 }
  uselistorder i64 0, { 0, 5, 1, 2, 6, 7, 8, 9, 10, 11, 12, 4, 3, 13 }
  uselistorder %_IO_FILE** @global_var_4020, { 2, 1, 0 }
  uselistorder i8** %argv, { 1, 0 }
  uselistorder label %dec_label_pc_1416, { 1, 0 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_1518:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !87

; uselistorder directives
  uselistorder i32 1, { 1, 8, 9, 10, 11, 12, 6, 5, 4, 3, 2, 0, 13, 7 }
}

declare void @free(i64*) local_unnamed_addr

declare i32 @fread(i64*, i32, i32, %_IO_FILE*) local_unnamed_addr

declare i32 @fclose(%_IO_FILE*) local_unnamed_addr

declare i32 @strlen(i8*) local_unnamed_addr

declare void @__stack_chk_fail() local_unnamed_addr

declare i32 @fprintf(%_IO_FILE*, i8*, ...) local_unnamed_addr

declare i64* @malloc(i32) local_unnamed_addr

declare %_IO_FILE* @fopen(i8*, i8*) local_unnamed_addr

declare i32 @fwrite(i64*, i32, i32, %_IO_FILE*) local_unnamed_addr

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
!33 = !{i64 4709}
!34 = !{i64 4724}
!35 = !{i64 4731}
!36 = !{i64 4743}
!37 = !{i64 4768}
!38 = !{i64 4778}
!39 = !{i64 4783}
!40 = !{i64 4790}
!41 = !{i64 4794}
!42 = !{i64 4810}
!43 = !{i64 4819}
!44 = !{i64 4824}
!45 = !{i64 4826}
!46 = !{i64 4856}
!47 = !{i64 4866}
!48 = !{i64 4878}
!49 = !{i64 4882}
!50 = !{i64 4898}
!51 = !{i64 4907}
!52 = !{i64 4912}
!53 = !{i64 4914}
!54 = !{i64 4944}
!55 = !{i64 4954}
!56 = !{i64 4983}
!57 = !{i64 5012}
!58 = !{i64 5046}
!59 = !{i64 5059}
!60 = !{i64 5065}
!61 = !{i64 5100}
!62 = !{i64 5112}
!63 = !{i64 5116}
!64 = !{i64 5122}
!65 = !{i64 5299}
!66 = !{i64 5153}
!67 = !{i64 5161}
!68 = !{i64 5164}
!69 = !{i64 5201}
!70 = !{i64 5188}
!71 = !{i64 5192}
!72 = !{i64 5228}
!73 = !{i64 5235}
!74 = !{i64 5238}
!75 = !{i64 5251}
!76 = !{i64 5277}
!77 = !{i64 5287}
!78 = !{i64 5331}
!79 = !{i64 5343}
!80 = !{i64 5355}
!81 = !{i64 5367}
!82 = !{i64 5372}
!83 = !{i64 5381}
!84 = !{i64 5390}
!85 = !{i64 5392}
!86 = !{i64 5398}
!87 = !{i64 5412}
