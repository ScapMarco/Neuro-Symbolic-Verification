source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

%_IO_FILE = type { i32 }

@global_var_618 = local_unnamed_addr constant [9 x i8] c"finalize\00"
@global_var_3008 = constant [15 x i8] c"\0ABook choice: \00"
@global_var_3017 = constant [20 x i8] c"Invalid book choice\00"
@global_var_3030 = constant [35 x i8] c"\0AEnter font size (default is 12): \00"
@global_var_3058 = constant [36 x i8] c"Enter line spacing (default is 1): \00"
@global_var_307e = constant [24 x i8] c"Error opening book file\00"
@global_var_3098 = constant [45 x i8] c"Please choose a book by entering its number:\00"
@global_var_30c5 = constant [20 x i8] c"1. The Great Gatsby\00"
@global_var_30d9 = constant [13 x i8] c"2. Moby Dick\00"
@global_var_30e6 = constant [23 x i8] c"3. Pride and Prejudice\00"
@global_var_30fd = constant [6 x i8] c"\0A\0A%s\0A\00"
@global_var_3103 = constant [7 x i8] c"by %s\0A\00"
@0 = external global i32
@global_var_5010 = global %_IO_FILE* null
@global_var_5018 = local_unnamed_addr global i8 0
@1 = internal constant [2 x i8] c"r\00"
@2 = constant i8* getelementptr inbounds ([2 x i8], [2 x i8]* @1, i64 0, i64 0)
@3 = internal constant [2 x i8] c"\0A\00"
@4 = constant i8* getelementptr inbounds ([2 x i8], [2 x i8]* @3, i64 0, i64 0)
@global_var_307c = constant [2 x i8] c"r\00"
@global_var_3096 = constant [2 x i8] c"\0A\00"

