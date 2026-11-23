source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

%_IO_FILE = type { i32 }

@global_var_401b = external local_unnamed_addr global i64
@global_var_4010 = constant [11 x i8] c" .:-=+*#%@\00"
@global_var_2004 = constant [3 x i8] c"rb\00"
@global_var_2007 = constant [10 x i8] c"image.ppm\00"
@global_var_2011 = constant [25 x i8] c"Error opening image file\00"
@global_var_202a = constant [13 x i8] c"P6\0A%d %d\0A%d\0A\00"
@global_var_2037 = constant [3 x i8] c"%s\00"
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

define i32 @function_10e0(%_IO_FILE* %stream, i8* %format, ...) local_unnamed_addr {
dec_label_pc_10e0:
  %0 = call i32 (%_IO_FILE*, i8*, ...) @fscanf(%_IO_FILE* %stream, i8* %format), !insn.addr !8
  ret i32 %0, !insn.addr !8
}

define i32 @function_10f0(i8* %s) local_unnamed_addr {
dec_label_pc_10f0:
  %0 = call i32 @puts(i8* %s), !insn.addr !9
  ret i32 %0, !insn.addr !9
}

define i32 @function_1100(i64* %ptr, i32 %size, i32 %n, %_IO_FILE* %stream) local_unnamed_addr {
dec_label_pc_1100:
  %0 = call i32 @fread(i64* %ptr, i32 %size, i32 %n, %_IO_FILE* %stream), !insn.addr !10
  ret i32 %0, !insn.addr !10
}

define i32 @function_1110(%_IO_FILE* %stream) local_unnamed_addr {
dec_label_pc_1110:
  %0 = call i32 @fclose(%_IO_FILE* %stream), !insn.addr !11
  ret i32 %0, !insn.addr !11
}

define void @function_1120() local_unnamed_addr {
dec_label_pc_1120:
  call void @__stack_chk_fail(), !insn.addr !12
  ret void, !insn.addr !12
}

define i32 @function_1130(i8* %format, ...) local_unnamed_addr {
dec_label_pc_1130:
  %0 = call i32 (i8*, ...) @printf(i8* %format), !insn.addr !13
  ret i32 %0, !insn.addr !13
}

define i64* @function_1140(i32 %size) local_unnamed_addr {
dec_label_pc_1140:
  %0 = call i64* @malloc(i32 %size), !insn.addr !14
  ret i64* %0, !insn.addr !14
}

