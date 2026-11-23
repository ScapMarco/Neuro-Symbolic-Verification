source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

%_IO_FILE = type { i32 }

@global_var_4010 = global i64 0
@global_var_2008 = constant [3 x i8] c"rb\00"
@global_var_200b = constant [10 x i8] c"input.bmp\00"
@global_var_2015 = constant [26 x i8] c"Couldn't open input file!\00"
@global_var_2030 = constant [41 x i8] c"Couldn't allocate memory for image data!\00"
@global_var_2059 = constant [3 x i8] c"wb\00"
@global_var_205c = constant [11 x i8] c"output.bmp\00"
@global_var_2067 = constant [27 x i8] c"Couldn't open output file!\00"
@global_var_2082 = constant [29 x i8] c"Image modified successfully!\00"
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

define void @function_10b0(i64* %d) local_unnamed_addr {
dec_label_pc_10b0:
  call void @__cxa_finalize(i64* %d), !insn.addr !6
  ret void, !insn.addr !6
}

define void @function_10c0(i64* %ptr) local_unnamed_addr {
dec_label_pc_10c0:
  call void @free(i64* %ptr), !insn.addr !7
  ret void, !insn.addr !7
}

define i32 @function_10d0(i8* %s) local_unnamed_addr {
dec_label_pc_10d0:
  %0 = call i32 @puts(i8* %s), !insn.addr !8
  ret i32 %0, !insn.addr !8
}

define i32 @function_10e0(i64* %ptr, i32 %size, i32 %n, %_IO_FILE* %stream) local_unnamed_addr {
dec_label_pc_10e0:
  %0 = call i32 @fread(i64* %ptr, i32 %size, i32 %n, %_IO_FILE* %stream), !insn.addr !9
  ret i32 %0, !insn.addr !9
}

define i32 @function_10f0(%_IO_FILE* %stream) local_unnamed_addr {
dec_label_pc_10f0:
  %0 = call i32 @fclose(%_IO_FILE* %stream), !insn.addr !10
  ret i32 %0, !insn.addr !10
}

define void @function_1100() local_unnamed_addr {
dec_label_pc_1100:
  call void @__stack_chk_fail(), !insn.addr !11
  ret void, !insn.addr !11
}

define i64* @function_1110(i32 %size) local_unnamed_addr {
dec_label_pc_1110:
  %0 = call i64* @malloc(i32 %size), !insn.addr !12
  ret i64* %0, !insn.addr !12
}

define %_IO_FILE* @function_1120(i8* %filename, i8* %modes) local_unnamed_addr {
dec_label_pc_1120:
  %0 = call %_IO_FILE* @fopen(i8* %filename, i8* %modes), !insn.addr !13
  ret %_IO_FILE* %0, !insn.addr !13
}