define i64 @_init() local_unnamed_addr {
dec_label_pc_1000:
  %rax.0.reg2mem = alloca i64, !insn.addr !0
  %0 = load i64, i64* inttoptr (i64 20456 to i64*), align 8, !insn.addr !1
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

define i32 @function_1120(i32 %c) local_unnamed_addr {
dec_label_pc_1120:
  %0 = call i32 @putchar(i32 %c), !insn.addr !8
  ret i32 %0, !insn.addr !8
}

define i32 @function_1130(i8* %s) local_unnamed_addr {
dec_label_pc_1130:
  %0 = call i32 @puts(i8* %s), !insn.addr !9
  ret i32 %0, !insn.addr !9
}

define i32 @function_1140(i64* %ptr, i32 %size, i32 %n, %_IO_FILE* %stream) local_unnamed_addr {
dec_label_pc_1140:
  %0 = call i32 @fread(i64* %ptr, i32 %size, i32 %n, %_IO_FILE* %stream), !insn.addr !10
  ret i32 %0, !insn.addr !10
}

define i32 @function_1150(%_IO_FILE* %stream) local_unnamed_addr {
dec_label_pc_1150:
  %0 = call i32 @fclose(%_IO_FILE* %stream), !insn.addr !11
  ret i32 %0, !insn.addr !11
}

define void @function_1160() local_unnamed_addr {
dec_label_pc_1160:
  call void @__stack_chk_fail(), !insn.addr !12
  ret void, !insn.addr !12
}

define i32 @function_1170(i8* %format, ...) local_unnamed_addr {
dec_label_pc_1170:
  %0 = call i32 (i8*, ...) @printf(i8* %format), !insn.addr !13
  ret i32 %0, !insn.addr !13
}

define i8* @function_1180(i8* %s, i32 %n, %_IO_FILE* %stream) local_unnamed_addr {
dec_label_pc_1180:
  %0 = call i8* @fgets(i8* %s, i32 %n, %_IO_FILE* %stream), !insn.addr !14
  ret i8* %0, !insn.addr !14
}

define i32 @function_1190(%_IO_FILE* %stream) local_unnamed_addr {
dec_label_pc_1190:
  %0 = call i32 @ftell(%_IO_FILE* %stream), !insn.addr !15
  ret i32 %0, !insn.addr !15
}

define i64* @function_11a0(i32 %size) local_unnamed_addr {
dec_label_pc_11a0:
  %0 = call i64* @malloc(i32 %size), !insn.addr !16
  ret i64* %0, !insn.addr !16
}

define i32 @function_11b0(%_IO_FILE* %stream, i32 %off, i32 %whence) local_unnamed_addr {
dec_label_pc_11b0:
  %0 = call i32 @fseek(%_IO_FILE* %stream, i32 %off, i32 %whence), !insn.addr !17
  ret i32 %0, !insn.addr !17
}

define %_IO_FILE* @function_11c0(i8* %filename, i8* %modes) local_unnamed_addr {
dec_label_pc_11c0:
  %0 = call %_IO_FILE* @fopen(i8* %filename, i8* %modes), !insn.addr !18
  ret %_IO_FILE* %0, !insn.addr !18
}

define i32 @function_11d0(i8* %nptr) local_unnamed_addr {
dec_label_pc_11d0:
  %0 = call i32 @atoi(i8* %nptr), !insn.addr !19
  ret i32 %0, !insn.addr !19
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
  ret i64 ptrtoint (%_IO_FILE** @global_var_5010 to i64), !insn.addr !22
}

define i64 @register_tm_clones() local_unnamed_addr {
dec_label_pc_1240:
  ret i64 0, !insn.addr !23
}

define i64 @__do_global_dtors_aux() local_unnamed_addr {
dec_label_pc_1280:
  %0 = alloca i64
  %1 = load i64, i64* %0
  %2 = load i8, i8* @global_var_5018, align 1, !insn.addr !24
  %3 = icmp eq i8 %2, 0, !insn.addr !24
  %4 = icmp eq i1 %3, false, !insn.addr !25
  br i1 %4, label %dec_label_pc_12b8, label %dec_label_pc_128d, !insn.addr !25

dec_label_pc_128d:                                ; preds = %dec_label_pc_1280
  %5 = load i64, i64* inttoptr (i64 20472 to i64*), align 8, !insn.addr !26
  %6 = icmp eq i64 %5, 0, !insn.addr !26
  br i1 %6, label %dec_label_pc_12a7, label %dec_label_pc_129b, !insn.addr !27

dec_label_pc_129b:                                ; preds = %dec_label_pc_128d
  %7 = load i64, i64* inttoptr (i64 20488 to i64*), align 8, !insn.addr !28
  %8 = inttoptr i64 %7 to i64*, !insn.addr !29
  call void @__cxa_finalize(i64* %8), !insn.addr !29
  br label %dec_label_pc_12a7, !insn.addr !29

dec_label_pc_12a7:                                ; preds = %dec_label_pc_129b, %dec_label_pc_128d
  %9 = call i64 @deregister_tm_clones(), !insn.addr !30
  store i8 1, i8* @global_var_5018, align 1, !insn.addr !31
  ret i64 %9, !insn.addr !32

dec_label_pc_12b8:                                ; preds = %dec_label_pc_1280
  ret i64 %1, !insn.addr !33

; uselistorder directives
  uselistorder i8* @global_var_5018, { 1, 0 }
}

define i64 @frame_dummy() local_unnamed_addr {
dec_label_pc_12c0:
  %0 = call i64 @register_tm_clones(), !insn.addr !34
  ret i64 %0, !insn.addr !34
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_12c9:
  %rax.1.reg2mem = alloca i64, !insn.addr !35
  %rax.0.reg2mem = alloca i64, !insn.addr !35
  %stack_var_-1568.1.reg2mem = alloca i32, !insn.addr !35
  %storemerge26.reg2mem = alloca i32, !insn.addr !35
  %stack_var_-1568.0.reg2mem = alloca i32, !insn.addr !35
  %storemerge7.reg2mem = alloca i32, !insn.addr !35
  %.reg2mem9 = alloca i8*, !insn.addr !35
  %.reg2mem = alloca i8, !insn.addr !35
  %stack_var_-754 = alloca i64, align 8
  %stack_var_-88 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !36
  %1 = call i64 @display_menu(), !insn.addr !37
  %2 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([15 x i8], [15 x i8]* @global_var_3008, i64 0, i64 0)), !insn.addr !38
  %3 = load %_IO_FILE*, %_IO_FILE** @global_var_5010, align 8, !insn.addr !39
  %4 = bitcast i64* %stack_var_-88 to i8*, !insn.addr !40
  %5 = call i8* @fgets(i8* nonnull %4, i32 50, %_IO_FILE* %3), !insn.addr !40
  %6 = call i32 @atoi(i8* nonnull %4), !insn.addr !41
  %.off = add i32 %6, -1
  %7 = icmp ult i32 %.off, 3
  br i1 %7, label %dec_label_pc_1b9c, label %dec_label_pc_1b7e, !insn.addr !42

dec_label_pc_1b7e:                                ; preds = %dec_label_pc_12c9
  %8 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([20 x i8], [20 x i8]* @global_var_3017, i64 0, i64 0)), !insn.addr !43
  store i64 1, i64* %rax.0.reg2mem, !insn.addr !44
  br label %dec_label_pc_20d2, !insn.addr !44

