source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

%_IO_FILE = type { i32 }

@global_var_4010 = global i64 0
@global_var_480 = local_unnamed_addr global i64 77309411341
@global_var_2008 = constant [3 x i8] c"rb\00"
@global_var_200b = constant [3 x i8] c"wb\00"
@global_var_2010 = constant [35 x i8] c"Error: invalid input/output files.\00"
@global_var_2038 = constant [33 x i8] c"Error: memory allocation failed.\00"
@global_var_2059 = constant [24 x i8] c"Compression successful!\00"
@global_var_2071 = constant [27 x i8] c"Enter name of input file: \00"
@global_var_208c = constant [3 x i8] c"%s\00"
@global_var_208f = constant [28 x i8] c"Enter name of output file: \00"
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

define i32 @function_11d0(i64* %ptr, i32 %size, i32 %n, %_IO_FILE* %s) local_unnamed_addr {
dec_label_pc_11d0:
  %0 = call i32 @fwrite(i64* %ptr, i32 %size, i32 %n, %_IO_FILE* %s), !insn.addr !19
  ret i32 %0, !insn.addr !19
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_11e0:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !20
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !20
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !20
  %3 = call i32 @__libc_start_main(i64 6199, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !20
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

define i64 @compress(i64* %arg1, i64* %arg2) local_unnamed_addr {
dec_label_pc_12c9:
  %rax.0.reg2mem = alloca i64, !insn.addr !35
  %stack_var_-1116.217.reg2mem = alloca i32, !insn.addr !35
  %indvars.iv.reg2mem = alloca i64, !insn.addr !35
  %.reg2mem48 = alloca i32, !insn.addr !35
  %stack_var_-1116.1.lcssa.reg2mem = alloca i32, !insn.addr !35
  %stack_var_-1116.0.reg2mem = alloca i32, !insn.addr !35
  %stack_var_-1116.114.reg2mem = alloca i32, !insn.addr !35
  %storemerge515.reg2mem = alloca i32, !insn.addr !35
  %stack_var_-1108.0.reg2mem = alloca i32, !insn.addr !35
  %storemerge612.reg2mem = alloca i32, !insn.addr !35
  %.reg2mem46 = alloca i64, !insn.addr !35
  %.reg2mem44 = alloca i32, !insn.addr !35
  %storemerge720.reg2mem = alloca i32, !insn.addr !35
  %.reg2mem42 = alloca i64, !insn.addr !35
  %stack_var_-1128.0.reg2mem = alloca i32, !insn.addr !35
  %stack_var_-1128.121.reg2mem = alloca i32, !insn.addr !35
  %storemerge822.reg2mem = alloca i32, !insn.addr !35
  %indvars.iv27.reg2mem = alloca i64, !insn.addr !35
  %.reg2mem40 = alloca i32, !insn.addr !35
  %indvars.iv30.reg2mem = alloca i64, !insn.addr !35
  %.reg2mem = alloca i32, !insn.addr !35
  %indvars.iv33.reg2mem = alloca i64, !insn.addr !35
  %stack_var_-1141 = alloca i32, align 4
  %stack_var_-1140 = alloca i32, align 4
  %stack_var_-1048 = alloca i64, align 8
  %stack_var_-8 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !36
  %1 = bitcast i64* %arg1 to i8*, !insn.addr !37
  %2 = call %_IO_FILE* @fopen(i8* %1, i8* getelementptr inbounds ([3 x i8], [3 x i8]* @global_var_2008, i64 0, i64 0)), !insn.addr !37
  %3 = bitcast i64* %arg2 to i8*, !insn.addr !38
  %4 = call %_IO_FILE* @fopen(i8* %3, i8* getelementptr inbounds ([3 x i8], [3 x i8]* @global_var_200b, i64 0, i64 0)), !insn.addr !38
  %5 = icmp ne %_IO_FILE* %2, null, !insn.addr !39
  %6 = icmp eq %_IO_FILE* %4, null, !insn.addr !40
  %7 = icmp eq i1 %6, false, !insn.addr !41
  %or.cond = icmp eq i1 %5, %7
  br i1 %or.cond, label %dec_label_pc_135d, label %dec_label_pc_1349, !insn.addr !42

dec_label_pc_1349:                                ; preds = %dec_label_pc_12c9
  %8 = call i32 @puts(i8* getelementptr inbounds ([35 x i8], [35 x i8]* @global_var_2010, i64 0, i64 0)), !insn.addr !43
  br label %dec_label_pc_1821, !insn.addr !44

dec_label_pc_135d:                                ; preds = %dec_label_pc_12c9
  %9 = call i32 @fseek(%_IO_FILE* nonnull %2, i32 0, i32 2), !insn.addr !45
  %10 = call i32 @ftell(%_IO_FILE* nonnull %2), !insn.addr !46
  call void @rewind(%_IO_FILE* nonnull %2), !insn.addr !47
  %11 = add i32 %10, 1, !insn.addr !48
  %12 = call i64* @malloc(i32 %11), !insn.addr !49
  %13 = icmp eq i64* %12, null, !insn.addr !50
  %14 = icmp eq i1 %13, false, !insn.addr !51
  br i1 %14, label %dec_label_pc_13f0, label %dec_label_pc_13be, !insn.addr !51

dec_label_pc_13be:                                ; preds = %dec_label_pc_135d
  %15 = call i32 @puts(i8* getelementptr inbounds ([33 x i8], [33 x i8]* @global_var_2038, i64 0, i64 0)), !insn.addr !52
  %16 = call i32 @fclose(%_IO_FILE* nonnull %2), !insn.addr !53
  %17 = call i32 @fclose(%_IO_FILE* %4), !insn.addr !54
  br label %dec_label_pc_1821, !insn.addr !55

dec_label_pc_13f0:                                ; preds = %dec_label_pc_135d
  %18 = ptrtoint i64* %stack_var_-8 to i64, !insn.addr !56
  %19 = ptrtoint i64* %12 to i64, !insn.addr !49
  %20 = call i32 @fread(i64* %12, i32 1, i32 %10, %_IO_FILE* nonnull %2), !insn.addr !57
  %21 = sext i32 %10 to i64, !insn.addr !58
  %22 = add i64 %19, %21, !insn.addr !59
  %23 = inttoptr i64 %22 to i8*, !insn.addr !60
  store i8 0, i8* %23, align 1, !insn.addr !60
  %24 = bitcast i64* %stack_var_-1048 to i8*, !insn.addr !61
  call void @__asm_rep_stosq_memset(i8* nonnull %24, i64 0, i64 128), !insn.addr !61
  %25 = icmp sgt i32 %10, 0
  %26 = add i64 %18, -1040
  br i1 %25, label %dec_label_pc_144d.preheader, label %dec_label_pc_1491, !insn.addr !62

dec_label_pc_144d.preheader:                      ; preds = %dec_label_pc_13f0
  %wide.trip.count35 = zext i32 %10 to i64
  store i64 0, i64* %indvars.iv33.reg2mem
  br label %dec_label_pc_144d

dec_label_pc_144d:                                ; preds = %dec_label_pc_144d.preheader, %dec_label_pc_144d
  %indvars.iv33.reload = load i64, i64* %indvars.iv33.reg2mem
  %27 = add i64 %indvars.iv33.reload, %19, !insn.addr !63
  %28 = inttoptr i64 %27 to i8*, !insn.addr !64
  %29 = load i8, i8* %28, align 1, !insn.addr !64
  %30 = sext i8 %29 to i64, !insn.addr !65
  %31 = mul i64 %30, 4, !insn.addr !66
  %32 = add i64 %31, %26, !insn.addr !66
  %33 = inttoptr i64 %32 to i32*, !insn.addr !66
  %34 = load i32, i32* %33, align 4, !insn.addr !66
  %35 = add i32 %34, 1, !insn.addr !67
  store i32 %35, i32* %33, align 4, !insn.addr !68
  %indvars.iv.next34 = add nuw nsw i64 %indvars.iv33.reload, 1
  %exitcond36 = icmp eq i64 %indvars.iv.next34, %wide.trip.count35
  store i64 %indvars.iv.next34, i64* %indvars.iv33.reg2mem, !insn.addr !62
  br i1 %exitcond36, label %dec_label_pc_1491, label %dec_label_pc_144d, !insn.addr !62

dec_label_pc_1491:                                ; preds = %dec_label_pc_144d, %dec_label_pc_13f0
  store i32 0, i32* %stack_var_-1140, align 4, !insn.addr !69
  store i32 0, i32* %.reg2mem
  store i64 0, i64* %indvars.iv30.reg2mem
  br label %dec_label_pc_14a7

dec_label_pc_14a7:                                ; preds = %dec_label_pc_14c9, %dec_label_pc_1491
  %indvars.iv30.reload = load i64, i64* %indvars.iv30.reg2mem
  %.reload = load i32, i32* %.reg2mem, !insn.addr !70
  %36 = mul i64 %indvars.iv30.reload, 4, !insn.addr !71
  %37 = add i64 %36, %26, !insn.addr !71
  %38 = inttoptr i64 %37 to i32*, !insn.addr !71
  %39 = load i32, i32* %38, align 4, !insn.addr !71
  %40 = icmp slt i32 %39, 1
  store i32 %.reload, i32* %.reg2mem40, !insn.addr !72
  br i1 %40, label %dec_label_pc_14c9, label %dec_label_pc_14ba, !insn.addr !72

dec_label_pc_14ba:                                ; preds = %dec_label_pc_14a7
  %41 = add i32 %.reload, 1, !insn.addr !73
  store i32 %41, i32* %stack_var_-1140, align 4, !insn.addr !74
  store i32 %41, i32* %.reg2mem40, !insn.addr !74
  br label %dec_label_pc_14c9, !insn.addr !74

dec_label_pc_14c9:                                ; preds = %dec_label_pc_14ba, %dec_label_pc_14a7
  %.reload41 = load i32, i32* %.reg2mem40, !insn.addr !75
  %indvars.iv.next31 = add nuw nsw i64 %indvars.iv30.reload, 1
  %exitcond32 = icmp eq i64 %indvars.iv.next31, 256
  store i32 %.reload41, i32* %.reg2mem, !insn.addr !76
  store i64 %indvars.iv.next31, i64* %indvars.iv30.reg2mem, !insn.addr !76
  br i1 %exitcond32, label %dec_label_pc_14dc, label %dec_label_pc_14a7, !insn.addr !76

dec_label_pc_14dc:                                ; preds = %dec_label_pc_14c9
  %42 = call i64* @malloc(i32 %.reload41), !insn.addr !77
  %43 = ptrtoint i64* %42 to i64, !insn.addr !77
  %44 = mul i32 %.reload41, 4, !insn.addr !78
  %45 = call i64* @malloc(i32 %44), !insn.addr !79
  %46 = ptrtoint i64* %45 to i64, !insn.addr !79
  store i64 0, i64* %indvars.iv27.reg2mem
  store i32 0, i32* %storemerge822.reg2mem
  store i32 0, i32* %stack_var_-1128.121.reg2mem
  br label %dec_label_pc_1524

dec_label_pc_1524:                                ; preds = %dec_label_pc_1584, %dec_label_pc_14dc
  %stack_var_-1128.121.reload = load i32, i32* %stack_var_-1128.121.reg2mem
  %storemerge822.reload = load i32, i32* %storemerge822.reg2mem
  %indvars.iv27.reload = load i64, i64* %indvars.iv27.reg2mem
  %47 = mul i64 %indvars.iv27.reload, 4, !insn.addr !80
  %48 = add i64 %47, %26, !insn.addr !80
  %49 = inttoptr i64 %48 to i32*, !insn.addr !80
  %50 = load i32, i32* %49, align 4, !insn.addr !80
  %51 = icmp slt i32 %50, 1
  store i32 %stack_var_-1128.121.reload, i32* %stack_var_-1128.0.reg2mem, !insn.addr !81
  br i1 %51, label %dec_label_pc_1584, label %dec_label_pc_1537, !insn.addr !81

dec_label_pc_1537:                                ; preds = %dec_label_pc_1524
  %52 = sext i32 %stack_var_-1128.121.reload to i64, !insn.addr !82
  %53 = add i64 %52, %43, !insn.addr !83
  %54 = trunc i32 %storemerge822.reload to i8, !insn.addr !84
  %55 = inttoptr i64 %53 to i8*, !insn.addr !84
  store i8 %54, i8* %55, align 1, !insn.addr !84
  %56 = mul i64 %52, 4, !insn.addr !85
  %57 = add i64 %56, %46, !insn.addr !86
  %58 = load i32, i32* %49, align 4, !insn.addr !87
  %59 = inttoptr i64 %57 to i32*, !insn.addr !88
  store i32 %58, i32* %59, align 4, !insn.addr !88
  %60 = add i32 %stack_var_-1128.121.reload, 1, !insn.addr !89
  store i32 %60, i32* %stack_var_-1128.0.reg2mem, !insn.addr !89
  br label %dec_label_pc_1584, !insn.addr !89

dec_label_pc_1584:                                ; preds = %dec_label_pc_1537, %dec_label_pc_1524
  %stack_var_-1128.0.reload = load i32, i32* %stack_var_-1128.0.reg2mem
  %indvars.iv.next28 = add nuw nsw i64 %indvars.iv27.reload, 1
  %61 = add nuw nsw i32 %storemerge822.reload, 1, !insn.addr !90
  %exitcond29 = icmp eq i64 %indvars.iv.next28, 256
  store i64 %indvars.iv.next28, i64* %indvars.iv27.reg2mem, !insn.addr !91
  store i32 %61, i32* %storemerge822.reg2mem, !insn.addr !91
  store i32 %stack_var_-1128.0.reload, i32* %stack_var_-1128.121.reg2mem, !insn.addr !91
  br i1 %exitcond29, label %dec_label_pc_1597, label %dec_label_pc_1524, !insn.addr !91

dec_label_pc_1597:                                ; preds = %dec_label_pc_1584
  %62 = bitcast i32* %stack_var_-1140 to i64*, !insn.addr !92
  %63 = call i32 @fwrite(i64* nonnull %62, i32 4, i32 1, %_IO_FILE* %4), !insn.addr !92
  %64 = load i32, i32* %stack_var_-1140, align 4, !insn.addr !93
  %65 = icmp eq i32 %64, 0, !insn.addr !94
  store i64 0, i64* %.reg2mem42, !insn.addr !94
  store i32 0, i32* %storemerge720.reg2mem, !insn.addr !94
  store i32 0, i32* %.reg2mem44, !insn.addr !94
  br i1 %65, label %dec_label_pc_163c, label %dec_label_pc_15c6, !insn.addr !94

dec_label_pc_15c6:                                ; preds = %dec_label_pc_1597, %dec_label_pc_15c6
  %storemerge720.reload = load i32, i32* %storemerge720.reg2mem
  %.reload43 = load i64, i64* %.reg2mem42
  %66 = add i64 %.reload43, %43, !insn.addr !95
  %67 = inttoptr i64 %66 to i64*, !insn.addr !96
  %68 = call i32 @fwrite(i64* %67, i32 1, i32 1, %_IO_FILE* %4), !insn.addr !96
  %69 = mul i64 %.reload43, 4, !insn.addr !97
  %70 = add i64 %69, %46, !insn.addr !98
  %71 = inttoptr i64 %70 to i64*, !insn.addr !99
  %72 = call i32 @fwrite(i64* %71, i32 4, i32 1, %_IO_FILE* %4), !insn.addr !99
  %73 = add i32 %storemerge720.reload, 1, !insn.addr !100
  %74 = load i32, i32* %stack_var_-1140, align 4, !insn.addr !93
  %75 = zext i32 %74 to i64, !insn.addr !93
  %76 = sext i32 %73 to i64, !insn.addr !94
  %77 = icmp slt i64 %76, %75, !insn.addr !94
  store i64 %76, i64* %.reg2mem42, !insn.addr !94
  store i32 %73, i32* %storemerge720.reg2mem, !insn.addr !94
  store i32 %74, i32* %.reg2mem44, !insn.addr !94
  br i1 %77, label %dec_label_pc_15c6, label %dec_label_pc_163c, !insn.addr !94

dec_label_pc_163c:                                ; preds = %dec_label_pc_15c6, %dec_label_pc_1597
  store i32 0, i32* %stack_var_-1141, align 4, !insn.addr !101
  br i1 %25, label %dec_label_pc_16bd.preheader.lr.ph, label %dec_label_pc_17c7, !insn.addr !102

dec_label_pc_16bd.preheader.lr.ph:                ; preds = %dec_label_pc_163c
  %.reload45 = load i32, i32* %.reg2mem44
  %78 = bitcast i32* %stack_var_-1141 to i64*
  %wide.trip.count = zext i32 %10 to i64
  store i32 %.reload45, i32* %.reg2mem48
  store i64 0, i64* %indvars.iv.reg2mem
  store i32 0, i32* %stack_var_-1116.217.reg2mem
  br label %dec_label_pc_16bd.preheader

dec_label_pc_1672:                                ; preds = %dec_label_pc_1672.lr.ph, %dec_label_pc_16b6
  %storemerge612.reload = load i32, i32* %storemerge612.reg2mem
  %.reload47 = load i64, i64* %.reg2mem46
  %79 = add i64 %.reload47, %43, !insn.addr !103
  %80 = inttoptr i64 %79 to i8*, !insn.addr !104
  %81 = load i8, i8* %80, align 1, !insn.addr !104
  %82 = zext i8 %81 to i32, !insn.addr !105
  %83 = icmp eq i32 %82, %103, !insn.addr !105
  %84 = icmp eq i1 %83, false, !insn.addr !106
  store i32 %storemerge612.reload, i32* %stack_var_-1108.0.reg2mem, !insn.addr !106
  br i1 %84, label %dec_label_pc_16b6, label %dec_label_pc_16cb, !insn.addr !106

dec_label_pc_16b6:                                ; preds = %dec_label_pc_1672
  %85 = add i32 %storemerge612.reload, 1, !insn.addr !107
  %86 = sext i32 %85 to i64, !insn.addr !108
  %87 = icmp slt i64 %86, %104, !insn.addr !108
  store i64 %86, i64* %.reg2mem46, !insn.addr !108
  store i32 %85, i32* %storemerge612.reg2mem, !insn.addr !108
  store i32 -1, i32* %stack_var_-1108.0.reg2mem, !insn.addr !108
  br i1 %87, label %dec_label_pc_1672, label %dec_label_pc_16cb, !insn.addr !108

dec_label_pc_16cb:                                ; preds = %dec_label_pc_16b6, %dec_label_pc_1672, %dec_label_pc_16bd.preheader
  %stack_var_-1108.0.reload = load i32, i32* %stack_var_-1108.0.reg2mem
  %88 = sext i32 %stack_var_-1108.0.reload to i64, !insn.addr !109
  %89 = mul i64 %88, 4, !insn.addr !110
  %90 = add i64 %89, %46, !insn.addr !111
  %91 = inttoptr i64 %90 to i32*, !insn.addr !112
  %92 = load i32, i32* %91, align 4, !insn.addr !112
  %93 = icmp sgt i32 %92, 0, !insn.addr !113
  store i32 0, i32* %storemerge515.reg2mem, !insn.addr !113
  store i32 %stack_var_-1116.217.reload, i32* %stack_var_-1116.114.reg2mem, !insn.addr !113
  store i32 %stack_var_-1116.217.reload, i32* %stack_var_-1116.1.lcssa.reg2mem, !insn.addr !113
  br i1 %93, label %dec_label_pc_16f9, label %dec_label_pc_1761, !insn.addr !113

dec_label_pc_16f9:                                ; preds = %dec_label_pc_16cb, %dec_label_pc_174c
  %stack_var_-1116.114.reload = load i32, i32* %stack_var_-1116.114.reg2mem
  %storemerge515.reload = load i32, i32* %storemerge515.reg2mem
  store i32 0, i32* %stack_var_-1141, align 4, !insn.addr !114
  %94 = add i32 %stack_var_-1116.114.reload, 1, !insn.addr !115
  %95 = icmp eq i32 %stack_var_-1116.114.reload, 7, !insn.addr !116
  %96 = icmp eq i1 %95, false, !insn.addr !117
  store i32 %94, i32* %stack_var_-1116.0.reg2mem, !insn.addr !117
  br i1 %96, label %dec_label_pc_174c, label %dec_label_pc_1718, !insn.addr !117

dec_label_pc_1718:                                ; preds = %dec_label_pc_16f9
  %97 = call i32 @fwrite(i64* nonnull %78, i32 1, i32 1, %_IO_FILE* %4), !insn.addr !118
  store i32 0, i32* %stack_var_-1141, align 4, !insn.addr !119
  store i32 0, i32* %stack_var_-1116.0.reg2mem, !insn.addr !120
  br label %dec_label_pc_174c, !insn.addr !120

dec_label_pc_174c:                                ; preds = %dec_label_pc_1718, %dec_label_pc_16f9
  %stack_var_-1116.0.reload = load i32, i32* %stack_var_-1116.0.reg2mem
  %98 = add nuw nsw i32 %storemerge515.reload, 1, !insn.addr !121
  %exitcond = icmp eq i32 %98, %92
  store i32 %98, i32* %storemerge515.reg2mem, !insn.addr !113
  store i32 %stack_var_-1116.0.reload, i32* %stack_var_-1116.114.reg2mem, !insn.addr !113
  store i32 %stack_var_-1116.0.reload, i32* %stack_var_-1116.1.lcssa.reg2mem, !insn.addr !113
  br i1 %exitcond, label %dec_label_pc_1761, label %dec_label_pc_16f9, !insn.addr !113

dec_label_pc_1761:                                ; preds = %dec_label_pc_174c, %dec_label_pc_16cb
  %stack_var_-1116.1.lcssa.reload = load i32, i32* %stack_var_-1116.1.lcssa.reg2mem
  %indvars.iv.next = add nuw nsw i64 %indvars.iv.reload, 1
  %exitcond26 = icmp eq i64 %indvars.iv.next, %wide.trip.count
  br i1 %exitcond26, label %dec_label_pc_177a, label %dec_label_pc_1761.dec_label_pc_16bd.preheader_crit_edge, !insn.addr !102

dec_label_pc_1761.dec_label_pc_16bd.preheader_crit_edge: ; preds = %dec_label_pc_1761
  %.pre = load i32, i32* %stack_var_-1140, align 4
  store i32 %.pre, i32* %.reg2mem48
  store i64 %indvars.iv.next, i64* %indvars.iv.reg2mem
  store i32 %stack_var_-1116.1.lcssa.reload, i32* %stack_var_-1116.217.reg2mem
  br label %dec_label_pc_16bd.preheader

dec_label_pc_16bd.preheader:                      ; preds = %dec_label_pc_1761.dec_label_pc_16bd.preheader_crit_edge, %dec_label_pc_16bd.preheader.lr.ph
  %stack_var_-1116.217.reload = load i32, i32* %stack_var_-1116.217.reg2mem
  %indvars.iv.reload = load i64, i64* %indvars.iv.reg2mem
  %.reload49 = load i32, i32* %.reg2mem48, !insn.addr !122
  %99 = icmp eq i32 %.reload49, 0, !insn.addr !108
  store i32 -1, i32* %stack_var_-1108.0.reg2mem, !insn.addr !108
  br i1 %99, label %dec_label_pc_16cb, label %dec_label_pc_1672.lr.ph, !insn.addr !108

dec_label_pc_1672.lr.ph:                          ; preds = %dec_label_pc_16bd.preheader
  %100 = add i64 %indvars.iv.reload, %19, !insn.addr !123
  %101 = inttoptr i64 %100 to i8*, !insn.addr !124
  %102 = load i8, i8* %101, align 1, !insn.addr !124
  %103 = sext i8 %102 to i32, !insn.addr !105
  %104 = zext i32 %.reload49 to i64
  store i64 0, i64* %.reg2mem46
  store i32 0, i32* %storemerge612.reg2mem
  br label %dec_label_pc_1672

dec_label_pc_177a:                                ; preds = %dec_label_pc_1761
  %105 = icmp slt i32 %stack_var_-1116.1.lcssa.reload, 1, !insn.addr !125
  br i1 %105, label %dec_label_pc_17c7, label %dec_label_pc_1783, !insn.addr !125

dec_label_pc_1783:                                ; preds = %dec_label_pc_177a
  store i32 0, i32* %stack_var_-1141, align 4, !insn.addr !126
  %106 = call i32 @fwrite(i64* nonnull %78, i32 1, i32 1, %_IO_FILE* %4), !insn.addr !127
  br label %dec_label_pc_17c7, !insn.addr !127

dec_label_pc_17c7:                                ; preds = %dec_label_pc_163c, %dec_label_pc_1783, %dec_label_pc_177a
  %107 = call i32 @puts(i8* getelementptr inbounds ([24 x i8], [24 x i8]* @global_var_2059, i64 0, i64 0)), !insn.addr !128
  call void @free(i64* %12), !insn.addr !129
  call void @free(i64* %42), !insn.addr !130
  call void @free(i64* %45), !insn.addr !131
  %108 = call i32 @fclose(%_IO_FILE* nonnull %2), !insn.addr !132
  %109 = call i32 @fclose(%_IO_FILE* %4), !insn.addr !133
  br label %dec_label_pc_1821, !insn.addr !133

dec_label_pc_1821:                                ; preds = %dec_label_pc_17c7, %dec_label_pc_13be, %dec_label_pc_1349
  %110 = call i64 @__readfsqword(i64 40), !insn.addr !134
  %111 = icmp eq i64 %0, %110, !insn.addr !134
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !135
  br i1 %111, label %dec_label_pc_1835, label %dec_label_pc_1830, !insn.addr !135

dec_label_pc_1830:                                ; preds = %dec_label_pc_1821
  call void @__stack_chk_fail(), !insn.addr !136
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !136
  br label %dec_label_pc_1835, !insn.addr !136

dec_label_pc_1835:                                ; preds = %dec_label_pc_1830, %dec_label_pc_1821
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !137

; uselistorder directives
  uselistorder i32 %.reload49, { 1, 0 }
  uselistorder i64 %indvars.iv.reload, { 1, 0 }
  uselistorder i32 %stack_var_-1116.1.lcssa.reload, { 1, 0 }
  uselistorder i32 %stack_var_-1116.114.reload, { 1, 0 }
  uselistorder i32 %storemerge612.reload, { 1, 0 }
  uselistorder i64 %.reload43, { 1, 0 }
  uselistorder i32 %stack_var_-1128.121.reload, { 1, 2, 0 }
  uselistorder i32 %.reload41, { 1, 0, 2 }
  uselistorder i32 %.reload, { 1, 0 }
  uselistorder i64* %12, { 0, 1, 3, 2 }
  uselistorder i32 %10, { 1, 0, 2, 4, 3, 5 }
  uselistorder %_IO_FILE* %4, { 3, 2, 4, 5, 6, 7, 1, 0 }
  uselistorder %_IO_FILE* %2, { 1, 2, 0, 5, 4, 3, 6 }
  uselistorder i32* %stack_var_-1140, { 0, 3, 1, 2, 4, 5 }
  uselistorder i32* %stack_var_-1141, { 3, 2, 1, 4, 0 }
  uselistorder i64* %indvars.iv33.reg2mem, { 2, 0, 1 }
  uselistorder i32* %.reg2mem, { 1, 0, 2 }
  uselistorder i64* %indvars.iv30.reg2mem, { 1, 0, 2 }
  uselistorder i32* %.reg2mem40, { 0, 2, 1 }
  uselistorder i64* %indvars.iv27.reg2mem, { 1, 0, 2 }
  uselistorder i32* %storemerge822.reg2mem, { 1, 0, 2 }
  uselistorder i32* %stack_var_-1128.121.reg2mem, { 1, 0, 2 }
  uselistorder i64* %.reg2mem42, { 2, 0, 1 }
  uselistorder i32* %storemerge720.reg2mem, { 2, 0, 1 }
  uselistorder i64* %.reg2mem46, { 2, 1, 0 }
  uselistorder i32* %storemerge612.reg2mem, { 2, 1, 0 }
  uselistorder i32* %stack_var_-1108.0.reg2mem, { 3, 0, 2, 1 }
  uselistorder i32* %storemerge515.reg2mem, { 2, 0, 1 }
  uselistorder i32* %stack_var_-1116.114.reg2mem, { 2, 0, 1 }
  uselistorder void (i64*)* @free, { 1, 0, 2, 3 }
  uselistorder i32 -1, { 1, 0 }
  uselistorder i32 (i64*, i32, i32, %_IO_FILE*)* @fwrite, { 3, 4, 2, 1, 0, 5 }
  uselistorder i32 4, { 1, 2, 0 }
  uselistorder i64 256, { 1, 0 }
  uselistorder i64 1, { 3, 2, 1, 0 }
  uselistorder i32 (%_IO_FILE*)* @fclose, { 3, 2, 1, 0, 4 }
  uselistorder i64* (i32)* @malloc, { 2, 1, 0, 3 }
  uselistorder i32 0, { 9, 3, 12, 1, 15, 10, 2, 11, 0, 16, 4, 5, 13, 6, 7, 8, 18, 14, 17 }
  uselistorder i32 (i8*)* @puts, { 2, 1, 0, 3 }
  uselistorder i1 false, { 1, 2, 3, 0, 4 }
  uselistorder %_IO_FILE* (i8*, i8*)* @fopen, { 1, 0, 2 }
  uselistorder label %dec_label_pc_17c7, { 1, 2, 0 }
  uselistorder label %dec_label_pc_16f9, { 1, 0 }
  uselistorder label %dec_label_pc_16cb, { 2, 0, 1 }
  uselistorder label %dec_label_pc_15c6, { 1, 0 }
  uselistorder label %dec_label_pc_144d, { 1, 0 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_1837:
  %rax.0.reg2mem = alloca i64, !insn.addr !138
  %stack_var_-120 = alloca i64, align 8
  %stack_var_-232 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !139
  %1 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([27 x i8], [27 x i8]* @global_var_2071, i64 0, i64 0)), !insn.addr !140
  %2 = call i32 (i8*, ...) @scanf(i8* getelementptr inbounds ([3 x i8], [3 x i8]* @global_var_208c, i64 0, i64 0), i64* nonnull %stack_var_-232), !insn.addr !141
  %3 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([28 x i8], [28 x i8]* @global_var_208f, i64 0, i64 0)), !insn.addr !142
  %4 = call i32 (i8*, ...) @scanf(i8* getelementptr inbounds ([3 x i8], [3 x i8]* @global_var_208c, i64 0, i64 0), i64* nonnull %stack_var_-120), !insn.addr !143
  %5 = call i64 @compress(i64* nonnull %stack_var_-232, i64* nonnull %stack_var_-120), !insn.addr !144
  %6 = call i64 @__readfsqword(i64 40), !insn.addr !145
  %7 = icmp eq i64 %0, %6, !insn.addr !145
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !146
  br i1 %7, label %dec_label_pc_18e5, label %dec_label_pc_18e0, !insn.addr !146

dec_label_pc_18e0:                                ; preds = %dec_label_pc_1837
  call void @__stack_chk_fail(), !insn.addr !147
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !147
  br label %dec_label_pc_18e5, !insn.addr !147

dec_label_pc_18e5:                                ; preds = %dec_label_pc_18e0, %dec_label_pc_1837
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !148

; uselistorder directives
  uselistorder i64* %stack_var_-232, { 1, 0 }
  uselistorder i64* %stack_var_-120, { 1, 0 }
  uselistorder void ()* @__stack_chk_fail, { 1, 0, 2 }
  uselistorder i32 (i8*, ...)* @scanf, { 1, 0, 2 }
  uselistorder i32 (i8*, ...)* @printf, { 1, 0, 2 }
  uselistorder i64 0, { 0, 10, 11, 12, 13, 14, 15, 1, 16, 17, 3, 2, 4, 5, 6, 7, 26, 18, 19, 20, 21, 22, 23, 24, 25, 28, 9, 8, 29, 27 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_18e8:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !149

; uselistorder directives
  uselistorder i32 1, { 1, 40, 39, 2, 34, 35, 28, 45, 32, 33, 46, 47, 48, 29, 30, 31, 36, 49, 50, 27, 51, 26, 52, 37, 53, 43, 42, 41, 38, 24, 23, 22, 21, 20, 19, 18, 17, 16, 15, 14, 13, 12, 11, 10, 9, 8, 7, 6, 5, 4, 3, 0, 44, 25 }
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
!36 = !{i64 4838}
!37 = !{i64 4873}
!38 = !{i64 4905}
!39 = !{i64 4917}
!40 = !{i64 4927}
!41 = !{i64 4935}
!42 = !{i64 4925}
!43 = !{i64 4947}
!44 = !{i64 4952}
!45 = !{i64 4977}
!46 = !{i64 4992}
!47 = !{i64 5013}
!48 = !{i64 5024}
!49 = !{i64 5032}
!50 = !{i64 5044}
!51 = !{i64 5052}
!52 = !{i64 5064}
!53 = !{i64 5079}
!54 = !{i64 5094}
!55 = !{i64 5099}
!56 = !{i64 4814}
!57 = !{i64 5135}
!58 = !{i64 5146}
!59 = !{i64 5156}
!60 = !{i64 5159}
!61 = !{i64 5182}
!62 = !{i64 5263}
!63 = !{i64 5213}
!64 = !{i64 5216}
!65 = !{i64 5222}
!66 = !{i64 5225}
!67 = !{i64 5232}
!68 = !{i64 5237}
!69 = !{i64 5265}
!70 = !{i64 5306}
!71 = !{i64 5295}
!72 = !{i64 5304}
!73 = !{i64 5312}
!74 = !{i64 5315}
!75 = !{i64 5363}
!76 = !{i64 5338}
!77 = !{i64 5351}
!78 = !{i64 5371}
!79 = !{i64 5378}
!80 = !{i64 5420}
!81 = !{i64 5429}
!82 = !{i64 5437}
!83 = !{i64 5447}
!84 = !{i64 5456}
!85 = !{i64 5466}
!86 = !{i64 5481}
!87 = !{i64 5492}
!88 = !{i64 5499}
!89 = !{i64 5501}
!90 = !{i64 5508}
!91 = !{i64 5525}
!92 = !{i64 5557}
!93 = !{i64 5678}
!94 = !{i64 5690}
!95 = !{i64 5590}
!96 = !{i64 5614}
!97 = !{i64 5627}
!98 = !{i64 5642}
!99 = !{i64 5666}
!100 = !{i64 5671}
!101 = !{i64 5702}
!102 = !{i64 6004}
!103 = !{i64 5762}
!104 = !{i64 5765}
!105 = !{i64 5796}
!106 = !{i64 5798}
!107 = !{i64 5814}
!108 = !{i64 5833}
!109 = !{i64 5841}
!110 = !{i64 5843}
!111 = !{i64 5858}
!112 = !{i64 5861}
!113 = !{i64 5983}
!114 = !{i64 5890}
!115 = !{i64 5896}
!116 = !{i64 5903}
!117 = !{i64 5910}
!118 = !{i64 5942}
!119 = !{i64 5947}
!120 = !{i64 5954}
!121 = !{i64 5964}
!122 = !{i64 5821}
!123 = !{i64 5787}
!124 = !{i64 5790}
!125 = !{i64 6017}
!126 = !{i64 6046}
!127 = !{i64 6082}
!128 = !{i64 6097}
!129 = !{i64 6112}
!130 = !{i64 6127}
!131 = !{i64 6142}
!132 = !{i64 6157}
!133 = !{i64 6172}
!134 = !{i64 6181}
!135 = !{i64 6190}
!136 = !{i64 6192}
!137 = !{i64 6198}
!138 = !{i64 6199}
!139 = !{i64 6214}
!140 = !{i64 6244}
!141 = !{i64 6274}
!142 = !{i64 6294}
!143 = !{i64 6321}
!144 = !{i64 6343}
!145 = !{i64 6357}
!146 = !{i64 6366}
!147 = !{i64 6368}
!148 = !{i64 6374}
!149 = !{i64 6388}