define i32 @function_1130(i64* %ptr, i32 %size, i32 %n, %_IO_FILE* %s) local_unnamed_addr {
dec_label_pc_1130:
  %0 = call i32 @fwrite(i64* %ptr, i32 %size, i32 %n, %_IO_FILE* %s), !insn.addr !14
  ret i32 %0, !insn.addr !14
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_1140:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !15
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !15
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !15
  %3 = call i32 @__libc_start_main(i64 4649, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !15
  %4 = call i64 @__asm_hlt(), !insn.addr !16
  unreachable, !insn.addr !16
}

define i64 @deregister_tm_clones() local_unnamed_addr {
dec_label_pc_1170:
  ret i64 ptrtoint (i64* @global_var_4010 to i64), !insn.addr !17
}

define i64 @register_tm_clones() local_unnamed_addr {
dec_label_pc_11a0:
  ret i64 0, !insn.addr !18
}

define i64 @__do_global_dtors_aux() local_unnamed_addr {
dec_label_pc_11e0:
  %0 = alloca i64
  %1 = load i64, i64* %0
  %2 = load i8, i8* bitcast (i64* @global_var_4010 to i8*), align 8, !insn.addr !19
  %3 = icmp eq i8 %2, 0, !insn.addr !19
  %4 = icmp eq i1 %3, false, !insn.addr !20
  br i1 %4, label %dec_label_pc_1218, label %dec_label_pc_11ed, !insn.addr !20

dec_label_pc_11ed:                                ; preds = %dec_label_pc_11e0
  %5 = load i64, i64* inttoptr (i64 16376 to i64*), align 8, !insn.addr !21
  %6 = icmp eq i64 %5, 0, !insn.addr !21
  br i1 %6, label %dec_label_pc_1207, label %dec_label_pc_11fb, !insn.addr !22

dec_label_pc_11fb:                                ; preds = %dec_label_pc_11ed
  %7 = load i64, i64* inttoptr (i64 16392 to i64*), align 8, !insn.addr !23
  %8 = inttoptr i64 %7 to i64*, !insn.addr !24
  call void @__cxa_finalize(i64* %8), !insn.addr !24
  br label %dec_label_pc_1207, !insn.addr !24

dec_label_pc_1207:                                ; preds = %dec_label_pc_11fb, %dec_label_pc_11ed
  %9 = call i64 @deregister_tm_clones(), !insn.addr !25
  store i8 1, i8* bitcast (i64* @global_var_4010 to i8*), align 8, !insn.addr !26
  ret i64 %9, !insn.addr !27

dec_label_pc_1218:                                ; preds = %dec_label_pc_11e0
  ret i64 %1, !insn.addr !28
}

define i64 @frame_dummy() local_unnamed_addr {
dec_label_pc_1220:
  %0 = call i64 @register_tm_clones(), !insn.addr !29
  ret i64 %0, !insn.addr !29
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_1229:
  %0 = alloca i32
  %rax.1.reg2mem = alloca i64, !insn.addr !30
  %rax.0.reg2mem = alloca i64, !insn.addr !30
  %storemerge8.reg2mem = alloca i32, !insn.addr !30
  %indvars.iv.reg2mem = alloca i64, !insn.addr !30
  %storemerge511.reg2mem = alloca i32, !insn.addr !30
  %indvars.iv14.reg2mem = alloca i64, !insn.addr !30
  %1 = load i32, i32* %0
  %2 = load i32, i32* %0
  %stack_var_-72 = alloca i64, align 8
  %3 = call i64 @__readfsqword(i64 40), !insn.addr !31
  %4 = call %_IO_FILE* @fopen(i8* getelementptr inbounds ([10 x i8], [10 x i8]* @global_var_200b, i64 0, i64 0), i8* getelementptr inbounds ([3 x i8], [3 x i8]* @global_var_2008, i64 0, i64 0)), !insn.addr !32
  %5 = icmp eq %_IO_FILE* %4, null, !insn.addr !33
  %6 = icmp eq i1 %5, false, !insn.addr !34
  br i1 %6, label %dec_label_pc_1281, label %dec_label_pc_1268, !insn.addr !34

dec_label_pc_1268:                                ; preds = %dec_label_pc_1229
  %7 = call i32 @puts(i8* getelementptr inbounds ([26 x i8], [26 x i8]* @global_var_2015, i64 0, i64 0)), !insn.addr !35
  store i64 1, i64* %rax.0.reg2mem, !insn.addr !36
  br label %dec_label_pc_1731, !insn.addr !36

dec_label_pc_1281:                                ; preds = %dec_label_pc_1229
  %8 = call i32 @fread(i64* nonnull %stack_var_-72, i32 1, i32 54, %_IO_FILE* %4), !insn.addr !37
  %9 = mul i32 %2, %1, !insn.addr !38
  %10 = mul i32 %9, 3, !insn.addr !39
  %11 = call i64* @malloc(i32 %10), !insn.addr !40
  %12 = icmp eq i64* %11, null, !insn.addr !41
  %13 = icmp eq i1 %12, false, !insn.addr !42
  br i1 %13, label %dec_label_pc_12f7, label %dec_label_pc_12de, !insn.addr !42

dec_label_pc_12de:                                ; preds = %dec_label_pc_1281
  %14 = call i32 @puts(i8* getelementptr inbounds ([41 x i8], [41 x i8]* @global_var_2030, i64 0, i64 0)), !insn.addr !43
  store i64 1, i64* %rax.0.reg2mem, !insn.addr !44
  br label %dec_label_pc_1731, !insn.addr !44

dec_label_pc_12f7:                                ; preds = %dec_label_pc_1281
  %15 = ptrtoint i64* %11 to i64, !insn.addr !40
  %16 = call i32 @fread(i64* %11, i32 3, i32 %9, %_IO_FILE* %4), !insn.addr !45
  %17 = call i32 @fclose(%_IO_FILE* %4), !insn.addr !46
  %18 = icmp slt i32 %1, 0
  %19 = zext i1 %18 to i32, !insn.addr !47
  %20 = add i32 %1, %19, !insn.addr !48
  %21 = ashr i32 %20, 1, !insn.addr !49
  %22 = icmp eq i32 %21, 0, !insn.addr !50
  br i1 %22, label %dec_label_pc_1683.preheader, label %dec_label_pc_13f7.preheader.lr.ph, !insn.addr !50

dec_label_pc_13f7.preheader.lr.ph:                ; preds = %dec_label_pc_12f7
  %23 = zext i32 %21 to i64, !insn.addr !49
  %24 = icmp sgt i32 %2, 0, !insn.addr !51
  %wide.trip.count16 = zext i32 %2 to i64
  store i32 0, i32* %storemerge511.reg2mem
  br label %dec_label_pc_13f7.preheader

dec_label_pc_133a:                                ; preds = %dec_label_pc_133a, %dec_label_pc_133a.lr.ph
  %indvars.iv14.reload = load i64, i64* %indvars.iv14.reg2mem
  %25 = trunc i64 %indvars.iv14.reload to i32
  %26 = add i32 %47, %25, !insn.addr !52
  %27 = sext i32 %26 to i64, !insn.addr !53
  %28 = mul nsw i64 %27, 3, !insn.addr !54
  %29 = add i64 %28, %15, !insn.addr !55
  %30 = inttoptr i64 %29 to i16*, !insn.addr !56
  %31 = load i16, i16* %30, align 2, !insn.addr !56
  %32 = add i64 %29, 2, !insn.addr !57
  %33 = inttoptr i64 %32 to i8*, !insn.addr !57
  %34 = load i8, i8* %33, align 1, !insn.addr !57
  %35 = add i32 %51, %25, !insn.addr !58
  %36 = sext i32 %35 to i64, !insn.addr !59
  %37 = mul nsw i64 %36, 3, !insn.addr !60
  %38 = add i64 %37, %15, !insn.addr !61
  %39 = inttoptr i64 %38 to i16*, !insn.addr !62
  %40 = load i16, i16* %39, align 2, !insn.addr !62
  store i16 %40, i16* %30, align 2, !insn.addr !63
  %41 = add i64 %38, 2, !insn.addr !64
  %42 = inttoptr i64 %41 to i8*, !insn.addr !64
  %43 = load i8, i8* %42, align 1, !insn.addr !64
  store i8 %43, i8* %33, align 1, !insn.addr !65
  store i16 %31, i16* %39, align 2, !insn.addr !66
  store i8 %34, i8* %42, align 1, !insn.addr !67
  %indvars.iv.next15 = add nuw nsw i64 %indvars.iv14.reload, 1
  %exitcond17 = icmp eq i64 %indvars.iv.next15, %wide.trip.count16
  store i64 %indvars.iv.next15, i64* %indvars.iv14.reg2mem, !insn.addr !51
  br i1 %exitcond17, label %dec_label_pc_1403, label %dec_label_pc_133a, !insn.addr !51

dec_label_pc_1403:                                ; preds = %dec_label_pc_133a, %dec_label_pc_13f7.preheader
  %44 = add i32 %storemerge511.reload, 1, !insn.addr !68
  %45 = sext i32 %44 to i64, !insn.addr !50
  %46 = icmp slt i64 %45, %23, !insn.addr !50
  store i32 %44, i32* %storemerge511.reg2mem, !insn.addr !50
  br i1 %46, label %dec_label_pc_13f7.preheader, label %dec_label_pc_1683.preheader, !insn.addr !50

dec_label_pc_13f7.preheader:                      ; preds = %dec_label_pc_13f7.preheader.lr.ph, %dec_label_pc_1403
  %storemerge511.reload = load i32, i32* %storemerge511.reg2mem
  br i1 %24, label %dec_label_pc_133a.lr.ph, label %dec_label_pc_1403, !insn.addr !51

dec_label_pc_133a.lr.ph:                          ; preds = %dec_label_pc_13f7.preheader
  %47 = mul i32 %storemerge511.reload, %2, !insn.addr !69
  %48 = sub i32 0, %storemerge511.reload
  %49 = sub i32 %48, 1
  %50 = add i32 %1, %49, !insn.addr !70
  %51 = mul i32 %50, %2, !insn.addr !71
  store i64 0, i64* %indvars.iv14.reg2mem
  br label %dec_label_pc_133a

dec_label_pc_1683.preheader:                      ; preds = %dec_label_pc_1403, %dec_label_pc_12f7
  %52 = icmp sgt i32 %1, 0, !insn.addr !72
  br i1 %52, label %dec_label_pc_1673.preheader.lr.ph, label %dec_label_pc_168f, !insn.addr !72

dec_label_pc_1673.preheader.lr.ph:                ; preds = %dec_label_pc_1683.preheader
  %53 = icmp sgt i32 %2, 0, !insn.addr !73
  %wide.trip.count = zext i32 %2 to i64
  store i32 0, i32* %storemerge8.reg2mem
  br label %dec_label_pc_1673.preheader

dec_label_pc_1442:                                ; preds = %dec_label_pc_1442, %dec_label_pc_1442.lr.ph
  %indvars.iv.reload = load i64, i64* %indvars.iv.reg2mem
  %54 = trunc i64 %indvars.iv.reload to i32
  %55 = add i32 %77, %54, !insn.addr !74
  %56 = sext i32 %55 to i64, !insn.addr !75
  %57 = mul nsw i64 %56, 3, !insn.addr !76
  %58 = add i64 %57, %15, !insn.addr !77
  %59 = inttoptr i64 %58 to i8*, !insn.addr !78
  %60 = load i8, i8* %59, align 1, !insn.addr !78
  %61 = add i8 %60, 50, !insn.addr !79
  store i8 %61, i8* %59, align 1, !insn.addr !79
  %62 = add i64 %58, 1, !insn.addr !80
  %63 = inttoptr i64 %62 to i8*, !insn.addr !80
  %64 = load i8, i8* %63, align 1, !insn.addr !80
  %65 = add i8 %64, 50, !insn.addr !81
  store i8 %65, i8* %63, align 1, !insn.addr !81
  %66 = add i64 %58, 2, !insn.addr !82
  %67 = inttoptr i64 %66 to i8*, !insn.addr !82
  %68 = load i8, i8* %67, align 1, !insn.addr !82
  %69 = add i8 %68, 50, !insn.addr !83
  store i8 %69, i8* %67, align 1, !insn.addr !83
  %70 = load i8, i8* %59, align 1, !insn.addr !84
  %71 = udiv i8 %70, 80, !insn.addr !85
  store i8 %71, i8* %59, align 1, !insn.addr !85
  %72 = load i8, i8* %63, align 1, !insn.addr !86
  %73 = udiv i8 %72, 80, !insn.addr !87
  store i8 %73, i8* %63, align 1, !insn.addr !87
  %74 = load i8, i8* %67, align 1, !insn.addr !88
  %75 = udiv i8 %74, 80, !insn.addr !89
  store i8 %75, i8* %67, align 1, !insn.addr !89
  %indvars.iv.next = add nuw nsw i64 %indvars.iv.reload, 1
  %exitcond = icmp eq i64 %indvars.iv.next, %wide.trip.count
  store i64 %indvars.iv.next, i64* %indvars.iv.reg2mem, !insn.addr !73
  br i1 %exitcond, label %dec_label_pc_167f, label %dec_label_pc_1442, !insn.addr !73

dec_label_pc_167f:                                ; preds = %dec_label_pc_1442, %dec_label_pc_1673.preheader
  %76 = add nuw nsw i32 %storemerge8.reload, 1, !insn.addr !90
  %exitcond13 = icmp eq i32 %76, %1
  store i32 %76, i32* %storemerge8.reg2mem, !insn.addr !72
  br i1 %exitcond13, label %dec_label_pc_168f, label %dec_label_pc_1673.preheader, !insn.addr !72

dec_label_pc_1673.preheader:                      ; preds = %dec_label_pc_167f, %dec_label_pc_1673.preheader.lr.ph
  %storemerge8.reload = load i32, i32* %storemerge8.reg2mem
  br i1 %53, label %dec_label_pc_1442.lr.ph, label %dec_label_pc_167f, !insn.addr !73

dec_label_pc_1442.lr.ph:                          ; preds = %dec_label_pc_1673.preheader
  %77 = mul i32 %storemerge8.reload, %2, !insn.addr !91
  store i64 0, i64* %indvars.iv.reg2mem
  br label %dec_label_pc_1442

dec_label_pc_168f:                                ; preds = %dec_label_pc_167f, %dec_label_pc_1683.preheader
  %78 = call %_IO_FILE* @fopen(i8* getelementptr inbounds ([11 x i8], [11 x i8]* @global_var_205c, i64 0, i64 0), i8* getelementptr inbounds ([3 x i8], [3 x i8]* @global_var_2059, i64 0, i64 0)), !insn.addr !92
  %79 = icmp eq %_IO_FILE* %78, null, !insn.addr !93
  %80 = icmp eq i1 %79, false, !insn.addr !94
  br i1 %80, label %dec_label_pc_16c9, label %dec_label_pc_16b3, !insn.addr !94

dec_label_pc_16b3:                                ; preds = %dec_label_pc_168f
  %81 = call i32 @puts(i8* getelementptr inbounds ([27 x i8], [27 x i8]* @global_var_2067, i64 0, i64 0)), !insn.addr !95
  store i64 1, i64* %rax.0.reg2mem, !insn.addr !96
  br label %dec_label_pc_1731, !insn.addr !96

dec_label_pc_16c9:                                ; preds = %dec_label_pc_168f
  %82 = call i32 @fwrite(i64* nonnull %stack_var_-72, i32 1, i32 54, %_IO_FILE* %78), !insn.addr !97
  %83 = call i32 @fwrite(i64* %11, i32 3, i32 %9, %_IO_FILE* %78), !insn.addr !98
  %84 = call i32 @fclose(%_IO_FILE* %78), !insn.addr !99
  call void @free(i64* %11), !insn.addr !100
  %85 = call i32 @puts(i8* getelementptr inbounds ([29 x i8], [29 x i8]* @global_var_2082, i64 0, i64 0)), !insn.addr !101
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !102
  br label %dec_label_pc_1731, !insn.addr !102

dec_label_pc_1731:                                ; preds = %dec_label_pc_16c9, %dec_label_pc_16b3, %dec_label_pc_12de, %dec_label_pc_1268
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  %86 = call i64 @__readfsqword(i64 40), !insn.addr !103
  %87 = icmp eq i64 %3, %86, !insn.addr !103
  store i64 %rax.0.reload, i64* %rax.1.reg2mem, !insn.addr !104
  br i1 %87, label %dec_label_pc_1745, label %dec_label_pc_1740, !insn.addr !104

dec_label_pc_1740:                                ; preds = %dec_label_pc_1731
  call void @__stack_chk_fail(), !insn.addr !105
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.1.reg2mem, !insn.addr !105
  br label %dec_label_pc_1745, !insn.addr !105

dec_label_pc_1745:                                ; preds = %dec_label_pc_1740, %dec_label_pc_1731
  %rax.1.reload = load i64, i64* %rax.1.reg2mem
  ret i64 %rax.1.reload, !insn.addr !106

; uselistorder directives
  uselistorder %_IO_FILE* %78, { 0, 2, 1, 3 }
  uselistorder i32 %storemerge8.reload, { 1, 0 }
  uselistorder i8* %67, { 1, 0, 2, 3 }
  uselistorder i8* %63, { 1, 0, 2, 3 }
  uselistorder i8* %59, { 1, 0, 2, 3 }
  uselistorder i32 %storemerge511.reload, { 2, 1, 0 }
  uselistorder i64 %38, { 1, 0 }
  uselistorder i64 %29, { 1, 0 }
  uselistorder i32 %21, { 1, 0 }
  uselistorder i64* %11, { 0, 1, 2, 4, 3 }
  uselistorder %_IO_FILE* %4, { 1, 0, 2, 3 }
  uselistorder i32 %2, { 7, 2, 0, 6, 5, 3, 1, 4 }
  uselistorder i32 %1, { 1, 0, 3, 5, 4, 2 }
  uselistorder i64* %indvars.iv14.reg2mem, { 2, 1, 0 }
  uselistorder i64* %indvars.iv.reg2mem, { 2, 1, 0 }
  uselistorder i64* %rax.0.reg2mem, { 0, 4, 3, 2, 1 }
  uselistorder i32* %0, { 1, 0 }
  uselistorder i32 (i64*, i32, i32, %_IO_FILE*)* @fwrite, { 1, 0, 2 }
  uselistorder i64 3, { 2, 0, 1 }
  uselistorder i32 0, { 0, 5, 6, 2, 1, 4, 7, 3 }
  uselistorder i32 (%_IO_FILE*)* @fclose, { 1, 0, 2 }
  uselistorder i32 3, { 1, 2, 0 }
  uselistorder i32 (i64*, i32, i32, %_IO_FILE*)* @fread, { 1, 0, 2 }
  uselistorder i64 1, { 2, 4, 5, 3, 1, 0 }
  uselistorder i32 (i8*)* @puts, { 3, 2, 1, 0, 4 }
  uselistorder i64 0, { 0, 5, 6, 7, 8, 9, 10, 11, 12, 1, 2, 13, 14, 15, 16, 17, 18, 19, 20, 22, 4, 3, 23, 21 }
  uselistorder label %dec_label_pc_167f, { 1, 0 }
  uselistorder label %dec_label_pc_1442, { 1, 0 }
  uselistorder label %dec_label_pc_13f7.preheader, { 1, 0 }
  uselistorder label %dec_label_pc_1403, { 1, 0 }
  uselistorder label %dec_label_pc_133a, { 1, 0 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_1748:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !107

; uselistorder directives
  uselistorder i32 1, { 1, 11, 15, 10, 16, 17, 12, 13, 8, 7, 6, 5, 4, 3, 2, 0, 14, 9 }
}

declare void @free(i64*) local_unnamed_addr

declare i32 @puts(i8*) local_unnamed_addr

declare i32 @fread(i64*, i32, i32, %_IO_FILE*) local_unnamed_addr

declare i32 @fclose(%_IO_FILE*) local_unnamed_addr

declare void @__stack_chk_fail() local_unnamed_addr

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
!6 = !{i64 4276}
!7 = !{i64 4292}
!8 = !{i64 4308}
!9 = !{i64 4324}
!10 = !{i64 4340}
!11 = !{i64 4356}
!12 = !{i64 4372}
!13 = !{i64 4388}
!14 = !{i64 4404}
!15 = !{i64 4447}
!16 = !{i64 4453}
!17 = !{i64 4504}
!18 = !{i64 4568}
!19 = !{i64 4580}
!20 = !{i64 4587}
!21 = !{i64 4590}
!22 = !{i64 4601}
!23 = !{i64 4603}
!24 = !{i64 4610}
!25 = !{i64 4615}
!26 = !{i64 4620}
!27 = !{i64 4628}
!28 = !{i64 4632}
!29 = !{i64 4644}
!30 = !{i64 4649}
!31 = !{i64 4661}
!32 = !{i64 4696}
!33 = !{i64 4705}
!34 = !{i64 4710}
!35 = !{i64 4722}
!36 = !{i64 4732}
!37 = !{i64 4761}
!38 = !{i64 4795}
!39 = !{i64 4808}
!40 = !{i64 4814}
!41 = !{i64 4823}
!42 = !{i64 4828}
!43 = !{i64 4840}
!44 = !{i64 4850}
!45 = !{i64 4881}
!46 = !{i64 4893}
!47 = !{i64 5132}
!48 = !{i64 5135}
!49 = !{i64 5137}
!50 = !{i64 5142}
!51 = !{i64 5117}
!52 = !{i64 4934}
!53 = !{i64 4936}
!54 = !{i64 4945}
!55 = !{i64 4952}
!56 = !{i64 4955}
!57 = !{i64 4962}
!58 = !{i64 4987}
!59 = !{i64 4989}
!60 = !{i64 4998}
!61 = !{i64 5005}
!62 = !{i64 5041}
!63 = !{i64 5044}
!64 = !{i64 5047}
!65 = !{i64 5051}
!66 = !{i64 5097}
!67 = !{i64 5104}
!68 = !{i64 5123}
!69 = !{i64 4925}
!70 = !{i64 4975}
!71 = !{i64 4978}
!72 = !{i64 5769}
!73 = !{i64 5753}
!74 = !{i64 5198}
!75 = !{i64 5200}
!76 = !{i64 5209}
!77 = !{i64 5216}
!78 = !{i64 5219}
!79 = !{i64 5263}
!80 = !{i64 5298}
!81 = !{i64 5343}
!82 = !{i64 5379}
!83 = !{i64 5424}
!84 = !{i64 5460}
!85 = !{i64 5529}
!86 = !{i64 5564}
!87 = !{i64 5634}
!88 = !{i64 5670}
!89 = !{i64 5740}
!90 = !{i64 5759}
!91 = !{i64 5189}
!92 = !{i64 5795}
!93 = !{i64 5804}
!94 = !{i64 5809}
!95 = !{i64 5821}
!96 = !{i64 5831}
!97 = !{i64 5857}
!98 = !{i64 5888}
!99 = !{i64 5900}
!100 = !{i64 5912}
!101 = !{i64 5927}
!102 = !{i64 5932}
!103 = !{i64 5941}
!104 = !{i64 5950}
!105 = !{i64 5952}
!106 = !{i64 5958}
!107 = !{i64 5972}