dec_label_pc_1b9c:                                ; preds = %dec_label_pc_12c9
  %9 = call i64 @display_book(), !insn.addr !45
  %10 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([35 x i8], [35 x i8]* @global_var_3030, i64 0, i64 0)), !insn.addr !46
  %11 = load %_IO_FILE*, %_IO_FILE** @global_var_5010, align 8, !insn.addr !47
  %12 = call i8* @fgets(i8* nonnull %4, i32 50, %_IO_FILE* %11), !insn.addr !48
  %13 = call i32 @atoi(i8* nonnull %4), !insn.addr !49
  %14 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([36 x i8], [36 x i8]* @global_var_3058, i64 0, i64 0)), !insn.addr !50
  %15 = load %_IO_FILE*, %_IO_FILE** @global_var_5010, align 8, !insn.addr !51
  %16 = call i8* @fgets(i8* nonnull %4, i32 50, %_IO_FILE* %15), !insn.addr !52
  %17 = call i32 @atoi(i8* nonnull %4), !insn.addr !53
  %18 = bitcast i64* %stack_var_-754 to i8*, !insn.addr !54
  %19 = call %_IO_FILE* @fopen(i8* nonnull %18, i8* getelementptr inbounds ([2 x i8], [2 x i8]* @global_var_307c, i64 0, i64 0)), !insn.addr !54
  %20 = icmp eq %_IO_FILE* %19, null, !insn.addr !55
  %21 = icmp eq i1 %20, false, !insn.addr !56
  br i1 %21, label %dec_label_pc_1f0c, label %dec_label_pc_1eee, !insn.addr !56

dec_label_pc_1eee:                                ; preds = %dec_label_pc_1b9c
  %22 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([24 x i8], [24 x i8]* @global_var_307e, i64 0, i64 0)), !insn.addr !57
  store i64 1, i64* %rax.0.reg2mem, !insn.addr !58
  br label %dec_label_pc_20d2, !insn.addr !58

dec_label_pc_1f0c:                                ; preds = %dec_label_pc_1b9c
  %23 = call i32 @fseek(%_IO_FILE* %19, i32 0, i32 2), !insn.addr !59
  %24 = call i32 @ftell(%_IO_FILE* %19), !insn.addr !60
  %25 = call i32 @fseek(%_IO_FILE* %19, i32 0, i32 0), !insn.addr !61
  %26 = add i32 %24, 1, !insn.addr !62
  %27 = call i64* @malloc(i32 %26), !insn.addr !63
  %28 = ptrtoint i64* %27 to i64, !insn.addr !63
  %29 = call i32 @fread(i64* %27, i32 %24, i32 1, %_IO_FILE* %19), !insn.addr !64
  %30 = sext i32 %24 to i64, !insn.addr !65
  %31 = add i64 %28, %30, !insn.addr !66
  %32 = inttoptr i64 %31 to i8*, !insn.addr !67
  store i8 0, i8* %32, align 1, !insn.addr !67
  %33 = call i32 @fclose(%_IO_FILE* %19), !insn.addr !68
  %34 = call i32 @puts(i8* getelementptr inbounds ([2 x i8], [2 x i8]* @global_var_3096, i64 0, i64 0)), !insn.addr !69
  %35 = bitcast i64* %27 to i8*, !insn.addr !70
  %36 = load i8, i8* %35, align 1, !insn.addr !70
  %37 = icmp eq i8 %36, 0, !insn.addr !71
  %38 = icmp eq i1 %37, false, !insn.addr !72
  br i1 %38, label %dec_label_pc_1fd7.lr.ph, label %dec_label_pc_20be, !insn.addr !72

dec_label_pc_1fd7.lr.ph:                          ; preds = %dec_label_pc_1f0c
  %39 = icmp slt i32 %17, 1
  store i8 %36, i8* %.reg2mem
  store i8* %35, i8** %.reg2mem9
  store i32 0, i32* %storemerge7.reg2mem
  br label %dec_label_pc_1fd7

