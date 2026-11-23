source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

%_IO_FILE = type { i32 }
%stat = type { i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32 }

@global_var_2008 = constant [18 x i8] c"Usage: %s <file>\0A\00"
@global_var_201a = constant [24 x i8] c"Error opening file: %s\0A\00"
@global_var_2032 = constant [29 x i8] c"Error getting file size: %s\0A\00"
@global_var_204f = constant [29 x i8] c"Error allocating buffer: %s\0A\00"
@global_var_206c = constant [24 x i8] c"Error reading file: %s\0A\00"
@global_var_2084 = constant i64 8030606726233325578
@global_var_2088 = constant [32 x i8] c"Error: Substring too long: %lu\0A\00"
@0 = external global i32
@global_var_4028 = local_unnamed_addr global i8 0
@global_var_4020 = local_unnamed_addr global %_IO_FILE* null
@global_var_400 = global i32 0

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

define void @function_1110(i64* %d) local_unnamed_addr {
dec_label_pc_1110:
  call void @__cxa_finalize(i64* %d), !insn.addr !6
  ret void, !insn.addr !6
}

define void @function_1120(i64* %ptr) local_unnamed_addr {
dec_label_pc_1120:
  call void @free(i64* %ptr), !insn.addr !7
  ret void, !insn.addr !7
}

define i32* @function_1130() local_unnamed_addr {
dec_label_pc_1130:
  %0 = call i32* @__errno_location(), !insn.addr !8
  ret i32* %0, !insn.addr !8
}

define i32 @function_1140(i8* %s) local_unnamed_addr {
dec_label_pc_1140:
  %0 = call i32 @puts(i8* %s), !insn.addr !9
  ret i32 %0, !insn.addr !9
}

define i32 @function_1150(i8* %s) local_unnamed_addr {
dec_label_pc_1150:
  %0 = call i32 @strlen(i8* %s), !insn.addr !10
  ret i32 %0, !insn.addr !10
}

define void @function_1160() local_unnamed_addr {
dec_label_pc_1160:
  call void @__stack_chk_fail(), !insn.addr !11
  ret void, !insn.addr !11
}

define i8* @function_1170(i8* %s, i32 %c) local_unnamed_addr {
dec_label_pc_1170:
  %0 = call i8* @strchr(i8* %s, i32 %c), !insn.addr !12
  ret i8* %0, !insn.addr !12
}

define i32 @function_1180(i32 %fd) local_unnamed_addr {
dec_label_pc_1180:
  %0 = call i32 @close(i32 %fd), !insn.addr !13
  ret i32 %0, !insn.addr !13
}

define i32 @function_1190(i32 %fd, i64* %buf, i32 %nbytes) local_unnamed_addr {
dec_label_pc_1190:
  %0 = call i32 @read(i32 %fd, i64* %buf, i32 %nbytes), !insn.addr !14
  ret i32 %0, !insn.addr !14
}

define i32 @function_11a0(%_IO_FILE* %stream, i8* %format, ...) local_unnamed_addr {
dec_label_pc_11a0:
  %0 = call i32 (%_IO_FILE*, i8*, ...) @fprintf(%_IO_FILE* %stream, i8* %format), !insn.addr !15
  ret i32 %0, !insn.addr !15
}

define i64* @function_11b0(i64* %dest, i64* %src, i32 %n) local_unnamed_addr {
dec_label_pc_11b0:
  %0 = call i64* @memcpy(i64* %dest, i64* %src, i32 %n), !insn.addr !16
  ret i64* %0, !insn.addr !16
}

define i64* @function_11c0(i32 %size) local_unnamed_addr {
dec_label_pc_11c0:
  %0 = call i64* @malloc(i32 %size), !insn.addr !17
  ret i64* %0, !insn.addr !17
}

define i32 @function_11d0(i8* %file, i32 %oflag, ...) local_unnamed_addr {
dec_label_pc_11d0:
  %0 = call i32 (i8*, i32, ...) @open(i8* %file, i32 %oflag), !insn.addr !18
  ret i32 %0, !insn.addr !18
}

define i8* @function_11e0(i32 %errnum) local_unnamed_addr {
dec_label_pc_11e0:
  %0 = call i8* @strerror(i32 %errnum), !insn.addr !19
  ret i8* %0, !insn.addr !19
}

