source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

%_IO_FILE = type { i32 }

@global_var_2004 = constant [24 x i8] c"Usage: %s <image-file>\0A\00"
@global_var_201c = constant [3 x i8] c"rb\00"
@global_var_201f = constant [6 x i8] c"fopen\00"
@global_var_2025 = constant [7 x i8] c"malloc\00"
@global_var_202c = constant [22 x i8] c"Invalid image format\0A\00"
@global_var_2042 = constant [11 x i8] c" .:-=+*#%@\00"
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

define void @function_10e0(i64* %d) local_unnamed_addr {
dec_label_pc_10e0:
  call void @__cxa_finalize(i64* %d), !insn.addr !6
  ret void, !insn.addr !6
}

define void @function_10f0(i64* %ptr) local_unnamed_addr {
dec_label_pc_10f0:
  call void @free(i64* %ptr), !insn.addr !7
  ret void, !insn.addr !7
}

define i32 @function_1100(i32 %c) local_unnamed_addr {
dec_label_pc_1100:
  %0 = call i32 @putchar(i32 %c), !insn.addr !8
  ret i32 %0, !insn.addr !8
}

define i32 @function_1110(i64* %ptr, i32 %size, i32 %n, %_IO_FILE* %stream) local_unnamed_addr {
dec_label_pc_1110:
  %0 = call i32 @fread(i64* %ptr, i32 %size, i32 %n, %_IO_FILE* %stream), !insn.addr !9
  ret i32 %0, !insn.addr !9
}

define i32 @function_1120(%_IO_FILE* %stream) local_unnamed_addr {
dec_label_pc_1120:
  %0 = call i32 @fclose(%_IO_FILE* %stream), !insn.addr !10
  ret i32 %0, !insn.addr !10
}

define i32 @function_1130(%_IO_FILE* %stream, i8* %format, ...) local_unnamed_addr {
dec_label_pc_1130:
  %0 = call i32 (%_IO_FILE*, i8*, ...) @fprintf(%_IO_FILE* %stream, i8* %format), !insn.addr !11
  ret i32 %0, !insn.addr !11
}

define i32 @function_1140(%_IO_FILE* %stream) local_unnamed_addr {
dec_label_pc_1140:
  %0 = call i32 @ftell(%_IO_FILE* %stream), !insn.addr !12
  ret i32 %0, !insn.addr !12
}

define i64* @function_1150(i32 %size) local_unnamed_addr {
dec_label_pc_1150:
  %0 = call i64* @malloc(i32 %size), !insn.addr !13
  ret i64* %0, !insn.addr !13
}

define i32 @function_1160(%_IO_FILE* %stream, i32 %off, i32 %whence) local_unnamed_addr {
dec_label_pc_1160:
  %0 = call i32 @fseek(%_IO_FILE* %stream, i32 %off, i32 %whence), !insn.addr !14
  ret i32 %0, !insn.addr !14
}

define %_IO_FILE* @function_1170(i8* %filename, i8* %modes) local_unnamed_addr {
dec_label_pc_1170:
  %0 = call %_IO_FILE* @fopen(i8* %filename, i8* %modes), !insn.addr !15
  ret %_IO_FILE* %0, !insn.addr !15
}

define void @function_1180(i8* %s) local_unnamed_addr {
dec_label_pc_1180:
  call void @perror(i8* %s), !insn.addr !16
  ret void, !insn.addr !16
}