dec_label_pc_1fd7:                                ; preds = %dec_label_pc_1fd7.lr.ph, %dec_label_pc_2099
  %storemerge7.reload = load i32, i32* %storemerge7.reg2mem
  %.reload = load i8, i8* %.reg2mem
  %40 = icmp eq i8 %.reload, 60, !insn.addr !73
  %41 = icmp eq i1 %40, false, !insn.addr !74
  store i32 %storemerge7.reload, i32* %stack_var_-1568.0.reg2mem, !insn.addr !74
  br i1 %41, label %dec_label_pc_2034, label %dec_label_pc_1ffa, !insn.addr !74

dec_label_pc_1ffa:                                ; preds = %dec_label_pc_1fd7, %dec_label_pc_1ffa
  %stack_var_-1568.0.reload = load i32, i32* %stack_var_-1568.0.reg2mem
  %42 = sext i32 %stack_var_-1568.0.reload to i64, !insn.addr !75
  %43 = add i64 %42, %28, !insn.addr !76
  %44 = inttoptr i64 %43 to i8*, !insn.addr !77
  %45 = load i8, i8* %44, align 1, !insn.addr !77
  %46 = icmp ne i8 %45, 62, !insn.addr !78
  %47 = icmp eq i8 %45, 0, !insn.addr !79
  %48 = icmp eq i1 %47, false, !insn.addr !80
  %or.cond = icmp eq i1 %46, %48
  %49 = add i32 %stack_var_-1568.0.reload, 1, !insn.addr !81
  store i32 %49, i32* %stack_var_-1568.0.reg2mem, !insn.addr !82
  store i32 %stack_var_-1568.0.reload, i32* %stack_var_-1568.1.reg2mem, !insn.addr !82
  br i1 %or.cond, label %dec_label_pc_1ffa, label %dec_label_pc_2099, !insn.addr !82

dec_label_pc_2034:                                ; preds = %dec_label_pc_1fd7
  %.reload10 = load i8*, i8** %.reg2mem9
  %50 = sext i8 %.reload to i32, !insn.addr !83
  %51 = call i32 @putchar(i32 %50), !insn.addr !84
  %52 = load i8, i8* %.reload10, align 1, !insn.addr !85
  %53 = icmp eq i8 %52, 10, !insn.addr !86
  %54 = icmp eq i1 %53, false, !insn.addr !87
  %brmerge = or i1 %39, %54
  store i32 0, i32* %storemerge26.reg2mem, !insn.addr !87
  store i32 %storemerge7.reload, i32* %stack_var_-1568.1.reg2mem, !insn.addr !87
  br i1 %brmerge, label %dec_label_pc_2099, label %dec_label_pc_207a, !insn.addr !87

dec_label_pc_207a:                                ; preds = %dec_label_pc_2034, %dec_label_pc_207a
  %storemerge26.reload = load i32, i32* %storemerge26.reg2mem
  %55 = call i32 @putchar(i32 10), !insn.addr !88
  %56 = add nuw nsw i32 %storemerge26.reload, 1, !insn.addr !89
  %exitcond = icmp eq i32 %56, %17
  store i32 %56, i32* %storemerge26.reg2mem, !insn.addr !90
  store i32 %storemerge7.reload, i32* %stack_var_-1568.1.reg2mem, !insn.addr !90
  br i1 %exitcond, label %dec_label_pc_2099, label %dec_label_pc_207a, !insn.addr !90

dec_label_pc_2099:                                ; preds = %dec_label_pc_1ffa, %dec_label_pc_207a, %dec_label_pc_2034
  %stack_var_-1568.1.reload = load i32, i32* %stack_var_-1568.1.reg2mem
  %57 = add i32 %stack_var_-1568.1.reload, 1, !insn.addr !91
  %58 = sext i32 %57 to i64, !insn.addr !92
  %59 = add i64 %58, %28, !insn.addr !93
  %60 = inttoptr i64 %59 to i8*, !insn.addr !70
  %61 = load i8, i8* %60, align 1, !insn.addr !70
  %62 = icmp eq i8 %61, 0, !insn.addr !71
  %63 = icmp eq i1 %62, false, !insn.addr !72
  store i8 %61, i8* %.reg2mem, !insn.addr !72
  store i8* %60, i8** %.reg2mem9, !insn.addr !72
  store i32 %57, i32* %storemerge7.reg2mem, !insn.addr !72
  br i1 %63, label %dec_label_pc_1fd7, label %dec_label_pc_20be, !insn.addr !72

