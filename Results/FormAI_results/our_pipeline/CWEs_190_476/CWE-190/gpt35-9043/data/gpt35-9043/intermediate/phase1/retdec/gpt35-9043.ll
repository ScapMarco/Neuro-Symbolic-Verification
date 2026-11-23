source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

%_IO_FILE = type { i32 }

@global_var_4020 = global i64 0
@global_var_2090 = local_unnamed_addr constant i64 4599056123632390085
@global_var_2098 = local_unnamed_addr constant i64 4603462445507809378
@global_var_20a0 = local_unnamed_addr constant i64 4592878986383488713
@global_var_2008 = constant [35 x i8] c"Please provide an image file path.\00"
@global_var_202b = constant [3 x i8] c"rb\00"
@global_var_2030 = constant [41 x i8] c"The specified image file does not exist.\00"
@global_var_2060 = constant [41 x i8] c"The image file is not a 24-bit BMP file.\00"
@global_var_4010 = constant [12 x i8] c"@#S%?*+;:,.\00"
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

define i32 @function_10d0(i32 %c) local_unnamed_addr {
dec_label_pc_10d0:
  %0 = call i32 @putchar(i32 %c), !insn.addr !8
  ret i32 %0, !insn.addr !8
}

define i32 @function_10e0(i8* %s) local_unnamed_addr {
dec_label_pc_10e0:
  %0 = call i32 @puts(i8* %s), !insn.addr !9
  ret i32 %0, !insn.addr !9
}

define i32 @function_10f0(i64* %ptr, i32 %size, i32 %n, %_IO_FILE* %stream) local_unnamed_addr {
dec_label_pc_10f0:
  %0 = call i32 @fread(i64* %ptr, i32 %size, i32 %n, %_IO_FILE* %stream), !insn.addr !10
  ret i32 %0, !insn.addr !10
}

define i32 @function_1100(%_IO_FILE* %stream) local_unnamed_addr {
dec_label_pc_1100:
  %0 = call i32 @fclose(%_IO_FILE* %stream), !insn.addr !11
  ret i32 %0, !insn.addr !11
}

define void @function_1110() local_unnamed_addr {
dec_label_pc_1110:
  call void @__stack_chk_fail(), !insn.addr !12
  ret void, !insn.addr !12
}

define i64* @function_1120(i32 %size) local_unnamed_addr {
dec_label_pc_1120:
  %0 = call i64* @malloc(i32 %size), !insn.addr !13
  ret i64* %0, !insn.addr !13
}