define i32 @function_11f0(i32 %fd, %stat* %buf) local_unnamed_addr {
dec_label_pc_11f0:
  %0 = call i32 @fstat(i32 %fd, %stat* %buf), !insn.addr !20
  ret i32 %0, !insn.addr !20
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_1200:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !21
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !21
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !21
  %3 = call i32 @__libc_start_main(i64 4841, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !21
  %4 = call i64 @__asm_hlt(), !insn.addr !22
  unreachable, !insn.addr !22
}

define i64 @deregister_tm_clones() local_unnamed_addr {
dec_label_pc_1230:
  ret i64 16400, !insn.addr !23
}

define i64 @register_tm_clones() local_unnamed_addr {
dec_label_pc_1260:
  ret i64 0, !insn.addr !24
}

define i64 @__do_global_dtors_aux() local_unnamed_addr {
dec_label_pc_12a0:
  %0 = alloca i64
  %1 = load i64, i64* %0
  %2 = load i8, i8* @global_var_4028, align 1, !insn.addr !25
  %3 = icmp eq i8 %2, 0, !insn.addr !25
  %4 = icmp eq i1 %3, false, !insn.addr !26
  br i1 %4, label %dec_label_pc_12d8, label %dec_label_pc_12ad, !insn.addr !26

dec_label_pc_12ad:                                ; preds = %dec_label_pc_12a0
  %5 = load i64, i64* inttoptr (i64 16376 to i64*), align 8, !insn.addr !27
  %6 = icmp eq i64 %5, 0, !insn.addr !27
  br i1 %6, label %dec_label_pc_12c7, label %dec_label_pc_12bb, !insn.addr !28

dec_label_pc_12bb:                                ; preds = %dec_label_pc_12ad
  %7 = load i64, i64* inttoptr (i64 16392 to i64*), align 8, !insn.addr !29
  %8 = inttoptr i64 %7 to i64*, !insn.addr !30
  call void @__cxa_finalize(i64* %8), !insn.addr !30
  br label %dec_label_pc_12c7, !insn.addr !30

dec_label_pc_12c7:                                ; preds = %dec_label_pc_12bb, %dec_label_pc_12ad
  %9 = call i64 @deregister_tm_clones(), !insn.addr !31
  store i8 1, i8* @global_var_4028, align 1, !insn.addr !32
  ret i64 %9, !insn.addr !33

dec_label_pc_12d8:                                ; preds = %dec_label_pc_12a0
  ret i64 %1, !insn.addr !34

; uselistorder directives
  uselistorder i8* @global_var_4028, { 1, 0 }
}

define i64 @frame_dummy() local_unnamed_addr {
dec_label_pc_12e0:
  %0 = call i64 @register_tm_clones(), !insn.addr !35
  ret i64 %0, !insn.addr !35
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_12e9:
  %0 = alloca i32
  %rax.1.reg2mem = alloca i64, !insn.addr !36
  %rax.0.reg2mem = alloca i64, !insn.addr !36
  %stack_var_-208.0.reg2mem = alloca i64, !insn.addr !36
  %storemerge.in7.reg2mem = alloca i64, !insn.addr !36
  %storemerge9.reg2mem = alloca i8*, !insn.addr !36
  %1 = load i32, i32* %0
  %stack_var_-168 = alloca i64, align 8
  %2 = trunc i64 %argc to i32, !insn.addr !37
  %3 = call i64 @__readfsqword(i64 40), !insn.addr !38
  %4 = icmp eq i32 %2, 2, !insn.addr !39
  br i1 %4, label %dec_label_pc_134f, label %dec_label_pc_131d, !insn.addr !40

dec_label_pc_131d:                                ; preds = %dec_label_pc_12e9
  %5 = load %_IO_FILE*, %_IO_FILE** @global_var_4020, align 8, !insn.addr !41
  %6 = call i32 (%_IO_FILE*, i8*, ...) @fprintf(%_IO_FILE* %5, i8* getelementptr inbounds ([18 x i8], [18 x i8]* @global_var_2008, i64 0, i64 0), i8** %argv), !insn.addr !42
  store i64 1, i64* %rax.0.reg2mem, !insn.addr !43
  br label %dec_label_pc_16ed, !insn.addr !43

dec_label_pc_134f:                                ; preds = %dec_label_pc_12e9
  %7 = ptrtoint i8** %argv to i64, !insn.addr !44
  %8 = add i64 %7, 8, !insn.addr !45
  %9 = inttoptr i64 %8 to i64*, !insn.addr !46
  %10 = load i64, i64* %9, align 8, !insn.addr !46
  %11 = inttoptr i64 %10 to i8*, !insn.addr !47
  %12 = call i32 (i8*, i32, ...) @open(i8* %11, i32 0), !insn.addr !47
  %13 = icmp eq i32 %12, -1, !insn.addr !48
  %14 = icmp eq i1 %13, false, !insn.addr !49
  br i1 %14, label %dec_label_pc_13b7, label %dec_label_pc_137e, !insn.addr !49

dec_label_pc_137e:                                ; preds = %dec_label_pc_134f
  %15 = call i32* @__errno_location(), !insn.addr !50
  %16 = load i32, i32* %15, align 4, !insn.addr !51
  %17 = call i8* @strerror(i32 %16), !insn.addr !52
  %18 = load %_IO_FILE*, %_IO_FILE** @global_var_4020, align 8, !insn.addr !53
  %19 = call i32 (%_IO_FILE*, i8*, ...) @fprintf(%_IO_FILE* %18, i8* getelementptr inbounds ([24 x i8], [24 x i8]* @global_var_201a, i64 0, i64 0), i8* %17), !insn.addr !54
  store i64 1, i64* %rax.0.reg2mem, !insn.addr !55
  br label %dec_label_pc_16ed, !insn.addr !55

dec_label_pc_13b7:                                ; preds = %dec_label_pc_134f
  %20 = bitcast i64* %stack_var_-168 to %stat*, !insn.addr !56
  %21 = call i32 @fstat(i32 %12, %stat* nonnull %20), !insn.addr !56
  %22 = icmp eq i32 %21, -1, !insn.addr !57
  %23 = icmp eq i1 %22, false, !insn.addr !58
  br i1 %23, label %dec_label_pc_1419, label %dec_label_pc_13d3, !insn.addr !58

dec_label_pc_13d3:                                ; preds = %dec_label_pc_13b7
  %24 = call i32* @__errno_location(), !insn.addr !59
  %25 = load i32, i32* %24, align 4, !insn.addr !60
  %26 = call i8* @strerror(i32 %25), !insn.addr !61
  %27 = load %_IO_FILE*, %_IO_FILE** @global_var_4020, align 8, !insn.addr !62
  %28 = call i32 (%_IO_FILE*, i8*, ...) @fprintf(%_IO_FILE* %27, i8* getelementptr inbounds ([29 x i8], [29 x i8]* @global_var_2032, i64 0, i64 0), i8* %26), !insn.addr !63
  %29 = call i32 @close(i32 %12), !insn.addr !64
  store i64 1, i64* %rax.0.reg2mem, !insn.addr !65
  br label %dec_label_pc_16ed, !insn.addr !65

dec_label_pc_1419:                                ; preds = %dec_label_pc_13b7
  %30 = add i32 %1, 3, !insn.addr !66
  %31 = call i64* @malloc(i32 %30), !insn.addr !67
  %32 = icmp eq i64* %31, null, !insn.addr !68
  %33 = icmp eq i1 %32, false, !insn.addr !69
  br i1 %33, label %dec_label_pc_1480, label %dec_label_pc_143a, !insn.addr !69

dec_label_pc_143a:                                ; preds = %dec_label_pc_1419
  %34 = call i32* @__errno_location(), !insn.addr !70
  %35 = load i32, i32* %34, align 4, !insn.addr !71
  %36 = call i8* @strerror(i32 %35), !insn.addr !72
  %37 = load %_IO_FILE*, %_IO_FILE** @global_var_4020, align 8, !insn.addr !73
  %38 = call i32 (%_IO_FILE*, i8*, ...) @fprintf(%_IO_FILE* %37, i8* getelementptr inbounds ([29 x i8], [29 x i8]* @global_var_204f, i64 0, i64 0), i8* %36), !insn.addr !74
  %39 = call i32 @close(i32 %12), !insn.addr !75
  store i64 1, i64* %rax.0.reg2mem, !insn.addr !76
  br label %dec_label_pc_16ed, !insn.addr !76

dec_label_pc_1480:                                ; preds = %dec_label_pc_1419
  %40 = call i32 @read(i32 %12, i64* %31, i32 %1), !insn.addr !77
  %41 = icmp eq i32 %40, -1, !insn.addr !78
  %42 = icmp eq i1 %41, false, !insn.addr !79
  br i1 %42, label %dec_label_pc_1504, label %dec_label_pc_14af, !insn.addr !79

dec_label_pc_14af:                                ; preds = %dec_label_pc_1480
  %43 = call i32* @__errno_location(), !insn.addr !80
  %44 = load i32, i32* %43, align 4, !insn.addr !81
  %45 = call i8* @strerror(i32 %44), !insn.addr !82
  %46 = load %_IO_FILE*, %_IO_FILE** @global_var_4020, align 8, !insn.addr !83
  %47 = call i32 (%_IO_FILE*, i8*, ...) @fprintf(%_IO_FILE* %46, i8* getelementptr inbounds ([24 x i8], [24 x i8]* @global_var_206c, i64 0, i64 0), i8* %45), !insn.addr !84
  call void @free(i64* %31), !insn.addr !85
  %48 = call i32 @close(i32 %12), !insn.addr !86
  store i64 1, i64* %rax.0.reg2mem, !insn.addr !87
  br label %dec_label_pc_16ed, !insn.addr !87

dec_label_pc_1504:                                ; preds = %dec_label_pc_1480
  %49 = ptrtoint i64* %31 to i64, !insn.addr !67
  %50 = sext i32 %40 to i64, !insn.addr !77
  %51 = call i32 @close(i32 %12), !insn.addr !88
  %52 = add i64 %50, %49, !insn.addr !89
  %53 = inttoptr i64 %52 to i64*, !insn.addr !90
  %54 = call i64* @memcpy(i64* %53, i64* nonnull @global_var_2084, i32 3), !insn.addr !90
  %55 = call i64* @malloc(i32 ptrtoint (i32* @global_var_400 to i32)), !insn.addr !91
  %56 = icmp eq i64* %55, null, !insn.addr !92
  %57 = icmp eq i1 %56, false, !insn.addr !93
  br i1 %57, label %dec_label_pc_16b8.preheader, label %dec_label_pc_1554, !insn.addr !93

dec_label_pc_16b8.preheader:                      ; preds = %dec_label_pc_1504
  %storemerge6 = bitcast i64* %31 to i8*
  %58 = load i8, i8* %storemerge6, align 1, !insn.addr !94
  %59 = icmp eq i8 %58, 0, !insn.addr !95
  %60 = icmp eq i1 %59, false, !insn.addr !96
  br i1 %60, label %dec_label_pc_15af.lr.ph, label %dec_label_pc_16ca, !insn.addr !96

dec_label_pc_15af.lr.ph:                          ; preds = %dec_label_pc_16b8.preheader
  %61 = bitcast i64* %55 to i8*
  %62 = ptrtoint i64* %55 to i64
  store i8* %storemerge6, i8** %storemerge9.reg2mem
  store i64 %49, i64* %storemerge.in7.reg2mem
  br label %dec_label_pc_15af

dec_label_pc_1554:                                ; preds = %dec_label_pc_1504
  %63 = call i32* @__errno_location(), !insn.addr !97
  %64 = load i32, i32* %63, align 4, !insn.addr !98
  %65 = call i8* @strerror(i32 %64), !insn.addr !99
  %66 = load %_IO_FILE*, %_IO_FILE** @global_var_4020, align 8, !insn.addr !100
  %67 = call i32 (%_IO_FILE*, i8*, ...) @fprintf(%_IO_FILE* %66, i8* getelementptr inbounds ([29 x i8], [29 x i8]* @global_var_204f, i64 0, i64 0), i8* %65), !insn.addr !101
  call void @free(i64* %31), !insn.addr !102
  store i64 1, i64* %rax.0.reg2mem, !insn.addr !103
  br label %dec_label_pc_16ed, !insn.addr !103

dec_label_pc_15af:                                ; preds = %dec_label_pc_15af.lr.ph, %dec_label_pc_1663
  %storemerge.in7.reload = load i64, i64* %storemerge.in7.reg2mem
  %storemerge9.reload = load i8*, i8** %storemerge9.reg2mem
  %68 = call i8* @strchr(i8* %storemerge9.reload, i32 10), !insn.addr !104
  %69 = ptrtoint i8* %68 to i64, !insn.addr !104
  %70 = icmp eq i8* %68, null, !insn.addr !105
  %71 = icmp eq i1 %70, false, !insn.addr !106
  store i64 %69, i64* %stack_var_-208.0.reg2mem, !insn.addr !106
  br i1 %71, label %dec_label_pc_15f4, label %dec_label_pc_15d4, !insn.addr !106

dec_label_pc_15d4:                                ; preds = %dec_label_pc_15af
  %72 = call i32 @strlen(i8* %storemerge9.reload), !insn.addr !107
  %73 = sext i32 %72 to i64, !insn.addr !107
  %74 = add i64 %storemerge.in7.reload, %73, !insn.addr !108
  store i64 %74, i64* %stack_var_-208.0.reg2mem, !insn.addr !109
  br label %dec_label_pc_15f4, !insn.addr !109

dec_label_pc_15f4:                                ; preds = %dec_label_pc_15d4, %dec_label_pc_15af
  %stack_var_-208.0.reload = load i64, i64* %stack_var_-208.0.reg2mem
  %75 = sub i64 %stack_var_-208.0.reload, %storemerge.in7.reload, !insn.addr !110
  %76 = icmp ugt i64 %75, ptrtoint (i32* @global_var_400 to i64)
  %77 = trunc i64 %75 to i32
  br i1 %76, label %dec_label_pc_1616, label %dec_label_pc_1663, !insn.addr !111

dec_label_pc_1616:                                ; preds = %dec_label_pc_15f4
  %78 = load %_IO_FILE*, %_IO_FILE** @global_var_4020, align 8, !insn.addr !112
  %79 = call i32 (%_IO_FILE*, i8*, ...) @fprintf(%_IO_FILE* %78, i8* getelementptr inbounds ([32 x i8], [32 x i8]* @global_var_2088, i64 0, i64 0), i32 %77), !insn.addr !113
  call void @free(i64* %31), !insn.addr !114
  call void @free(i64* %55), !insn.addr !115
  store i64 1, i64* %rax.0.reg2mem, !insn.addr !116
  br label %dec_label_pc_16ed, !insn.addr !116

dec_label_pc_1663:                                ; preds = %dec_label_pc_15f4
  %80 = inttoptr i64 %storemerge.in7.reload to i64*
  %81 = call i64* @memcpy(i64* %55, i64* %80, i32 %77), !insn.addr !117
  %sext = mul i64 %75, 4294967296
  %82 = ashr exact i64 %sext, 32, !insn.addr !118
  %83 = add i64 %82, %62, !insn.addr !119
  %84 = inttoptr i64 %83 to i8*, !insn.addr !120
  store i8 0, i8* %84, align 1, !insn.addr !120
  %85 = call i32 @puts(i8* %61), !insn.addr !121
  %86 = add i64 %stack_var_-208.0.reload, 1, !insn.addr !122
  %storemerge = inttoptr i64 %86 to i8*
  %87 = load i8, i8* %storemerge, align 1, !insn.addr !94
  %88 = icmp eq i8 %87, 0, !insn.addr !95
  %89 = icmp eq i1 %88, false, !insn.addr !96
  store i8* %storemerge, i8** %storemerge9.reg2mem, !insn.addr !96
  store i64 %86, i64* %storemerge.in7.reg2mem, !insn.addr !96
  br i1 %89, label %dec_label_pc_15af, label %dec_label_pc_16ca, !insn.addr !96

dec_label_pc_16ca:                                ; preds = %dec_label_pc_1663, %dec_label_pc_16b8.preheader
  call void @free(i64* %31), !insn.addr !123
  call void @free(i64* %55), !insn.addr !124
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !125
  br label %dec_label_pc_16ed, !insn.addr !125

dec_label_pc_16ed:                                ; preds = %dec_label_pc_1616, %dec_label_pc_16ca, %dec_label_pc_1554, %dec_label_pc_14af, %dec_label_pc_143a, %dec_label_pc_13d3, %dec_label_pc_137e, %dec_label_pc_131d
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  %90 = call i64 @__readfsqword(i64 40), !insn.addr !126
  %91 = icmp eq i64 %3, %90, !insn.addr !126
  store i64 %rax.0.reload, i64* %rax.1.reg2mem, !insn.addr !127
  br i1 %91, label %dec_label_pc_1701, label %dec_label_pc_16fc, !insn.addr !127

dec_label_pc_16fc:                                ; preds = %dec_label_pc_16ed
  call void @__stack_chk_fail(), !insn.addr !128
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.1.reg2mem, !insn.addr !128
  br label %dec_label_pc_1701, !insn.addr !128

dec_label_pc_1701:                                ; preds = %dec_label_pc_16fc, %dec_label_pc_16ed
  %rax.1.reload = load i64, i64* %rax.1.reg2mem
  ret i64 %rax.1.reload, !insn.addr !129

; uselistorder directives
  uselistorder i64 %stack_var_-208.0.reload, { 1, 0 }
  uselistorder i64 %storemerge.in7.reload, { 1, 0, 2 }
  uselistorder i64* %55, { 3, 2, 0, 1, 5, 4 }
  uselistorder i32 %40, { 1, 0 }
  uselistorder i64* %31, { 2, 1, 3, 0, 7, 4, 5, 6 }
  uselistorder i32 %12, { 3, 2, 4, 1, 0, 5, 6 }
  uselistorder i32 %1, { 1, 0 }
  uselistorder i8** %storemerge9.reg2mem, { 1, 0, 2 }
  uselistorder i64* %storemerge.in7.reg2mem, { 1, 0, 2 }
  uselistorder i64* %rax.0.reg2mem, { 0, 7, 8, 6, 5, 4, 3, 2, 1 }
  uselistorder i8 0, { 3, 2, 0, 4, 1 }
  uselistorder i32* @global_var_400, { 1, 0 }
  uselistorder i64* (i64*, i64*, i32)* @memcpy, { 1, 0, 2 }
  uselistorder void (i64*)* @free, { 3, 2, 5, 4, 1, 0, 6 }
  uselistorder i64* (i32)* @malloc, { 1, 0, 2 }
  uselistorder i32 3, { 1, 0 }
  uselistorder i32 (i32)* @close, { 3, 2, 1, 0, 4 }
  uselistorder i8* (i32)* @strerror, { 4, 3, 2, 1, 0, 5 }
  uselistorder i32* ()* @__errno_location, { 4, 0, 1, 2, 3, 5 }
  uselistorder i1 false, { 2, 1, 0, 3, 4, 5, 6, 7, 8 }
  uselistorder i64 1, { 7, 6, 5, 4, 3, 2, 1, 0 }
  uselistorder i32 (%_IO_FILE*, i8*, ...)* @fprintf, { 6, 5, 4, 3, 2, 1, 0, 7 }
  uselistorder i64 0, { 0, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 2, 1, 16 }
  uselistorder %_IO_FILE** @global_var_4020, { 6, 5, 4, 3, 2, 1, 0 }
  uselistorder i8** %argv, { 1, 0 }
  uselistorder label %dec_label_pc_16ed, { 1, 0, 2, 3, 4, 5, 6, 7 }
  uselistorder label %dec_label_pc_15af, { 1, 0 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_1704:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !130

; uselistorder directives
  uselistorder i32 1, { 1, 9, 7, 6, 5, 4, 3, 2, 0, 10, 8 }
}

declare void @free(i64*) local_unnamed_addr

declare i32* @__errno_location() local_unnamed_addr

declare i32 @puts(i8*) local_unnamed_addr

declare i32 @strlen(i8*) local_unnamed_addr

declare void @__stack_chk_fail() local_unnamed_addr

declare i8* @strchr(i8*, i32) local_unnamed_addr

declare i32 @close(i32) local_unnamed_addr

declare i32 @read(i32, i64*, i32) local_unnamed_addr

declare i32 @fprintf(%_IO_FILE*, i8*, ...) local_unnamed_addr

declare i64* @memcpy(i64*, i64*, i32) local_unnamed_addr

declare i64* @malloc(i32) local_unnamed_addr

declare i32 @open(i8*, i32, ...) local_unnamed_addr

declare i8* @strerror(i32) local_unnamed_addr

declare i32 @fstat(i32, %stat*) local_unnamed_addr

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
!6 = !{i64 4372}
!7 = !{i64 4388}
!8 = !{i64 4404}
!9 = !{i64 4420}
!10 = !{i64 4436}
!11 = !{i64 4452}
!12 = !{i64 4468}
!13 = !{i64 4484}
!14 = !{i64 4500}
!15 = !{i64 4516}
!16 = !{i64 4532}
!17 = !{i64 4548}
!18 = !{i64 4564}
!19 = !{i64 4580}
!20 = !{i64 4596}
!21 = !{i64 4639}
!22 = !{i64 4645}
!23 = !{i64 4696}
!24 = !{i64 4760}
!25 = !{i64 4772}
!26 = !{i64 4779}
!27 = !{i64 4782}
!28 = !{i64 4793}
!29 = !{i64 4795}
!30 = !{i64 4802}
!31 = !{i64 4807}
!32 = !{i64 4812}
!33 = !{i64 4820}
!34 = !{i64 4824}
!35 = !{i64 4836}
!36 = !{i64 4841}
!37 = !{i64 4856}
!38 = !{i64 4869}
!39 = !{i64 4884}
!40 = !{i64 4891}
!41 = !{i64 4903}
!42 = !{i64 4928}
!43 = !{i64 4938}
!44 = !{i64 4943}
!45 = !{i64 4950}
!46 = !{i64 4954}
!47 = !{i64 4970}
!48 = !{i64 4981}
!49 = !{i64 4988}
!50 = !{i64 4990}
!51 = !{i64 4995}
!52 = !{i64 4999}
!53 = !{i64 5007}
!54 = !{i64 5032}
!55 = !{i64 5042}
!56 = !{i64 5065}
!57 = !{i64 5070}
!58 = !{i64 5073}
!59 = !{i64 5075}
!60 = !{i64 5080}
!61 = !{i64 5084}
!62 = !{i64 5092}
!63 = !{i64 5117}
!64 = !{i64 5130}
!65 = !{i64 5140}
!66 = !{i64 5149}
!67 = !{i64 5156}
!68 = !{i64 5168}
!69 = !{i64 5176}
!70 = !{i64 5178}
!71 = !{i64 5183}
!72 = !{i64 5187}
!73 = !{i64 5195}
!74 = !{i64 5220}
!75 = !{i64 5233}
!76 = !{i64 5243}
!77 = !{i64 5273}
!78 = !{i64 5285}
!79 = !{i64 5293}
!80 = !{i64 5295}
!81 = !{i64 5300}
!82 = !{i64 5304}
!83 = !{i64 5312}
!84 = !{i64 5337}
!85 = !{i64 5352}
!86 = !{i64 5365}
!87 = !{i64 5375}
!88 = !{i64 5388}
!89 = !{i64 5407}
!90 = !{i64 5428}
!91 = !{i64 5438}
!92 = !{i64 5450}
!93 = !{i64 5458}
!94 = !{i64 5823}
!95 = !{i64 5826}
!96 = !{i64 5828}
!97 = !{i64 5460}
!98 = !{i64 5465}
!99 = !{i64 5469}
!100 = !{i64 5477}
!101 = !{i64 5502}
!102 = !{i64 5517}
!103 = !{i64 5527}
!104 = !{i64 5566}
!105 = !{i64 5578}
!106 = !{i64 5586}
!107 = !{i64 5598}
!108 = !{i64 5610}
!109 = !{i64 5613}
!110 = !{i64 5627}
!111 = !{i64 5652}
!112 = !{i64 5654}
!113 = !{i64 5686}
!114 = !{i64 5701}
!115 = !{i64 5716}
!116 = !{i64 5726}
!117 = !{i64 5758}
!118 = !{i64 5770}
!119 = !{i64 5777}
!120 = !{i64 5780}
!121 = !{i64 5793}
!122 = !{i64 5805}
!123 = !{i64 5844}
!124 = !{i64 5859}
!125 = !{i64 5864}
!126 = !{i64 5873}
!127 = !{i64 5882}
!128 = !{i64 5884}
!129 = !{i64 5890}
!130 = !{i64 5904}