dec_label_pc_20be:                                ; preds = %dec_label_pc_2099, %dec_label_pc_1f0c
  call void @free(i64* %27), !insn.addr !94
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !95
  br label %dec_label_pc_20d2, !insn.addr !95

dec_label_pc_20d2:                                ; preds = %dec_label_pc_20be, %dec_label_pc_1eee, %dec_label_pc_1b7e
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  %64 = call i64 @__readfsqword(i64 40), !insn.addr !96
  %65 = icmp eq i64 %0, %64, !insn.addr !96
  store i64 %rax.0.reload, i64* %rax.1.reg2mem, !insn.addr !97
  br i1 %65, label %dec_label_pc_20e6, label %dec_label_pc_20e1, !insn.addr !97

dec_label_pc_20e1:                                ; preds = %dec_label_pc_20d2
  call void @__stack_chk_fail(), !insn.addr !98
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.1.reg2mem, !insn.addr !98
  br label %dec_label_pc_20e6, !insn.addr !98

dec_label_pc_20e6:                                ; preds = %dec_label_pc_20e1, %dec_label_pc_20d2
  %rax.1.reload = load i64, i64* %rax.1.reg2mem
  ret i64 %rax.1.reload, !insn.addr !99

; uselistorder directives
  uselistorder i64* %27, { 1, 0, 2, 3 }
  uselistorder %_IO_FILE* %19, { 0, 1, 4, 3, 2, 5 }
  uselistorder i32 %17, { 1, 0 }
  uselistorder i8* %.reg2mem, { 1, 0, 2 }
  uselistorder i8** %.reg2mem9, { 1, 0, 2 }
  uselistorder i32* %storemerge7.reg2mem, { 1, 0, 2 }
  uselistorder i32* %stack_var_-1568.0.reg2mem, { 2, 0, 1 }
  uselistorder i32* %storemerge26.reg2mem, { 2, 0, 1 }
  uselistorder i32* %stack_var_-1568.1.reg2mem, { 0, 2, 3, 1 }
  uselistorder i64* %rax.0.reg2mem, { 0, 3, 2, 1 }
  uselistorder i32 (i32)* @putchar, { 1, 0, 2 }
  uselistorder i8 0, { 3, 1, 0, 4, 5, 2 }
  uselistorder i32 (%_IO_FILE*, i32, i32)* @fseek, { 1, 0, 2 }
  uselistorder i1 false, { 4, 2, 1, 3, 0, 5, 6 }
  uselistorder i64 1, { 1, 0 }
  uselistorder i32 (i8*)* @atoi, { 2, 0, 1, 3 }
  uselistorder i8* (i8*, i32, %_IO_FILE*)* @fgets, { 1, 2, 0, 3 }
  uselistorder %_IO_FILE** @global_var_5010, { 3, 2, 1, 0 }
  uselistorder label %dec_label_pc_2099, { 1, 2, 0 }
  uselistorder label %dec_label_pc_207a, { 1, 0 }
  uselistorder label %dec_label_pc_1ffa, { 1, 0 }
  uselistorder label %dec_label_pc_1fd7, { 1, 0 }
}

define i64 @display_menu() local_unnamed_addr {
dec_label_pc_20ec:
  %0 = call i32 @puts(i8* getelementptr inbounds ([45 x i8], [45 x i8]* @global_var_3098, i64 0, i64 0)), !insn.addr !100
  %1 = call i32 @puts(i8* getelementptr inbounds ([20 x i8], [20 x i8]* @global_var_30c5, i64 0, i64 0)), !insn.addr !101
  %2 = call i32 @puts(i8* getelementptr inbounds ([13 x i8], [13 x i8]* @global_var_30d9, i64 0, i64 0)), !insn.addr !102
  %3 = call i32 @puts(i8* getelementptr inbounds ([23 x i8], [23 x i8]* @global_var_30e6, i64 0, i64 0)), !insn.addr !103
  %4 = sext i32 %3 to i64, !insn.addr !103
  ret i64 %4, !insn.addr !104

; uselistorder directives
  uselistorder i32 (i8*)* @puts, { 4, 3, 2, 1, 0, 5 }
}