define %_IO_FILE* @function_1130(i8* %filename, i8* %modes) local_unnamed_addr {
dec_label_pc_1130:
  %0 = call %_IO_FILE* @fopen(i8* %filename, i8* %modes), !insn.addr !14
  ret %_IO_FILE* %0, !insn.addr !14
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_1140:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !15
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !15
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !15
  %3 = call i32 @__libc_start_main(i64 4743, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !15
  %4 = call i64 @__asm_hlt(), !insn.addr !16
  unreachable, !insn.addr !16
}

define i64 @deregister_tm_clones() local_unnamed_addr {
dec_label_pc_1170:
  ret i64 ptrtoint (i64* @global_var_4020 to i64), !insn.addr !17
}

define i64 @register_tm_clones() local_unnamed_addr {
dec_label_pc_11a0:
  ret i64 0, !insn.addr !18
}

define i64 @__do_global_dtors_aux() local_unnamed_addr {
dec_label_pc_11e0:
  %0 = alloca i64
  %1 = load i64, i64* %0
  %2 = load i8, i8* bitcast (i64* @global_var_4020 to i8*), align 8, !insn.addr !19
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
  store i8 1, i8* bitcast (i64* @global_var_4020 to i8*), align 8, !insn.addr !26
  ret i64 %9, !insn.addr !27

dec_label_pc_1218:                                ; preds = %dec_label_pc_11e0
  ret i64 %1, !insn.addr !28
}

define i64 @frame_dummy() local_unnamed_addr {
dec_label_pc_1220:
  %0 = call i64 @register_tm_clones(), !insn.addr !29
  ret i64 %0, !insn.addr !29
}

define i64 @getGrayScale(i64 %arg1, i64 %arg2, i32 %arg3) local_unnamed_addr {
dec_label_pc_1229:
  %0 = alloca i128
  %1 = load i128, i128* %0
  %2 = load i128, i128* %0
  %3 = trunc i64 %arg1 to i32, !insn.addr !30
  %4 = trunc i64 %arg2 to i32, !insn.addr !31
  %5 = call i128 @__asm_pxor(i128 %2, i128 %2), !insn.addr !32
  %6 = call i128 @__asm_cvtsi2sd(i32 %3), !insn.addr !33
  %7 = call i128 @__asm_movsd(i64 4599056123632390085), !insn.addr !34
  %8 = call i128 @__asm_mulsd(i128 %6, i128 %7), !insn.addr !35
  %9 = call i128 @__asm_pxor(i128 %1, i128 %1), !insn.addr !36
  %10 = call i128 @__asm_cvtsi2sd(i32 %4), !insn.addr !37
  %11 = call i128 @__asm_movsd(i64 4603462445507809378), !insn.addr !38
  %12 = call i128 @__asm_mulsd(i128 %11, i128 %10), !insn.addr !39
  %13 = call i128 @__asm_addsd(i128 %8, i128 %12), !insn.addr !40
  %14 = call i128 @__asm_pxor(i128 %10, i128 %10), !insn.addr !41
  %15 = call i128 @__asm_cvtsi2sd(i32 %arg3), !insn.addr !42
  %16 = call i128 @__asm_movsd(i64 4592878986383488713), !insn.addr !43
  %17 = call i128 @__asm_mulsd(i128 %16, i128 %15), !insn.addr !44
  %18 = call i128 @__asm_addsd(i128 %17, i128 %13), !insn.addr !45
  %19 = call i32 @__asm_cvttsd2si(i128 %18), !insn.addr !46
  %20 = sext i32 %19 to i64, !insn.addr !46
  ret i64 %20, !insn.addr !47

; uselistorder directives
  uselistorder i128 %10, { 2, 1, 0 }
  uselistorder i128 %2, { 1, 0 }
  uselistorder i128* %0, { 1, 0 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_1287:
  %0 = alloca i32
  %rax.1.reg2mem = alloca i64, !insn.addr !48
  %rax.0.reg2mem = alloca i64, !insn.addr !48
  %indvars.iv30.reg2mem = alloca i64, !insn.addr !48
  %indvars.iv.reg2mem = alloca i64, !insn.addr !48
  %stack_var_-204.127.reg2mem = alloca i32, !insn.addr !48
  %indvars.iv38.reg2mem = alloca i64, !insn.addr !48
  %stack_var_-204.0.lcssa.reg2mem = alloca i32, !insn.addr !48
  %stack_var_-204.025.reg2mem = alloca i32, !insn.addr !48
  %indvars.iv34.reg2mem = alloca i64, !insn.addr !48
  %1 = load i32, i32* %0
  %2 = load i32, i32* %0
  %3 = load i32, i32* %0
  %stack_var_-104 = alloca i64, align 8
  %stack_var_-232 = alloca i8**, align 8
  %4 = trunc i64 %argc to i32, !insn.addr !49
  store i8** %argv, i8*** %stack_var_-232, align 8, !insn.addr !50
  %5 = call i64 @__readfsqword(i64 40), !insn.addr !51
  %6 = icmp sgt i32 %4, 1, !insn.addr !52
  br i1 %6, label %dec_label_pc_12df, label %dec_label_pc_12c6, !insn.addr !52

dec_label_pc_12c6:                                ; preds = %dec_label_pc_1287
  %7 = call i32 @puts(i8* getelementptr inbounds ([35 x i8], [35 x i8]* @global_var_2008, i64 0, i64 0)), !insn.addr !53
  store i64 1, i64* %rax.0.reg2mem, !insn.addr !54
  br label %dec_label_pc_1777, !insn.addr !54

dec_label_pc_12df:                                ; preds = %dec_label_pc_1287
  %8 = load i8**, i8*** %stack_var_-232, align 8, !insn.addr !55
  %9 = ptrtoint i8** %8 to i64, !insn.addr !55
  %10 = add i64 %9, 8, !insn.addr !56
  %11 = inttoptr i64 %10 to i64*, !insn.addr !57
  %12 = load i64, i64* %11, align 8, !insn.addr !57
  %13 = inttoptr i64 %12 to i8*, !insn.addr !58
  %14 = call %_IO_FILE* @fopen(i8* %13, i8* getelementptr inbounds ([3 x i8], [3 x i8]* @global_var_202b, i64 0, i64 0)), !insn.addr !58
  %15 = icmp eq %_IO_FILE* %14, null, !insn.addr !59
  %16 = icmp eq i1 %15, false, !insn.addr !60
  br i1 %16, label %dec_label_pc_1329, label %dec_label_pc_1310, !insn.addr !60

dec_label_pc_1310:                                ; preds = %dec_label_pc_12df
  %17 = call i32 @puts(i8* getelementptr inbounds ([41 x i8], [41 x i8]* @global_var_2030, i64 0, i64 0)), !insn.addr !61
  store i64 2, i64* %rax.0.reg2mem, !insn.addr !62
  br label %dec_label_pc_1777, !insn.addr !62

dec_label_pc_1329:                                ; preds = %dec_label_pc_12df
  %18 = call i32 @fread(i64* nonnull %stack_var_-104, i32 1, i32 54, %_IO_FILE* %14), !insn.addr !63
  %19 = icmp eq i32 %1, 24, !insn.addr !64
  br i1 %19, label %dec_label_pc_13aa, label %dec_label_pc_1382, !insn.addr !65

dec_label_pc_1382:                                ; preds = %dec_label_pc_1329
  %20 = call i32 @puts(i8* getelementptr inbounds ([41 x i8], [41 x i8]* @global_var_2060, i64 0, i64 0)), !insn.addr !66
  %21 = call i32 @fclose(%_IO_FILE* %14), !insn.addr !67
  store i64 3, i64* %rax.0.reg2mem, !insn.addr !68
  br label %dec_label_pc_1777, !insn.addr !68

dec_label_pc_13aa:                                ; preds = %dec_label_pc_1329
  %22 = mul i32 %3, 3
  %23 = ashr i32 %22, 31, !insn.addr !69
  %24 = udiv i32 %23, 1073741824, !insn.addr !70
  %25 = add i32 %24, %22, !insn.addr !71
  %26 = urem i32 %25, 4, !insn.addr !72
  %27 = sub nsw i32 %24, %26
  %28 = add nsw i32 %27, 4, !insn.addr !73
  %29 = srem i32 %28, 4, !insn.addr !74
  %reass.add = add i32 %29, %22
  %reass.mul = mul i32 %reass.add, %2
  %30 = call i64* @malloc(i32 %reass.mul), !insn.addr !75
  %31 = call i32 @fread(i64* %30, i32 1, i32 %reass.mul, %_IO_FILE* %14), !insn.addr !76
  %32 = call i32 @fclose(%_IO_FILE* %14), !insn.addr !77
  %33 = icmp sgt i32 %2, 0
  br i1 %33, label %dec_label_pc_1663.preheader.lr.ph, label %dec_label_pc_1766, !insn.addr !78

dec_label_pc_1663.preheader.lr.ph:                ; preds = %dec_label_pc_13aa
  %34 = ptrtoint i8*** %stack_var_-232 to i64, !insn.addr !79
  %35 = sext i32 %2 to i64, !insn.addr !80
  %36 = sext i32 %3 to i64, !insn.addr !81
  %37 = mul i64 %35, 4, !insn.addr !82
  %38 = mul i64 %37, %36, !insn.addr !83
  %39 = add i64 %38, 15, !insn.addr !84
  %40 = udiv i64 %39, 16
  %41 = mul i64 %40, 16
  %42 = and i64 %41, -4096, !insn.addr !85
  %43 = sub i64 %34, %42, !insn.addr !86
  %44 = ptrtoint i64* %30 to i64, !insn.addr !75
  %45 = and i64 %36, 4611686018427387903, !insn.addr !87
  %46 = and i64 %41, 4080, !insn.addr !88
  %47 = sub i64 %43, %46, !insn.addr !89
  %48 = icmp sgt i32 %3, 0, !insn.addr !90
  %wide.trip.count36 = zext i32 %3 to i64
  %wide.trip.count40 = zext i32 %2 to i64
  store i64 0, i64* %indvars.iv38.reg2mem
  store i32 0, i32* %stack_var_-204.127.reg2mem
  br label %dec_label_pc_1663.preheader

dec_label_pc_15ad:                                ; preds = %dec_label_pc_15ad, %dec_label_pc_15ad.lr.ph
  %stack_var_-204.025.reload = load i32, i32* %stack_var_-204.025.reg2mem
  %indvars.iv34.reload = load i64, i64* %indvars.iv34.reg2mem
  %49 = sext i32 %stack_var_-204.025.reload to i64, !insn.addr !91
  %50 = add i64 %49, %44
  %51 = add i64 %50, 2, !insn.addr !92
  %52 = inttoptr i64 %51 to i8*, !insn.addr !93
  %53 = load i8, i8* %52, align 1, !insn.addr !93
  %54 = add i64 %50, 1, !insn.addr !94
  %55 = inttoptr i64 %54 to i8*, !insn.addr !95
  %56 = load i8, i8* %55, align 1, !insn.addr !95
  %57 = inttoptr i64 %50 to i8*, !insn.addr !96
  %58 = load i8, i8* %57, align 1, !insn.addr !96
  %59 = zext i8 %58 to i32, !insn.addr !97
  %60 = zext i8 %56 to i64, !insn.addr !98
  %61 = zext i8 %53 to i64, !insn.addr !99
  %62 = call i64 @getGrayScale(i64 %61, i64 %60, i32 %59), !insn.addr !100
  %63 = trunc i64 %62 to i32, !insn.addr !101
  %64 = add i64 %indvars.iv34.reload, %70, !insn.addr !102
  %65 = mul i64 %64, 4, !insn.addr !103
  %66 = add i64 %65, %47, !insn.addr !103
  %67 = inttoptr i64 %66 to i32*, !insn.addr !103
  store i32 %63, i32* %67, align 4, !insn.addr !103
  %68 = add i32 %stack_var_-204.025.reload, 3, !insn.addr !104
  %indvars.iv.next35 = add nuw nsw i64 %indvars.iv34.reload, 1
  %exitcond37 = icmp eq i64 %indvars.iv.next35, %wide.trip.count36
  store i64 %indvars.iv.next35, i64* %indvars.iv34.reg2mem, !insn.addr !90
  store i32 %68, i32* %stack_var_-204.025.reg2mem, !insn.addr !90
  store i32 %68, i32* %stack_var_-204.0.lcssa.reg2mem, !insn.addr !90
  br i1 %exitcond37, label %dec_label_pc_1675, label %dec_label_pc_15ad, !insn.addr !90

dec_label_pc_1675:                                ; preds = %dec_label_pc_15ad, %dec_label_pc_1663.preheader
  %stack_var_-204.0.lcssa.reload = load i32, i32* %stack_var_-204.0.lcssa.reg2mem
  %69 = add i32 %stack_var_-204.0.lcssa.reload, %29, !insn.addr !105
  %indvars.iv.next39 = add nuw nsw i64 %indvars.iv38.reload, 1
  %exitcond41 = icmp eq i64 %indvars.iv.next39, %wide.trip.count40
  store i64 %indvars.iv.next39, i64* %indvars.iv38.reg2mem, !insn.addr !78
  store i32 %69, i32* %stack_var_-204.127.reg2mem, !insn.addr !78
  store i64 0, i64* %indvars.iv30.reg2mem, !insn.addr !78
  br i1 %exitcond41, label %dec_label_pc_1731.preheader, label %dec_label_pc_1663.preheader, !insn.addr !78

dec_label_pc_1663.preheader:                      ; preds = %dec_label_pc_1675, %dec_label_pc_1663.preheader.lr.ph
  %stack_var_-204.127.reload = load i32, i32* %stack_var_-204.127.reg2mem
  %indvars.iv38.reload = load i64, i64* %indvars.iv38.reg2mem
  store i32 %stack_var_-204.127.reload, i32* %stack_var_-204.0.lcssa.reg2mem, !insn.addr !90
  br i1 %48, label %dec_label_pc_15ad.lr.ph, label %dec_label_pc_1675, !insn.addr !90

dec_label_pc_15ad.lr.ph:                          ; preds = %dec_label_pc_1663.preheader
  %70 = mul i64 %indvars.iv38.reload, %45
  store i64 0, i64* %indvars.iv34.reg2mem
  store i32 %stack_var_-204.127.reload, i32* %stack_var_-204.025.reg2mem
  br label %dec_label_pc_15ad

dec_label_pc_16b5:                                ; preds = %dec_label_pc_16b5, %dec_label_pc_16b5.lr.ph
  %indvars.iv.reload = load i64, i64* %indvars.iv.reg2mem
  %71 = add i64 %indvars.iv.reload, %89, !insn.addr !106
  %72 = mul i64 %71, 4, !insn.addr !107
  %73 = add i64 %72, %47, !insn.addr !107
  %74 = inttoptr i64 %73 to i32*, !insn.addr !107
  %75 = load i32, i32* %74, align 4, !insn.addr !107
  %76 = load i32, i32* inttoptr (i64 16412 to i32*), align 4, !insn.addr !108
  %77 = mul i32 %76, %75, !insn.addr !109
  %78 = add i32 %77, 255, !insn.addr !110
  %79 = icmp slt i32 %77, 0, !insn.addr !111
  %80 = select i1 %79, i32 %78, i32 %77, !insn.addr !112
  %81 = ashr i32 %80, 8, !insn.addr !113
  %82 = sext i32 %81 to i64, !insn.addr !114
  %83 = add i64 %82, ptrtoint ([12 x i8]* @global_var_4010 to i64), !insn.addr !115
  %84 = inttoptr i64 %83 to i8*, !insn.addr !115
  %85 = load i8, i8* %84, align 1, !insn.addr !115
  %86 = sext i8 %85 to i32, !insn.addr !116
  %87 = call i32 @putchar(i32 %86), !insn.addr !117
  %indvars.iv.next = add nuw nsw i64 %indvars.iv.reload, 1
  %exitcond = icmp eq i64 %indvars.iv.next, %wide.trip.count36
  store i64 %indvars.iv.next, i64* %indvars.iv.reg2mem, !insn.addr !118
  br i1 %exitcond, label %dec_label_pc_1743, label %dec_label_pc_16b5, !insn.addr !118

dec_label_pc_1743:                                ; preds = %dec_label_pc_16b5, %dec_label_pc_1731.preheader
  %88 = call i32 @putchar(i32 10), !insn.addr !119
  %indvars.iv.next31 = add nuw nsw i64 %indvars.iv30.reload, 1
  %exitcond33 = icmp eq i64 %indvars.iv.next31, %wide.trip.count40
  store i64 %indvars.iv.next31, i64* %indvars.iv30.reg2mem, !insn.addr !120
  br i1 %exitcond33, label %dec_label_pc_1766, label %dec_label_pc_1731.preheader, !insn.addr !120

dec_label_pc_1731.preheader:                      ; preds = %dec_label_pc_1675, %dec_label_pc_1743
  %indvars.iv30.reload = load i64, i64* %indvars.iv30.reg2mem
  br i1 %48, label %dec_label_pc_16b5.lr.ph, label %dec_label_pc_1743, !insn.addr !118

dec_label_pc_16b5.lr.ph:                          ; preds = %dec_label_pc_1731.preheader
  %89 = mul i64 %indvars.iv30.reload, %45, !insn.addr !121
  store i64 0, i64* %indvars.iv.reg2mem
  br label %dec_label_pc_16b5

dec_label_pc_1766:                                ; preds = %dec_label_pc_1743, %dec_label_pc_13aa
  call void @free(i64* %30), !insn.addr !122
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !123
  br label %dec_label_pc_1777, !insn.addr !123

dec_label_pc_1777:                                ; preds = %dec_label_pc_1766, %dec_label_pc_1382, %dec_label_pc_1310, %dec_label_pc_12c6
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  %90 = call i64 @__readfsqword(i64 40), !insn.addr !124
  %91 = icmp eq i64 %5, %90, !insn.addr !124
  store i64 %rax.0.reload, i64* %rax.1.reg2mem, !insn.addr !125
  br i1 %91, label %dec_label_pc_178e, label %dec_label_pc_1789, !insn.addr !125

dec_label_pc_1789:                                ; preds = %dec_label_pc_1777
  call void @__stack_chk_fail(), !insn.addr !126
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.1.reg2mem, !insn.addr !126
  br label %dec_label_pc_178e, !insn.addr !126

dec_label_pc_178e:                                ; preds = %dec_label_pc_1789, %dec_label_pc_1777
  %rax.1.reload = load i64, i64* %rax.1.reg2mem
  ret i64 %rax.1.reload, !insn.addr !127

; uselistorder directives
  uselistorder i64 %indvars.iv30.reload, { 1, 0 }
  uselistorder i64 %indvars.iv38.reload, { 1, 0 }
  uselistorder i64 %47, { 1, 0 }
  uselistorder i64 %41, { 1, 0 }
  uselistorder i64 %36, { 1, 0 }
  uselistorder i64* %30, { 0, 2, 1 }
  uselistorder i32 %reass.mul, { 1, 0 }
  uselistorder i32 %29, { 1, 0 }
  uselistorder %_IO_FILE* %14, { 2, 1, 0, 3, 4 }
  uselistorder i8*** %stack_var_-232, { 0, 2, 1 }
  uselistorder i32 %3, { 3, 2, 1, 0 }
  uselistorder i32 %2, { 2, 0, 1, 3 }
  uselistorder i64* %indvars.iv34.reg2mem, { 2, 1, 0 }
  uselistorder i32* %stack_var_-204.025.reg2mem, { 2, 1, 0 }
  uselistorder i32* %stack_var_-204.0.lcssa.reg2mem, { 2, 0, 1 }
  uselistorder i64* %indvars.iv.reg2mem, { 2, 1, 0 }
  uselistorder i64* %indvars.iv30.reg2mem, { 0, 2, 1 }
  uselistorder i64* %rax.0.reg2mem, { 0, 4, 3, 2, 1 }
  uselistorder i32* %0, { 2, 1, 0 }
  uselistorder i32 (i32)* @putchar, { 1, 0, 2 }
  uselistorder i32 0, { 3, 0, 1, 2 }
  uselistorder i32 4, { 1, 2, 0 }
  uselistorder i32 3, { 1, 0 }
  uselistorder i32 (%_IO_FILE*)* @fclose, { 1, 0, 2 }
  uselistorder i64 2, { 1, 0 }
  uselistorder i64 1, { 3, 4, 1, 2, 5, 0 }
  uselistorder i32 (i8*)* @puts, { 2, 1, 0, 3 }
  uselistorder i64 0, { 0, 2, 4, 1, 3, 7, 8, 9, 10, 11, 12, 13, 14, 16, 6, 5, 17, 15 }
  uselistorder label %dec_label_pc_1731.preheader, { 1, 0 }
  uselistorder label %dec_label_pc_1743, { 1, 0 }
  uselistorder label %dec_label_pc_16b5, { 1, 0 }
  uselistorder label %dec_label_pc_1675, { 1, 0 }
  uselistorder label %dec_label_pc_15ad, { 1, 0 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_179c:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !128

; uselistorder directives
  uselistorder i32 1, { 2, 14, 15, 17, 16, 18, 12, 11, 10, 9, 8, 7, 6, 5, 4, 3, 0, 1, 19, 13 }
}

declare void @free(i64*) local_unnamed_addr

declare i32 @putchar(i32) local_unnamed_addr

declare i32 @puts(i8*) local_unnamed_addr

declare i32 @fread(i64*, i32, i32, %_IO_FILE*) local_unnamed_addr

declare i32 @fclose(%_IO_FILE*) local_unnamed_addr

declare void @__stack_chk_fail() local_unnamed_addr

declare i64* @malloc(i32) local_unnamed_addr

declare %_IO_FILE* @fopen(i8*, i8*) local_unnamed_addr

declare i32 @__libc_start_main(i64, i32, i8**, void ()*, void ()*, void ()*) local_unnamed_addr

declare void @__gmon_start__() local_unnamed_addr

declare void @__cxa_finalize(i64*) local_unnamed_addr

declare i64 @__asm_hlt() local_unnamed_addr

declare i128 @__asm_pxor(i128, i128) local_unnamed_addr

declare i128 @__asm_cvtsi2sd(i32) local_unnamed_addr

declare i128 @__asm_movsd(i64) local_unnamed_addr

declare i128 @__asm_mulsd(i128, i128) local_unnamed_addr

declare i128 @__asm_addsd(i128, i128) local_unnamed_addr

declare i32 @__asm_cvttsd2si(i128) local_unnamed_addr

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
!30 = !{i64 4657}
!31 = !{i64 4660}
!32 = !{i64 4666}
!33 = !{i64 4670}
!34 = !{i64 4675}
!35 = !{i64 4683}
!36 = !{i64 4687}
!37 = !{i64 4691}
!38 = !{i64 4696}
!39 = !{i64 4704}
!40 = !{i64 4708}
!41 = !{i64 4712}
!42 = !{i64 4716}
!43 = !{i64 4721}
!44 = !{i64 4729}
!45 = !{i64 4733}
!46 = !{i64 4737}
!47 = !{i64 4742}
!48 = !{i64 4743}
!49 = !{i64 4763}
!50 = !{i64 4769}
!51 = !{i64 4776}
!52 = !{i64 4804}
!53 = !{i64 4816}
!54 = !{i64 4826}
!55 = !{i64 4831}
!56 = !{i64 4838}
!57 = !{i64 4842}
!58 = !{i64 4858}
!59 = !{i64 4870}
!60 = !{i64 4878}
!61 = !{i64 4890}
!62 = !{i64 4900}
!63 = !{i64 4932}
!64 = !{i64 4985}
!65 = !{i64 4992}
!66 = !{i64 5004}
!67 = !{i64 5019}
!68 = !{i64 5029}
!69 = !{i64 5048}
!70 = !{i64 5051}
!71 = !{i64 5054}
!72 = !{i64 5056}
!73 = !{i64 5068}
!74 = !{i64 5083}
!75 = !{i64 5132}
!76 = !{i64 5199}
!77 = !{i64 5214}
!78 = !{i64 5780}
!79 = !{i64 4756}
!80 = !{i64 4963}
!81 = !{i64 5242}
!82 = !{i64 5368}
!83 = !{i64 5372}
!84 = !{i64 5389}
!85 = !{i64 5412}
!86 = !{i64 5422}
!87 = !{i64 5245}
!88 = !{i64 5451}
!89 = !{i64 5457}
!90 = !{i64 5743}
!91 = !{i64 5555}
!92 = !{i64 5565}
!93 = !{i64 5568}
!94 = !{i64 5596}
!95 = !{i64 5599}
!96 = !{i64 5627}
!97 = !{i64 5633}
!98 = !{i64 5657}
!99 = !{i64 5659}
!100 = !{i64 5661}
!101 = !{i64 5666}
!102 = !{i64 5705}
!103 = !{i64 5714}
!104 = !{i64 5717}
!105 = !{i64 5755}
!106 = !{i64 5846}
!107 = !{i64 5849}
!108 = !{i64 5858}
!109 = !{i64 5864}
!110 = !{i64 5871}
!111 = !{i64 5877}
!112 = !{i64 5879}
!113 = !{i64 5882}
!114 = !{i64 5897}
!115 = !{i64 5906}
!116 = !{i64 5923}
!117 = !{i64 5925}
!118 = !{i64 5949}
!119 = !{i64 5960}
!120 = !{i64 5984}
!121 = !{i64 5842}
!122 = !{i64 5997}
!123 = !{i64 6002}
!124 = !{i64 6014}
!125 = !{i64 6023}
!126 = !{i64 6025}
!127 = !{i64 6040}
!128 = !{i64 6056}