define %_IO_FILE* @function_1150(i8* %filename, i8* %modes) local_unnamed_addr {
dec_label_pc_1150:
  %0 = call %_IO_FILE* @fopen(i8* %filename, i8* %modes), !insn.addr !15
  ret %_IO_FILE* %0, !insn.addr !15
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_1160:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !16
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !16
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !16
  %3 = call i32 @__libc_start_main(i64 4877, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !16
  %4 = call i64 @__asm_hlt(), !insn.addr !17
  unreachable, !insn.addr !17
}

define i64 @deregister_tm_clones() local_unnamed_addr {
dec_label_pc_1190:
  ret i64 16416, !insn.addr !18
}

define i64 @register_tm_clones() local_unnamed_addr {
dec_label_pc_11c0:
  ret i64 0, !insn.addr !19
}

define i64 @__do_global_dtors_aux() local_unnamed_addr {
dec_label_pc_1200:
  %0 = alloca i64
  %1 = load i64, i64* %0
  %2 = load i8, i8* inttoptr (i64 16411 to i8*), align 1, !insn.addr !20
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
  store i8 1, i8* bitcast (i64* @global_var_401b to i8*), align 8, !insn.addr !27
  ret i64 %9, !insn.addr !28

dec_label_pc_1238:                                ; preds = %dec_label_pc_1200
  ret i64 %1, !insn.addr !29
}

define i64 @frame_dummy() local_unnamed_addr {
dec_label_pc_1240:
  %0 = call i64 @register_tm_clones(), !insn.addr !30
  ret i64 %0, !insn.addr !30
}

define i64 @image_to_ascii(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4) local_unnamed_addr {
dec_label_pc_1249:
  %storemerge.lcssa.reg2mem = alloca i64, !insn.addr !31
  %storemerge8.reg2mem = alloca i32, !insn.addr !31
  %indvars.iv.reg2mem = alloca i64, !insn.addr !31
  %0 = trunc i64 %arg3 to i32, !insn.addr !32
  %1 = icmp sgt i32 %0, 0, !insn.addr !33
  store i64 0, i64* %storemerge.lcssa.reg2mem, !insn.addr !33
  br i1 %1, label %dec_label_pc_12ed.preheader.lr.ph, label %dec_label_pc_1309, !insn.addr !33

dec_label_pc_12ed.preheader.lr.ph:                ; preds = %dec_label_pc_1249
  %2 = trunc i64 %arg2 to i32, !insn.addr !34
  %3 = icmp sgt i32 %2, 0, !insn.addr !35
  %wide.trip.count = and i64 %arg2, 4294967295
  store i32 0, i32* %storemerge8.reg2mem
  br label %dec_label_pc_12ed.preheader

dec_label_pc_1274:                                ; preds = %dec_label_pc_1274, %dec_label_pc_1274.lr.ph
  %indvars.iv.reload = load i64, i64* %indvars.iv.reg2mem
  store i8 undef, i8* null, align 536870912
  %indvars.iv.next = add nuw nsw i64 %indvars.iv.reload, 1
  %exitcond = icmp eq i64 %indvars.iv.next, %wide.trip.count
  store i64 %indvars.iv.next, i64* %indvars.iv.reg2mem, !insn.addr !35
  br i1 %exitcond, label %dec_label_pc_12f9, label %dec_label_pc_1274, !insn.addr !35

dec_label_pc_12f9:                                ; preds = %dec_label_pc_1274, %dec_label_pc_12ed.preheader
  %4 = add nuw nsw i32 %storemerge8.reload, 1, !insn.addr !36
  %exitcond10 = icmp eq i32 %4, %0
  store i32 %4, i32* %storemerge8.reg2mem, !insn.addr !33
  br i1 %exitcond10, label %dec_label_pc_12fd.dec_label_pc_1309_crit_edge, label %dec_label_pc_12ed.preheader, !insn.addr !33

dec_label_pc_12ed.preheader:                      ; preds = %dec_label_pc_12f9, %dec_label_pc_12ed.preheader.lr.ph
  %storemerge8.reload = load i32, i32* %storemerge8.reg2mem
  br i1 %3, label %dec_label_pc_1274.lr.ph, label %dec_label_pc_12f9, !insn.addr !35

dec_label_pc_1274.lr.ph:                          ; preds = %dec_label_pc_12ed.preheader
  store i64 0, i64* %indvars.iv.reg2mem
  br label %dec_label_pc_1274

dec_label_pc_12fd.dec_label_pc_1309_crit_edge:    ; preds = %dec_label_pc_12f9
  %phitmp = and i64 %arg3, 4294967295
  store i64 %phitmp, i64* %storemerge.lcssa.reg2mem
  br label %dec_label_pc_1309

dec_label_pc_1309:                                ; preds = %dec_label_pc_12fd.dec_label_pc_1309_crit_edge, %dec_label_pc_1249
  %storemerge.lcssa.reload = load i64, i64* %storemerge.lcssa.reg2mem
  ret i64 %storemerge.lcssa.reload, !insn.addr !37

; uselistorder directives
  uselistorder i64* %indvars.iv.reg2mem, { 2, 1, 0 }
  uselistorder i64* %storemerge.lcssa.reg2mem, { 0, 2, 1 }
  uselistorder label %dec_label_pc_12f9, { 1, 0 }
  uselistorder label %dec_label_pc_1274, { 1, 0 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_130d:
  %rax.0.reg2mem = alloca i64, !insn.addr !38
  %storemerge.reg2mem = alloca i64, !insn.addr !38
  %stack_var_-52 = alloca i64, align 8
  %stack_var_-48 = alloca i64, align 8
  %stack_var_-44 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !39
  %1 = call %_IO_FILE* @fopen(i8* getelementptr inbounds ([10 x i8], [10 x i8]* @global_var_2007, i64 0, i64 0), i8* getelementptr inbounds ([3 x i8], [3 x i8]* @global_var_2004, i64 0, i64 0)), !insn.addr !40
  %2 = icmp eq %_IO_FILE* %1, null, !insn.addr !41
  %3 = icmp eq i1 %2, false, !insn.addr !42
  br i1 %3, label %dec_label_pc_1365, label %dec_label_pc_134c, !insn.addr !42

dec_label_pc_134c:                                ; preds = %dec_label_pc_130d
  %4 = call i32 @puts(i8* getelementptr inbounds ([25 x i8], [25 x i8]* @global_var_2011, i64 0, i64 0)), !insn.addr !43
  store i64 1, i64* %storemerge.reg2mem, !insn.addr !44
  br label %dec_label_pc_1444, !insn.addr !44

dec_label_pc_1365:                                ; preds = %dec_label_pc_130d
  %5 = call i32 (%_IO_FILE*, i8*, ...) @fscanf(%_IO_FILE* %1, i8* getelementptr inbounds ([13 x i8], [13 x i8]* @global_var_202a, i64 0, i64 0), i64* nonnull %stack_var_-52, i64* nonnull %stack_var_-48, i64* nonnull %stack_var_-44), !insn.addr !45
  %6 = load i64, i64* %stack_var_-52, align 8, !insn.addr !46
  %7 = load i64, i64* %stack_var_-48, align 8, !insn.addr !47
  %sext = mul i64 %6, 4294967296
  %8 = ashr exact i64 %sext, 32, !insn.addr !48
  %sext2 = mul i64 %7, 4294967296
  %9 = ashr exact i64 %sext2, 32, !insn.addr !48
  %10 = mul nsw i64 %9, %8, !insn.addr !48
  %11 = trunc i64 %10 to i32, !insn.addr !49
  %12 = mul i32 %11, 3, !insn.addr !50
  %13 = call i64* @malloc(i32 %12), !insn.addr !51
  %14 = ptrtoint i64* %13 to i64, !insn.addr !51
  %15 = load i64, i64* %stack_var_-52, align 8, !insn.addr !52
  %16 = load i64, i64* %stack_var_-48, align 8, !insn.addr !53
  %sext3 = mul i64 %15, 4294967296
  %17 = ashr exact i64 %sext3, 32, !insn.addr !54
  %sext4 = mul i64 %16, 4294967296
  %18 = ashr exact i64 %sext4, 32, !insn.addr !54
  %19 = mul nsw i64 %18, %17, !insn.addr !54
  %20 = trunc i64 %19 to i32, !insn.addr !55
  %21 = mul i32 %20, 3, !insn.addr !56
  %22 = call i32 @fread(i64* %13, i32 1, i32 %21, %_IO_FILE* %1), !insn.addr !57
  %23 = call i32 @fclose(%_IO_FILE* %1), !insn.addr !58
  %24 = load i64, i64* %stack_var_-52, align 8, !insn.addr !59
  %25 = load i64, i64* %stack_var_-48, align 8, !insn.addr !60
  %sext5 = mul i64 %25, 4294967296
  %26 = ashr exact i64 %sext5, 32, !insn.addr !61
  %sext6 = mul i64 %24, 4294967296
  %27 = ashr exact i64 %sext6, 32, !insn.addr !61
  %28 = mul nsw i64 %26, %27, !insn.addr !61
  %29 = trunc i64 %28 to i32, !insn.addr !61
  %30 = add i32 %29, 1, !insn.addr !62
  %31 = call i64* @malloc(i32 %30), !insn.addr !63
  %32 = ptrtoint i64* %31 to i64, !insn.addr !63
  %33 = load i64, i64* %stack_var_-48, align 8, !insn.addr !64
  %34 = and i64 %33, 4294967295, !insn.addr !64
  %35 = load i64, i64* %stack_var_-52, align 8, !insn.addr !65
  %36 = and i64 %35, 4294967295, !insn.addr !65
  %37 = call i64 @image_to_ascii(i64 %14, i64 %36, i64 %34, i64 %32), !insn.addr !66
  %38 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([3 x i8], [3 x i8]* @global_var_2037, i64 0, i64 0), i64* %31), !insn.addr !67
  call void @free(i64* %13), !insn.addr !68
  call void @free(i64* %31), !insn.addr !69
  store i64 0, i64* %storemerge.reg2mem, !insn.addr !70
  br label %dec_label_pc_1444, !insn.addr !70

dec_label_pc_1444:                                ; preds = %dec_label_pc_1365, %dec_label_pc_134c
  %storemerge.reload = load i64, i64* %storemerge.reg2mem
  %39 = call i64 @__readfsqword(i64 40), !insn.addr !71
  %40 = icmp eq i64 %0, %39, !insn.addr !71
  store i64 %storemerge.reload, i64* %rax.0.reg2mem, !insn.addr !72
  br i1 %40, label %dec_label_pc_1458, label %dec_label_pc_1453, !insn.addr !72

dec_label_pc_1453:                                ; preds = %dec_label_pc_1444
  call void @__stack_chk_fail(), !insn.addr !73
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !73
  br label %dec_label_pc_1458, !insn.addr !73

dec_label_pc_1458:                                ; preds = %dec_label_pc_1453, %dec_label_pc_1444
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !74

; uselistorder directives
  uselistorder i64* %31, { 1, 0, 2 }
  uselistorder %_IO_FILE* %1, { 1, 0, 2, 3 }
  uselistorder i64* %stack_var_-48, { 1, 2, 3, 4, 0 }
  uselistorder i64* %stack_var_-52, { 1, 2, 3, 4, 0 }
  uselistorder i64* %storemerge.reg2mem, { 0, 2, 1 }
  uselistorder void (i64*)* @free, { 1, 0, 2 }
  uselistorder i64 4294967295, { 2, 3, 1, 0 }
  uselistorder i64* (i32)* @malloc, { 1, 0, 2 }
  uselistorder i64 0, { 0, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 2, 1, 15, 4, 3, 16 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_145c:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !75

; uselistorder directives
  uselistorder i32 1, { 1, 13, 8, 11, 10, 9, 3, 2, 14, 6, 5, 4, 0, 12, 7 }
}

declare void @free(i64*) local_unnamed_addr

declare i32 @fscanf(%_IO_FILE*, i8*, ...) local_unnamed_addr

declare i32 @puts(i8*) local_unnamed_addr

declare i32 @fread(i64*, i32, i32, %_IO_FILE*) local_unnamed_addr

declare i32 @fclose(%_IO_FILE*) local_unnamed_addr

declare void @__stack_chk_fail() local_unnamed_addr

declare i32 @printf(i8*, ...) local_unnamed_addr

declare i64* @malloc(i32) local_unnamed_addr

declare %_IO_FILE* @fopen(i8*, i8*) local_unnamed_addr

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
!32 = !{i64 4864}
!33 = !{i64 4867}
!34 = !{i64 4848}
!35 = !{i64 4851}
!36 = !{i64 4857}
!37 = !{i64 4876}
!38 = !{i64 4877}
!39 = !{i64 4889}
!40 = !{i64 4924}
!41 = !{i64 4933}
!42 = !{i64 4938}
!43 = !{i64 4950}
!44 = !{i64 4960}
!45 = !{i64 4999}
!46 = !{i64 5004}
!47 = !{i64 5007}
!48 = !{i64 5010}
!49 = !{i64 5015}
!50 = !{i64 5017}
!51 = !{i64 5024}
!52 = !{i64 5033}
!53 = !{i64 5036}
!54 = !{i64 5039}
!55 = !{i64 5044}
!56 = !{i64 5046}
!57 = !{i64 5067}
!58 = !{i64 5079}
!59 = !{i64 5084}
!60 = !{i64 5087}
!61 = !{i64 5090}
!62 = !{i64 5093}
!63 = !{i64 5101}
!64 = !{i64 5110}
!65 = !{i64 5113}
!66 = !{i64 5127}
!67 = !{i64 5154}
!68 = !{i64 5166}
!69 = !{i64 5178}
!70 = !{i64 5183}
!71 = !{i64 5192}
!72 = !{i64 5201}
!73 = !{i64 5203}
!74 = !{i64 5209}
!75 = !{i64 5224}