define i64 @display_book() local_unnamed_addr {
dec_label_pc_2133:
  %stack_var_58 = alloca i64, align 8
  %stack_var_8 = alloca i64, align 8
  %0 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([6 x i8], [6 x i8]* @global_var_30fd, i64 0, i64 0), i64* nonnull %stack_var_8), !insn.addr !105
  %1 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([7 x i8], [7 x i8]* @global_var_3103, i64 0, i64 0), i64* nonnull %stack_var_58), !insn.addr !106
  %2 = sext i32 %1 to i64, !insn.addr !106
  ret i64 %2, !insn.addr !107

; uselistorder directives
  uselistorder i32 (i8*, ...)* @printf, { 2, 1, 5, 4, 3, 6, 0, 7 }
  uselistorder i64 0, { 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 0, 2, 3, 23, 24, 4, 5, 25, 26, 27, 28, 29, 30, 31, 32, 33, 6, 1, 34, 7, 8, 9, 10 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_2174:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !108

; uselistorder directives
  uselistorder i32 1, { 1, 14, 13, 19, 18, 20, 11, 12, 21, 16, 15, 9, 8, 7, 6, 5, 4, 3, 2, 0, 17, 10 }
}

declare void @free(i64*) local_unnamed_addr

declare i32 @putchar(i32) local_unnamed_addr

declare i32 @puts(i8*) local_unnamed_addr

declare i32 @fread(i64*, i32, i32, %_IO_FILE*) local_unnamed_addr

declare i32 @fclose(%_IO_FILE*) local_unnamed_addr

declare void @__stack_chk_fail() local_unnamed_addr

declare i32 @printf(i8*, ...) local_unnamed_addr

declare i8* @fgets(i8*, i32, %_IO_FILE*) local_unnamed_addr

declare i32 @ftell(%_IO_FILE*) local_unnamed_addr

declare i64* @malloc(i32) local_unnamed_addr

declare i32 @fseek(%_IO_FILE*, i32, i32) local_unnamed_addr

declare %_IO_FILE* @fopen(i8*, i8*) local_unnamed_addr

declare i32 @atoi(i8*) local_unnamed_addr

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
!36 = !{i64 4825}
!37 = !{i64 6953}
!38 = !{i64 6973}
!39 = !{i64 6978}
!40 = !{i64 6997}
!41 = !{i64 7009}
!42 = !{i64 7027}
!43 = !{i64 7053}
!44 = !{i64 7063}
!45 = !{i64 7734}
!46 = !{i64 7761}
!47 = !{i64 7766}
!48 = !{i64 7785}
!49 = !{i64 7797}
!50 = !{i64 7823}
!51 = !{i64 7828}
!52 = !{i64 7847}
!53 = !{i64 7859}
!54 = !{i64 7896}
!55 = !{i64 7908}
!56 = !{i64 7916}
!57 = !{i64 7933}
!58 = !{i64 7943}
!59 = !{i64 7968}
!60 = !{i64 7983}
!61 = !{i64 8014}
!62 = !{i64 8025}
!63 = !{i64 8033}
!64 = !{i64 8079}
!65 = !{i64 8090}
!66 = !{i64 8100}
!67 = !{i64 8103}
!68 = !{i64 8116}
!69 = !{i64 8131}
!70 = !{i64 8371}
!71 = !{i64 8374}
!72 = !{i64 8376}
!73 = !{i64 8173}
!74 = !{i64 8175}
!75 = !{i64 8192}
!76 = !{i64 8202}
!77 = !{i64 8205}
!78 = !{i64 8208}
!79 = !{i64 8238}
!80 = !{i64 8240}
!81 = !{i64 8179}
!82 = !{i64 8210}
!83 = !{i64 8269}
!84 = !{i64 8271}
!85 = !{i64 8295}
!86 = !{i64 8298}
!87 = !{i64 8300}
!88 = !{i64 8319}
!89 = !{i64 8324}
!90 = !{i64 8343}
!91 = !{i64 8345}
!92 = !{i64 8358}
!93 = !{i64 8368}
!94 = !{i64 8392}
!95 = !{i64 8397}
!96 = !{i64 8406}
!97 = !{i64 8415}
!98 = !{i64 8417}
!99 = !{i64 8427}
!100 = !{i64 8446}
!101 = !{i64 8461}
!102 = !{i64 8476}
!103 = !{i64 8491}
!104 = !{i64 8498}
!105 = !{i64 8526}
!106 = !{i64 8553}
!107 = !{i64 8560}
!108 = !{i64 8576}