define i32 @function_1190(i64* %ptr, i32 %size, i32 %n, %_IO_FILE* %s) local_unnamed_addr {
dec_label_pc_1190:
  %0 = call i32 @fwrite(i64* %ptr, i32 %size, i32 %n, %_IO_FILE* %s), !insn.addr !17
  ret i32 %0, !insn.addr !17
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_11a0:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !18
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !18
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !18
  %3 = call i32 @__libc_start_main(i64 4745, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !18
  %4 = call i64 @__asm_hlt(), !insn.addr !19
  unreachable, !insn.addr !19
}

define i64 @deregister_tm_clones() local_unnamed_addr {
dec_label_pc_11d0:
  ret i64 16400, !insn.addr !20
}

define i64 @register_tm_clones() local_unnamed_addr {
dec_label_pc_1200:
  ret i64 0, !insn.addr !21
}

define i64 @__do_global_dtors_aux() local_unnamed_addr {
dec_label_pc_1240:
  %0 = alloca i64
  %1 = load i64, i64* %0
  %2 = load i8, i8* @global_var_4028, align 1, !insn.addr !22
  %3 = icmp eq i8 %2, 0, !insn.addr !22
  %4 = icmp eq i1 %3, false, !insn.addr !23
  br i1 %4, label %dec_label_pc_1278, label %dec_label_pc_124d, !insn.addr !23

dec_label_pc_124d:                                ; preds = %dec_label_pc_1240
  %5 = load i64, i64* inttoptr (i64 16376 to i64*), align 8, !insn.addr !24
  %6 = icmp eq i64 %5, 0, !insn.addr !24
  br i1 %6, label %dec_label_pc_1267, label %dec_label_pc_125b, !insn.addr !25

dec_label_pc_125b:                                ; preds = %dec_label_pc_124d
  %7 = load i64, i64* inttoptr (i64 16392 to i64*), align 8, !insn.addr !26
  %8 = inttoptr i64 %7 to i64*, !insn.addr !27
  call void @__cxa_finalize(i64* %8), !insn.addr !27
  br label %dec_label_pc_1267, !insn.addr !27

dec_label_pc_1267:                                ; preds = %dec_label_pc_125b, %dec_label_pc_124d
  %9 = call i64 @deregister_tm_clones(), !insn.addr !28
  store i8 1, i8* @global_var_4028, align 1, !insn.addr !29
  ret i64 %9, !insn.addr !30

dec_label_pc_1278:                                ; preds = %dec_label_pc_1240
  ret i64 %1, !insn.addr !31

; uselistorder directives
  uselistorder i8 0, { 1, 0 }
  uselistorder i8* @global_var_4028, { 1, 0 }
}

define i64 @frame_dummy() local_unnamed_addr {
dec_label_pc_1280:
  %0 = call i64 @register_tm_clones(), !insn.addr !32
  ret i64 %0, !insn.addr !32
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_1289:
  %rax.0.reg2mem = alloca i64, !insn.addr !33
  %storemerge9.reg2mem = alloca i32, !insn.addr !33
  %indvars.iv.reg2mem = alloca i64, !insn.addr !33
  %storemerge512.reg2mem = alloca i32, !insn.addr !33
  %indvars.iv15.reg2mem = alloca i64, !insn.addr !33
  %0 = trunc i64 %argc to i32, !insn.addr !34
  %1 = icmp eq i32 %0, 2, !insn.addr !35
  br i1 %1, label %dec_label_pc_12d1, label %dec_label_pc_12a2, !insn.addr !36

dec_label_pc_12a2:                                ; preds = %dec_label_pc_1289
  %2 = load %_IO_FILE*, %_IO_FILE** @global_var_4020, align 8, !insn.addr !37
  %3 = call i32 (%_IO_FILE*, i8*, ...) @fprintf(%_IO_FILE* %2, i8* getelementptr inbounds ([24 x i8], [24 x i8]* @global_var_2004, i64 0, i64 0), i8** %argv), !insn.addr !38
  store i64 1, i64* %rax.0.reg2mem, !insn.addr !39
  br label %dec_label_pc_15ab, !insn.addr !39

dec_label_pc_12d1:                                ; preds = %dec_label_pc_1289
  %4 = ptrtoint i8** %argv to i64
  %5 = add i64 %4, 8, !insn.addr !40
  %6 = inttoptr i64 %5 to i64*, !insn.addr !41
  %7 = load i64, i64* %6, align 8, !insn.addr !41
  %8 = inttoptr i64 %7 to i8*, !insn.addr !42
  %9 = call %_IO_FILE* @fopen(i8* %8, i8* getelementptr inbounds ([3 x i8], [3 x i8]* @global_var_201c, i64 0, i64 0)), !insn.addr !42
  %10 = icmp eq %_IO_FILE* %9, null, !insn.addr !43
  %11 = icmp eq i1 %10, false, !insn.addr !44
  br i1 %11, label %dec_label_pc_1312, label %dec_label_pc_12f9, !insn.addr !44

dec_label_pc_12f9:                                ; preds = %dec_label_pc_12d1
  call void @perror(i8* getelementptr inbounds ([6 x i8], [6 x i8]* @global_var_201f, i64 0, i64 0)), !insn.addr !45
  store i64 1, i64* %rax.0.reg2mem, !insn.addr !46
  br label %dec_label_pc_15ab, !insn.addr !46

dec_label_pc_1312:                                ; preds = %dec_label_pc_12d1
  %12 = call i32 @fseek(%_IO_FILE* %9, i32 0, i32 2), !insn.addr !47
  %13 = call i32 @ftell(%_IO_FILE* %9), !insn.addr !48
  %14 = call i32 @fseek(%_IO_FILE* %9, i32 0, i32 0), !insn.addr !49
  %15 = call i64* @malloc(i32 %13), !insn.addr !50
  %16 = icmp eq i64* %15, null, !insn.addr !51
  %17 = icmp eq i1 %16, false, !insn.addr !52
  br i1 %17, label %dec_label_pc_137e, label %dec_label_pc_1365, !insn.addr !52

dec_label_pc_1365:                                ; preds = %dec_label_pc_1312
  call void @perror(i8* getelementptr inbounds ([7 x i8], [7 x i8]* @global_var_2025, i64 0, i64 0)), !insn.addr !53
  store i64 1, i64* %rax.0.reg2mem, !insn.addr !54
  br label %dec_label_pc_15ab, !insn.addr !54

dec_label_pc_137e:                                ; preds = %dec_label_pc_1312
  %18 = call i32 @fread(i64* %15, i32 1, i32 %13, %_IO_FILE* %9), !insn.addr !55
  %19 = call i32 @fclose(%_IO_FILE* %9), !insn.addr !56
  %20 = bitcast i64* %15 to i8*, !insn.addr !57
  %21 = load i8, i8* %20, align 1, !insn.addr !57
  %22 = icmp eq i8 %21, 66, !insn.addr !58
  %23 = icmp eq i1 %22, false, !insn.addr !59
  br i1 %23, label %dec_label_pc_13ef, label %dec_label_pc_13ae, !insn.addr !59

dec_label_pc_13ae:                                ; preds = %dec_label_pc_137e
  %24 = ptrtoint i64* %15 to i64, !insn.addr !50
  %25 = add i64 %24, 1, !insn.addr !60
  %26 = inttoptr i64 %25 to i8*, !insn.addr !61
  %27 = load i8, i8* %26, align 1, !insn.addr !61
  %28 = icmp eq i8 %27, 77, !insn.addr !62
  %29 = icmp eq i1 %28, false, !insn.addr !63
  br i1 %29, label %dec_label_pc_13ef, label %dec_label_pc_13bd, !insn.addr !63

dec_label_pc_13bd:                                ; preds = %dec_label_pc_13ae
  %30 = add i64 %24, 18, !insn.addr !64
  %31 = inttoptr i64 %30 to i32*, !insn.addr !64
  %32 = load i32, i32* %31, align 4, !insn.addr !64
  %33 = add i64 %24, 22, !insn.addr !65
  %34 = inttoptr i64 %33 to i32*, !insn.addr !65
  %35 = load i32, i32* %34, align 4, !insn.addr !65
  %36 = mul i32 %35, %32, !insn.addr !66
  %37 = call i64* @malloc(i32 %36), !insn.addr !67
  %38 = icmp eq i64* %37, null, !insn.addr !68
  br i1 %38, label %dec_label_pc_141c, label %dec_label_pc_1529.preheader, !insn.addr !69

dec_label_pc_1529.preheader:                      ; preds = %dec_label_pc_13bd
  %39 = icmp sgt i32 %35, 0
  br i1 %39, label %dec_label_pc_1519.preheader.lr.ph, label %dec_label_pc_158e, !insn.addr !70

dec_label_pc_1519.preheader.lr.ph:                ; preds = %dec_label_pc_1529.preheader
  %40 = ptrtoint i64* %37 to i64, !insn.addr !67
  %41 = icmp sgt i32 %32, 0, !insn.addr !71
  %wide.trip.count17 = zext i32 %32 to i64
  store i32 0, i32* %storemerge512.reg2mem
  br label %dec_label_pc_1519.preheader

dec_label_pc_13ef:                                ; preds = %dec_label_pc_13ae, %dec_label_pc_137e
  %42 = load %_IO_FILE*, %_IO_FILE** @global_var_4020, align 8, !insn.addr !72
  %43 = call i32 @fwrite(i64* bitcast ([22 x i8]* @global_var_202c to i64*), i32 1, i32 21, %_IO_FILE* %42), !insn.addr !73
  store i64 1, i64* %rax.0.reg2mem, !insn.addr !74
  br label %dec_label_pc_15ab, !insn.addr !74

dec_label_pc_141c:                                ; preds = %dec_label_pc_13bd
  call void @perror(i8* getelementptr inbounds ([7 x i8], [7 x i8]* @global_var_2025, i64 0, i64 0)), !insn.addr !75
  store i64 1, i64* %rax.0.reg2mem, !insn.addr !76
  br label %dec_label_pc_15ab, !insn.addr !76

dec_label_pc_144d:                                ; preds = %dec_label_pc_144d, %dec_label_pc_144d.lr.ph
  %indvars.iv15.reload = load i64, i64* %indvars.iv15.reg2mem
  %44 = trunc i64 %indvars.iv15.reload to i32
  %45 = add i32 %71, %44, !insn.addr !77
  %46 = mul i32 %45, 3, !insn.addr !78
  %47 = sext i32 %46 to i64, !insn.addr !79
  %48 = add i64 %47, %24
  %49 = add i64 %48, 2, !insn.addr !80
  %50 = inttoptr i64 %49 to i8*, !insn.addr !81
  %51 = load i8, i8* %50, align 1, !insn.addr !81
  %52 = zext i8 %51 to i64, !insn.addr !82
  %53 = add i64 %48, 1, !insn.addr !83
  %54 = inttoptr i64 %53 to i8*, !insn.addr !84
  %55 = load i8, i8* %54, align 1, !insn.addr !84
  %56 = zext i8 %55 to i64, !insn.addr !85
  %57 = inttoptr i64 %48 to i8*, !insn.addr !86
  %58 = load i8, i8* %57, align 1, !insn.addr !86
  %59 = zext i8 %58 to i64, !insn.addr !87
  %60 = add nuw nsw i64 %56, %52, !insn.addr !88
  %61 = add nuw nsw i64 %60, %59, !insn.addr !89
  %narrow = mul nuw nsw i64 %61, 1431655766
  %62 = udiv i64 %narrow, 4294967296, !insn.addr !90
  %narrow6 = mul nuw nsw i64 %62, 1374389535
  %63 = udiv i64 %narrow6, 34359738368, !insn.addr !91
  %64 = sext i32 %45 to i64, !insn.addr !92
  %65 = add i64 %64, %40, !insn.addr !93
  %66 = add i64 %63, ptrtoint ([11 x i8]* @global_var_2042 to i64), !insn.addr !94
  %67 = inttoptr i64 %66 to i8*, !insn.addr !94
  %68 = load i8, i8* %67, align 1, !insn.addr !94
  %69 = inttoptr i64 %65 to i8*, !insn.addr !95
  store i8 %68, i8* %69, align 1, !insn.addr !95
  %indvars.iv.next16 = add nuw nsw i64 %indvars.iv15.reload, 1
  %exitcond18 = icmp eq i64 %indvars.iv.next16, %wide.trip.count17
  store i64 %indvars.iv.next16, i64* %indvars.iv15.reg2mem, !insn.addr !71
  br i1 %exitcond18, label %dec_label_pc_1525, label %dec_label_pc_144d, !insn.addr !71

dec_label_pc_1525:                                ; preds = %dec_label_pc_144d, %dec_label_pc_1519.preheader
  %70 = add nuw nsw i32 %storemerge512.reload, 1, !insn.addr !96
  %exitcond19 = icmp eq i32 %70, %35
  store i32 %70, i32* %storemerge512.reg2mem, !insn.addr !70
  store i32 0, i32* %storemerge9.reg2mem, !insn.addr !70
  br i1 %exitcond19, label %dec_label_pc_1570.preheader, label %dec_label_pc_1519.preheader, !insn.addr !70

dec_label_pc_1519.preheader:                      ; preds = %dec_label_pc_1525, %dec_label_pc_1519.preheader.lr.ph
  %storemerge512.reload = load i32, i32* %storemerge512.reg2mem
  br i1 %41, label %dec_label_pc_144d.lr.ph, label %dec_label_pc_1525, !insn.addr !71

dec_label_pc_144d.lr.ph:                          ; preds = %dec_label_pc_1519.preheader
  %71 = mul i32 %storemerge512.reload, %32, !insn.addr !97
  store i64 0, i64* %indvars.iv15.reg2mem
  br label %dec_label_pc_144d

dec_label_pc_1547:                                ; preds = %dec_label_pc_1547, %dec_label_pc_1547.lr.ph
  %indvars.iv.reload = load i64, i64* %indvars.iv.reg2mem
  %72 = trunc i64 %indvars.iv.reload to i32
  %73 = add i32 %82, %72, !insn.addr !98
  %74 = sext i32 %73 to i64, !insn.addr !99
  %75 = add i64 %74, %40, !insn.addr !100
  %76 = inttoptr i64 %75 to i8*, !insn.addr !101
  %77 = load i8, i8* %76, align 1, !insn.addr !101
  %78 = sext i8 %77 to i32, !insn.addr !102
  %79 = call i32 @putchar(i32 %78), !insn.addr !103
  %indvars.iv.next = add nuw nsw i64 %indvars.iv.reload, 1
  %exitcond = icmp eq i64 %indvars.iv.next, %wide.trip.count17
  store i64 %indvars.iv.next, i64* %indvars.iv.reg2mem, !insn.addr !104
  br i1 %exitcond, label %dec_label_pc_1578, label %dec_label_pc_1547, !insn.addr !104

dec_label_pc_1578:                                ; preds = %dec_label_pc_1547, %dec_label_pc_1570.preheader
  %80 = call i32 @putchar(i32 10), !insn.addr !105
  %81 = add nuw nsw i32 %storemerge9.reload, 1, !insn.addr !106
  %exitcond14 = icmp eq i32 %81, %35
  store i32 %81, i32* %storemerge9.reg2mem, !insn.addr !107
  br i1 %exitcond14, label %dec_label_pc_158e, label %dec_label_pc_1570.preheader, !insn.addr !107

dec_label_pc_1570.preheader:                      ; preds = %dec_label_pc_1525, %dec_label_pc_1578
  %storemerge9.reload = load i32, i32* %storemerge9.reg2mem
  br i1 %41, label %dec_label_pc_1547.lr.ph, label %dec_label_pc_1578, !insn.addr !104

dec_label_pc_1547.lr.ph:                          ; preds = %dec_label_pc_1570.preheader
  %82 = mul i32 %storemerge9.reload, %32, !insn.addr !108
  store i64 0, i64* %indvars.iv.reg2mem
  br label %dec_label_pc_1547

dec_label_pc_158e:                                ; preds = %dec_label_pc_1578, %dec_label_pc_1529.preheader
  call void @free(i64* %15), !insn.addr !109
  call void @free(i64* nonnull %37), !insn.addr !110
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !111
  br label %dec_label_pc_15ab, !insn.addr !111

dec_label_pc_15ab:                                ; preds = %dec_label_pc_158e, %dec_label_pc_141c, %dec_label_pc_13ef, %dec_label_pc_1365, %dec_label_pc_12f9, %dec_label_pc_12a2
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !112

; uselistorder directives
  uselistorder i32 %storemerge9.reload, { 1, 0 }
  uselistorder i32 %storemerge512.reload, { 1, 0 }
  uselistorder i64* %37, { 0, 2, 1 }
  uselistorder i32 %35, { 2, 1, 3, 0 }
  uselistorder i32 %32, { 0, 1, 3, 4, 2 }
  uselistorder i64 %24, { 0, 2, 3, 1 }
  uselistorder i64* %15, { 0, 4, 1, 2, 3 }
  uselistorder %_IO_FILE* %9, { 1, 0, 4, 3, 2, 5 }
  uselistorder i64* %indvars.iv15.reg2mem, { 2, 1, 0 }
  uselistorder i64* %indvars.iv.reg2mem, { 2, 1, 0 }
  uselistorder i32* %storemerge9.reg2mem, { 0, 2, 1 }
  uselistorder i64* %rax.0.reg2mem, { 0, 4, 5, 6, 3, 2, 1 }
  uselistorder void (i64*)* @free, { 1, 0, 2 }
  uselistorder i64* (i32)* @malloc, { 1, 0, 2 }
  uselistorder i32 (%_IO_FILE*, i32, i32)* @fseek, { 1, 0, 2 }
  uselistorder void (i8*)* @perror, { 2, 1, 0, 3 }
  uselistorder i64 1, { 6, 5, 7, 3, 4, 8, 2, 1, 0 }
  uselistorder i64 0, { 0, 1, 2, 5, 6, 7, 8, 9, 10, 11, 12, 13, 4, 3, 14 }
  uselistorder %_IO_FILE** @global_var_4020, { 1, 0 }
  uselistorder i32 2, { 1, 0 }
  uselistorder i8** %argv, { 1, 0 }
  uselistorder label %dec_label_pc_1570.preheader, { 1, 0 }
  uselistorder label %dec_label_pc_1578, { 1, 0 }
  uselistorder label %dec_label_pc_1547, { 1, 0 }
  uselistorder label %dec_label_pc_1525, { 1, 0 }
  uselistorder label %dec_label_pc_144d, { 1, 0 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_15b0:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !113

; uselistorder directives
  uselistorder i32 1, { 1, 11, 12, 8, 9, 6, 5, 4, 3, 2, 0, 10, 7 }
}

declare void @free(i64*) local_unnamed_addr

declare i32 @putchar(i32) local_unnamed_addr

declare i32 @fread(i64*, i32, i32, %_IO_FILE*) local_unnamed_addr

declare i32 @fclose(%_IO_FILE*) local_unnamed_addr

declare i32 @fprintf(%_IO_FILE*, i8*, ...) local_unnamed_addr

declare i32 @ftell(%_IO_FILE*) local_unnamed_addr

declare i64* @malloc(i32) local_unnamed_addr

declare i32 @fseek(%_IO_FILE*, i32, i32) local_unnamed_addr

declare %_IO_FILE* @fopen(i8*, i8*) local_unnamed_addr

declare void @perror(i8*) local_unnamed_addr

declare i32 @fwrite(i64*, i32, i32, %_IO_FILE*) local_unnamed_addr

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
!6 = !{i64 4324}
!7 = !{i64 4340}
!8 = !{i64 4356}
!9 = !{i64 4372}
!10 = !{i64 4388}
!11 = !{i64 4404}
!12 = !{i64 4420}
!13 = !{i64 4436}
!14 = !{i64 4452}
!15 = !{i64 4468}
!16 = !{i64 4484}
!17 = !{i64 4500}
!18 = !{i64 4543}
!19 = !{i64 4549}
!20 = !{i64 4600}
!21 = !{i64 4664}
!22 = !{i64 4676}
!23 = !{i64 4683}
!24 = !{i64 4686}
!25 = !{i64 4697}
!26 = !{i64 4699}
!27 = !{i64 4706}
!28 = !{i64 4711}
!29 = !{i64 4716}
!30 = !{i64 4724}
!31 = !{i64 4728}
!32 = !{i64 4740}
!33 = !{i64 4745}
!34 = !{i64 4757}
!35 = !{i64 4764}
!36 = !{i64 4768}
!37 = !{i64 4777}
!38 = !{i64 4802}
!39 = !{i64 4812}
!40 = !{i64 4821}
!41 = !{i64 4825}
!42 = !{i64 4841}
!43 = !{i64 4850}
!44 = !{i64 4855}
!45 = !{i64 4867}
!46 = !{i64 4877}
!47 = !{i64 4899}
!48 = !{i64 4911}
!49 = !{i64 4937}
!50 = !{i64 4949}
!51 = !{i64 4958}
!52 = !{i64 4963}
!53 = !{i64 4975}
!54 = !{i64 4985}
!55 = !{i64 5010}
!56 = !{i64 5022}
!57 = !{i64 5031}
!58 = !{i64 5034}
!59 = !{i64 5036}
!60 = !{i64 5042}
!61 = !{i64 5046}
!62 = !{i64 5049}
!63 = !{i64 5051}
!64 = !{i64 5057}
!65 = !{i64 5067}
!66 = !{i64 5076}
!67 = !{i64 5085}
!68 = !{i64 5094}
!69 = !{i64 5099}
!70 = !{i64 5423}
!71 = !{i64 5407}
!72 = !{i64 5103}
!73 = !{i64 5133}
!74 = !{i64 5143}
!75 = !{i64 5158}
!76 = !{i64 5168}
!77 = !{i64 5209}
!78 = !{i64 5215}
!79 = !{i64 5223}
!80 = !{i64 5233}
!81 = !{i64 5236}
!82 = !{i64 5242}
!83 = !{i64 5258}
!84 = !{i64 5261}
!85 = !{i64 5267}
!86 = !{i64 5283}
!87 = !{i64 5289}
!88 = !{i64 5298}
!89 = !{i64 5303}
!90 = !{i64 5318}
!91 = !{i64 5343}
!92 = !{i64 5371}
!93 = !{i64 5378}
!94 = !{i64 5391}
!95 = !{i64 5395}
!96 = !{i64 5413}
!97 = !{i64 5200}
!98 = !{i64 5459}
!99 = !{i64 5461}
!100 = !{i64 5468}
!101 = !{i64 5471}
!102 = !{i64 5477}
!103 = !{i64 5479}
!104 = !{i64 5494}
!105 = !{i64 5501}
!106 = !{i64 5506}
!107 = !{i64 5516}
!108 = !{i64 5450}
!109 = !{i64 5525}
!110 = !{i64 5537}
!111 = !{i64 5542}
!112 = !{i64 5548}
!113 = !{i64 5564}
