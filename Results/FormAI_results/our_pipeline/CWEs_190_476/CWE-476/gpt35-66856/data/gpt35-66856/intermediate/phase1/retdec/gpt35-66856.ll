source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

%__dirstream = type { i32 }
%stat = type { i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32 }
%dirent = type { i32, i32, i16, i8, [256 x i8] }

@global_var_4010 = global i64 0
@global_var_2008 = constant [36 x i8] c"Error: Unable to open directory %s\0A\00"
@global_var_202c = constant [6 x i8] c"%s/%s\00"
@global_var_2034 = constant [3 x i8] c"..\00"
@global_var_2037 = local_unnamed_addr constant i64 18662011970453570
@global_var_2039 = local_unnamed_addr constant [3 x i8] c"KB\00"
@global_var_203c = local_unnamed_addr constant [3 x i8] c"MB\00"
@global_var_203f = local_unnamed_addr constant [3 x i8] c"GB\00"
@global_var_2042 = local_unnamed_addr constant [3 x i8] c"TB\00"
@global_var_3ff = global i64 0
@global_var_2045 = constant [8 x i8] c"%lld %s\00"
@global_var_204d = constant [28 x i8] c"Usage: %s <Directory Path>\0A\00"
@0 = external global i32
@1 = internal constant [2 x i8] c".\00"
@2 = constant i8* getelementptr inbounds ([2 x i8], [2 x i8]* @1, i64 0, i64 0)
@global_var_400 = global i32 0
@global_var_2032 = constant [2 x i8] c".\00"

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

define void @function_10f0(i64* %d) local_unnamed_addr {
dec_label_pc_10f0:
  call void @__cxa_finalize(i64* %d), !insn.addr !6
  ret void, !insn.addr !6
}

define void @function_1100(i64* %ptr) local_unnamed_addr {
dec_label_pc_1100:
  call void @free(i64* %ptr), !insn.addr !7
  ret void, !insn.addr !7
}

define i32 @function_1110(i8* %s) local_unnamed_addr {
dec_label_pc_1110:
  %0 = call i32 @puts(i8* %s), !insn.addr !8
  ret i32 %0, !insn.addr !8
}

define %__dirstream* @function_1120(i8* %name) local_unnamed_addr {
dec_label_pc_1120:
  %0 = call %__dirstream* @opendir(i8* %name), !insn.addr !9
  ret %__dirstream* %0, !insn.addr !9
}

define i32 @function_1130(i8* %s) local_unnamed_addr {
dec_label_pc_1130:
  %0 = call i32 @strlen(i8* %s), !insn.addr !10
  ret i32 %0, !insn.addr !10
}

define void @function_1140() local_unnamed_addr {
dec_label_pc_1140:
  call void @__stack_chk_fail(), !insn.addr !11
  ret void, !insn.addr !11
}

define i32 @function_1150(i8* %format, ...) local_unnamed_addr {
dec_label_pc_1150:
  %0 = call i32 (i8*, ...) @printf(i8* %format), !insn.addr !12
  ret i32 %0, !insn.addr !12
}

define i32 @function_1160(%__dirstream* %dirp) local_unnamed_addr {
dec_label_pc_1160:
  %0 = call i32 @closedir(%__dirstream* %dirp), !insn.addr !13
  ret i32 %0, !insn.addr !13
}

define i32 @function_1170(i8* %s1, i8* %s2) local_unnamed_addr {
dec_label_pc_1170:
  %0 = call i32 @strcmp(i8* %s1, i8* %s2), !insn.addr !14
  ret i32 %0, !insn.addr !14
}

define i32 @function_1180(i8* %file, %stat* %buf) local_unnamed_addr {
dec_label_pc_1180:
  %0 = call i32 @stat(i8* %file, %stat* %buf), !insn.addr !15
  ret i32 %0, !insn.addr !15
}

define %dirent* @function_1190(%__dirstream* %dirp) local_unnamed_addr {
dec_label_pc_1190:
  %0 = call %dirent* @readdir(%__dirstream* %dirp), !insn.addr !16
  ret %dirent* %0, !insn.addr !16
}

define i64* @function_11a0(i32 %size) local_unnamed_addr {
dec_label_pc_11a0:
  %0 = call i64* @malloc(i32 %size), !insn.addr !17
  ret i64* %0, !insn.addr !17
}

define i32 @function_11b0(i8* %s, i8* %format, ...) local_unnamed_addr {
dec_label_pc_11b0:
  %0 = call i32 (i8*, i8*, ...) @sprintf(i8* %s, i8* %format), !insn.addr !18
  ret i32 %0, !insn.addr !18
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_11c0:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !19
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !19
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !19
  %3 = call i32 @__libc_start_main(i64 5628, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !19
  %4 = call i64 @__asm_hlt(), !insn.addr !20
  unreachable, !insn.addr !20
}

define i64 @deregister_tm_clones() local_unnamed_addr {
dec_label_pc_11f0:
  ret i64 ptrtoint (i64* @global_var_4010 to i64), !insn.addr !21
}

define i64 @register_tm_clones() local_unnamed_addr {
dec_label_pc_1220:
  ret i64 0, !insn.addr !22
}

define i64 @__do_global_dtors_aux() local_unnamed_addr {
dec_label_pc_1260:
  %0 = alloca i64
  %1 = load i64, i64* %0
  %2 = load i8, i8* bitcast (i64* @global_var_4010 to i8*), align 8, !insn.addr !23
  %3 = icmp eq i8 %2, 0, !insn.addr !23
  %4 = icmp eq i1 %3, false, !insn.addr !24
  br i1 %4, label %dec_label_pc_1298, label %dec_label_pc_126d, !insn.addr !24

dec_label_pc_126d:                                ; preds = %dec_label_pc_1260
  %5 = load i64, i64* inttoptr (i64 16376 to i64*), align 8, !insn.addr !25
  %6 = icmp eq i64 %5, 0, !insn.addr !25
  br i1 %6, label %dec_label_pc_1287, label %dec_label_pc_127b, !insn.addr !26

dec_label_pc_127b:                                ; preds = %dec_label_pc_126d
  %7 = load i64, i64* inttoptr (i64 16392 to i64*), align 8, !insn.addr !27
  %8 = inttoptr i64 %7 to i64*, !insn.addr !28
  call void @__cxa_finalize(i64* %8), !insn.addr !28
  br label %dec_label_pc_1287, !insn.addr !28

dec_label_pc_1287:                                ; preds = %dec_label_pc_127b, %dec_label_pc_126d
  %9 = call i64 @deregister_tm_clones(), !insn.addr !29
  store i8 1, i8* bitcast (i64* @global_var_4010 to i8*), align 8, !insn.addr !30
  ret i64 %9, !insn.addr !31

dec_label_pc_1298:                                ; preds = %dec_label_pc_1260
  ret i64 %1, !insn.addr !32
}

define i64 @frame_dummy() local_unnamed_addr {
dec_label_pc_12a0:
  %0 = call i64 @register_tm_clones(), !insn.addr !33
  ret i64 %0, !insn.addr !33
}

define i64 @is_regular_file(i64 %arg1) local_unnamed_addr {
dec_label_pc_12a9:
  %0 = alloca i32
  %rax.0.reg2mem = alloca i64, !insn.addr !34
  %1 = load i32, i32* %0
  %stack_var_-168 = alloca i64, align 8
  %2 = call i64 @__readfsqword(i64 40), !insn.addr !35
  %3 = inttoptr i64 %arg1 to i8*, !insn.addr !36
  %4 = bitcast i64* %stack_var_-168 to %stat*, !insn.addr !36
  %5 = call i32 @stat(i8* %3, %stat* nonnull %4), !insn.addr !36
  %6 = and i32 %1, 61440, !insn.addr !37
  %7 = zext i32 %6 to i64, !insn.addr !37
  %8 = icmp eq i32 %6, 32768, !insn.addr !38
  %9 = zext i1 %8 to i64, !insn.addr !39
  %10 = or i64 %9, %7, !insn.addr !39
  %11 = call i64 @__readfsqword(i64 40), !insn.addr !40
  %12 = icmp eq i64 %2, %11, !insn.addr !40
  store i64 %10, i64* %rax.0.reg2mem, !insn.addr !41
  br i1 %12, label %dec_label_pc_130e, label %dec_label_pc_1309, !insn.addr !41

dec_label_pc_1309:                                ; preds = %dec_label_pc_12a9
  call void @__stack_chk_fail(), !insn.addr !42
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !42
  br label %dec_label_pc_130e, !insn.addr !42

dec_label_pc_130e:                                ; preds = %dec_label_pc_1309, %dec_label_pc_12a9
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !43
}

define i64 @get_directory_size(i64 %arg1) local_unnamed_addr {
dec_label_pc_1310:
  %0 = alloca i64
  %rax.0.reg2mem = alloca i64, !insn.addr !44
  %storemerge.reg2mem = alloca i64, !insn.addr !44
  %stack_var_-216.1.ph.reg2mem = alloca i64, !insn.addr !44
  %stack_var_-216.0.reg2mem = alloca i64, !insn.addr !44
  %1 = load i64, i64* %0
  %stack_var_-184 = alloca i64, align 8
  %2 = call i64 @__readfsqword(i64 40), !insn.addr !45
  %3 = inttoptr i64 %arg1 to i8*, !insn.addr !46
  %4 = call %__dirstream* @opendir(i8* %3), !insn.addr !46
  %5 = icmp eq %__dirstream* %4, null, !insn.addr !47
  %6 = icmp eq i1 %5, false, !insn.addr !48
  br i1 %6, label %dec_label_pc_14c5.preheader, label %dec_label_pc_1365, !insn.addr !48

dec_label_pc_14c5.preheader:                      ; preds = %dec_label_pc_1310
  %7 = bitcast i64* %stack_var_-184 to %stat*
  store i64 0, i64* %stack_var_-216.1.ph.reg2mem
  br label %dec_label_pc_14c5.outer

dec_label_pc_1365:                                ; preds = %dec_label_pc_1310
  %8 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([36 x i8], [36 x i8]* @global_var_2008, i64 0, i64 0), i8* %3), !insn.addr !49
  store i64 0, i64* %storemerge.reg2mem, !insn.addr !50
  br label %dec_label_pc_14ff, !insn.addr !50

dec_label_pc_138d:                                ; preds = %dec_label_pc_14c5
  %9 = ptrtoint %dirent* %39 to i64
  %10 = call i32 @strlen(i8* %3), !insn.addr !51
  %11 = add i64 %9, 19, !insn.addr !52
  %12 = inttoptr i64 %11 to i8*
  %13 = call i32 @strlen(i8* %12), !insn.addr !53
  %14 = add i32 %10, 2, !insn.addr !54
  %15 = add i32 %14, %13, !insn.addr !55
  %16 = call i64* @malloc(i32 %15), !insn.addr !56
  %17 = icmp eq i64* %16, null, !insn.addr !57
  br i1 %17, label %dec_label_pc_14c5, label %dec_label_pc_13e1, !insn.addr !58

dec_label_pc_13e1:                                ; preds = %dec_label_pc_138d
  %18 = bitcast i64* %16 to i8*
  %19 = call i32 (i8*, i8*, ...) @sprintf(i8* %18, i8* getelementptr inbounds ([6 x i8], [6 x i8]* @global_var_202c, i64 0, i64 0), i8* %3, i8* %12), !insn.addr !59
  %20 = call i32 @strcmp(i8* %12, i8* getelementptr inbounds ([2 x i8], [2 x i8]* @global_var_2032, i64 0, i64 0)), !insn.addr !60
  %21 = icmp eq i32 %20, 0, !insn.addr !61
  store i64 %stack_var_-216.1.ph.reload, i64* %stack_var_-216.0.reg2mem, !insn.addr !62
  br i1 %21, label %dec_label_pc_14b6, label %dec_label_pc_1433, !insn.addr !62

dec_label_pc_1433:                                ; preds = %dec_label_pc_13e1
  %22 = call i32 @strcmp(i8* %12, i8* getelementptr inbounds ([3 x i8], [3 x i8]* @global_var_2034, i64 0, i64 0)), !insn.addr !63
  %23 = icmp eq i32 %22, 0, !insn.addr !64
  store i64 %stack_var_-216.1.ph.reload, i64* %stack_var_-216.0.reg2mem, !insn.addr !65
  br i1 %23, label %dec_label_pc_14b6, label %dec_label_pc_1454, !insn.addr !65

dec_label_pc_1454:                                ; preds = %dec_label_pc_1433
  %24 = ptrtoint i64* %16 to i64, !insn.addr !66
  %25 = call i64 @is_regular_file(i64 %24), !insn.addr !67
  %26 = trunc i64 %25 to i8, !insn.addr !68
  %27 = icmp eq i8 %26, 0, !insn.addr !68
  br i1 %27, label %dec_label_pc_1491, label %dec_label_pc_1467, !insn.addr !69

dec_label_pc_1467:                                ; preds = %dec_label_pc_1454
  %28 = call i32 @stat(i8* %18, %stat* nonnull %7), !insn.addr !70
  %29 = icmp eq i32 %28, 0, !insn.addr !71
  %30 = icmp eq i1 %29, false, !insn.addr !72
  %31 = select i1 %30, i64 0, i64 %1
  %spec.select = add i64 %31, %stack_var_-216.1.ph.reload
  store i64 %spec.select, i64* %stack_var_-216.0.reg2mem
  br label %dec_label_pc_14b6

dec_label_pc_1491:                                ; preds = %dec_label_pc_1454
  %32 = add i64 %9, 18, !insn.addr !73
  %33 = inttoptr i64 %32 to i8*, !insn.addr !73
  %34 = load i8, i8* %33, align 1, !insn.addr !73
  %35 = icmp eq i8 %34, 4, !insn.addr !74
  %36 = icmp eq i1 %35, false, !insn.addr !75
  store i64 %stack_var_-216.1.ph.reload, i64* %stack_var_-216.0.reg2mem, !insn.addr !75
  br i1 %36, label %dec_label_pc_14b6, label %dec_label_pc_14a0, !insn.addr !75

dec_label_pc_14a0:                                ; preds = %dec_label_pc_1491
  %37 = call i64 @get_directory_size(i64 %24), !insn.addr !76
  %38 = add i64 %37, %stack_var_-216.1.ph.reload, !insn.addr !77
  store i64 %38, i64* %stack_var_-216.0.reg2mem, !insn.addr !77
  br label %dec_label_pc_14b6, !insn.addr !77

dec_label_pc_14b6:                                ; preds = %dec_label_pc_1467, %dec_label_pc_14a0, %dec_label_pc_1491, %dec_label_pc_1433, %dec_label_pc_13e1
  %stack_var_-216.0.reload = load i64, i64* %stack_var_-216.0.reg2mem
  call void @free(i64* nonnull %16), !insn.addr !78
  store i64 %stack_var_-216.0.reload, i64* %stack_var_-216.1.ph.reg2mem, !insn.addr !78
  br label %dec_label_pc_14c5.outer, !insn.addr !78

dec_label_pc_14c5.outer:                          ; preds = %dec_label_pc_14c5.preheader, %dec_label_pc_14b6
  %stack_var_-216.1.ph.reload = load i64, i64* %stack_var_-216.1.ph.reg2mem
  br label %dec_label_pc_14c5

dec_label_pc_14c5:                                ; preds = %dec_label_pc_14c5.outer, %dec_label_pc_138d
  %39 = call %dirent* @readdir(%__dirstream* %4), !insn.addr !79
  %40 = icmp eq %dirent* %39, null, !insn.addr !80
  %41 = icmp eq i1 %40, false, !insn.addr !81
  br i1 %41, label %dec_label_pc_138d, label %dec_label_pc_14e9, !insn.addr !81

dec_label_pc_14e9:                                ; preds = %dec_label_pc_14c5
  %42 = call i32 @closedir(%__dirstream* %4), !insn.addr !82
  store i64 %stack_var_-216.1.ph.reload, i64* %storemerge.reg2mem, !insn.addr !83
  br label %dec_label_pc_14ff, !insn.addr !83

dec_label_pc_14ff:                                ; preds = %dec_label_pc_14e9, %dec_label_pc_1365
  %storemerge.reload = load i64, i64* %storemerge.reg2mem
  %43 = call i64 @__readfsqword(i64 40), !insn.addr !84
  %44 = icmp eq i64 %2, %43, !insn.addr !84
  store i64 %storemerge.reload, i64* %rax.0.reg2mem, !insn.addr !85
  br i1 %44, label %dec_label_pc_1513, label %dec_label_pc_150e, !insn.addr !85

dec_label_pc_150e:                                ; preds = %dec_label_pc_14ff
  call void @__stack_chk_fail(), !insn.addr !86
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !86
  br label %dec_label_pc_1513, !insn.addr !86

dec_label_pc_1513:                                ; preds = %dec_label_pc_150e, %dec_label_pc_14ff
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !87

; uselistorder directives
  uselistorder i64 %stack_var_-216.1.ph.reload, { 0, 3, 4, 1, 5, 2 }
  uselistorder i8* %3, { 1, 2, 0, 3 }
  uselistorder i64* %stack_var_-216.0.reg2mem, { 0, 2, 3, 1, 4, 5 }
  uselistorder i64* %storemerge.reg2mem, { 0, 2, 1 }
  uselistorder i32 (i8*, %stat*)* @stat, { 1, 0, 2 }
  uselistorder i32 (i8*, i8*)* @strcmp, { 1, 0, 2 }
  uselistorder i32 (i8*)* @strlen, { 1, 0, 2 }
  uselistorder i1 false, { 2, 0, 1, 3, 4 }
  uselistorder label %dec_label_pc_14c5.outer, { 1, 0 }
  uselistorder label %dec_label_pc_14b6, { 1, 2, 0, 3, 4 }
}

define i64 @format_size(i64 %arg1) local_unnamed_addr {
dec_label_pc_1519:
  %rax.0.reg2mem = alloca i64, !insn.addr !88
  %storemerge.lcssa.reg2mem = alloca i64, !insn.addr !88
  %stack_var_-80.0.lcssa.reg2mem = alloca i64, !insn.addr !88
  %stack_var_-80.02.reg2mem = alloca i64, !insn.addr !88
  %storemerge3.reg2mem = alloca i32, !insn.addr !88
  %stack_var_-8 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !89
  %1 = icmp sgt i64 %arg1, ptrtoint (i32* @global_var_400 to i64), !insn.addr !90
  store i32 0, i32* %storemerge3.reg2mem, !insn.addr !90
  store i64 %arg1, i64* %stack_var_-80.02.reg2mem, !insn.addr !90
  store i64 %arg1, i64* %stack_var_-80.0.lcssa.reg2mem, !insn.addr !90
  store i64 0, i64* %storemerge.lcssa.reg2mem, !insn.addr !90
  br i1 %1, label %dec_label_pc_1580, label %dec_label_pc_15ae, !insn.addr !90

dec_label_pc_1580:                                ; preds = %dec_label_pc_1519, %dec_label_pc_1580
  %stack_var_-80.02.reload = load i64, i64* %stack_var_-80.02.reg2mem
  %storemerge3.reload = load i32, i32* %storemerge3.reg2mem
  %2 = add i64 %stack_var_-80.02.reload, ptrtoint (i64* @global_var_3ff to i64), !insn.addr !91
  %3 = icmp slt i64 %stack_var_-80.02.reload, 0, !insn.addr !92
  %4 = select i1 %3, i64 %2, i64 %stack_var_-80.02.reload, !insn.addr !93
  %5 = ashr i64 %4, 10, !insn.addr !94
  %6 = add nuw nsw i32 %storemerge3.reload, 1, !insn.addr !95
  %7 = icmp sgt i64 %5, ptrtoint (i32* @global_var_400 to i64), !insn.addr !90
  %8 = icmp ult i32 %6, 4, !insn.addr !96
  %or.cond = icmp eq i1 %8, %7
  store i32 %6, i32* %storemerge3.reg2mem, !insn.addr !90
  store i64 %5, i64* %stack_var_-80.02.reg2mem, !insn.addr !90
  br i1 %or.cond, label %dec_label_pc_1580, label %dec_label_pc_159e.dec_label_pc_15ae_crit_edge, !insn.addr !90

dec_label_pc_159e.dec_label_pc_15ae_crit_edge:    ; preds = %dec_label_pc_1580
  %9 = zext i32 %6 to i64
  %phitmp5 = mul i64 %9, 8
  store i64 %5, i64* %stack_var_-80.0.lcssa.reg2mem
  store i64 %phitmp5, i64* %storemerge.lcssa.reg2mem
  br label %dec_label_pc_15ae

dec_label_pc_15ae:                                ; preds = %dec_label_pc_159e.dec_label_pc_15ae_crit_edge, %dec_label_pc_1519
  %10 = ptrtoint i64* %stack_var_-8 to i64, !insn.addr !97
  %storemerge.lcssa.reload = load i64, i64* %storemerge.lcssa.reg2mem
  %stack_var_-80.0.lcssa.reload = load i64, i64* %stack_var_-80.0.lcssa.reg2mem
  %11 = call i64* @malloc(i32 ptrtoint (i32* @global_var_400 to i32)), !insn.addr !98
  %12 = ptrtoint i64* %11 to i64, !insn.addr !98
  %13 = add i64 %10, -48, !insn.addr !99
  %14 = add i64 %13, %storemerge.lcssa.reload, !insn.addr !99
  %15 = inttoptr i64 %14 to i64*, !insn.addr !99
  %16 = load i64, i64* %15, align 8, !insn.addr !99
  %17 = bitcast i64* %11 to i8*, !insn.addr !100
  %18 = inttoptr i64 %16 to i8*, !insn.addr !100
  %19 = call i32 (i8*, i8*, ...) @sprintf(i8* %17, i8* getelementptr inbounds ([8 x i8], [8 x i8]* @global_var_2045, i64 0, i64 0), i64 %stack_var_-80.0.lcssa.reload, i8* %18), !insn.addr !100
  %20 = call i64 @__readfsqword(i64 40), !insn.addr !101
  %21 = icmp eq i64 %0, %20, !insn.addr !101
  store i64 %12, i64* %rax.0.reg2mem, !insn.addr !102
  br i1 %21, label %dec_label_pc_15fa, label %dec_label_pc_15f5, !insn.addr !102

dec_label_pc_15f5:                                ; preds = %dec_label_pc_15ae
  call void @__stack_chk_fail(), !insn.addr !103
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !103
  br label %dec_label_pc_15fa, !insn.addr !103

dec_label_pc_15fa:                                ; preds = %dec_label_pc_15f5, %dec_label_pc_15ae
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !104

; uselistorder directives
  uselistorder i32 %6, { 1, 0, 2 }
  uselistorder i64 %stack_var_-80.02.reload, { 2, 1, 0 }
  uselistorder i32* %storemerge3.reg2mem, { 2, 0, 1 }
  uselistorder i64* %stack_var_-80.02.reg2mem, { 2, 0, 1 }
  uselistorder i64* %stack_var_-80.0.lcssa.reg2mem, { 0, 2, 1 }
  uselistorder i64* %storemerge.lcssa.reg2mem, { 0, 2, 1 }
  uselistorder void ()* @__stack_chk_fail, { 1, 2, 0, 3 }
  uselistorder i32 (i8*, i8*, ...)* @sprintf, { 1, 0, 2 }
  uselistorder i64* (i32)* @malloc, { 1, 0, 2 }
  uselistorder i32 0, { 0, 2, 3, 4, 1 }
  uselistorder i64 ptrtoint (i32* @global_var_400 to i64), { 1, 0 }
  uselistorder label %dec_label_pc_1580, { 1, 0 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_15fc:
  %0 = trunc i64 %argc to i32, !insn.addr !105
  %1 = icmp eq i32 %0, 2, !insn.addr !106
  br i1 %1, label %dec_label_pc_163a, label %dec_label_pc_1615, !insn.addr !107

dec_label_pc_1615:                                ; preds = %dec_label_pc_15fc
  %2 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([28 x i8], [28 x i8]* @global_var_204d, i64 0, i64 0), i8** %argv), !insn.addr !108
  br label %dec_label_pc_167e, !insn.addr !109

dec_label_pc_163a:                                ; preds = %dec_label_pc_15fc
  %3 = ptrtoint i8** %argv to i64
  %4 = add i64 %3, 8, !insn.addr !110
  %5 = inttoptr i64 %4 to i64*, !insn.addr !111
  %6 = load i64, i64* %5, align 8, !insn.addr !111
  %7 = call i64 @get_directory_size(i64 %6), !insn.addr !112
  %8 = call i64 @format_size(i64 %7), !insn.addr !113
  %9 = inttoptr i64 %8 to i8*, !insn.addr !114
  %10 = call i32 @puts(i8* %9), !insn.addr !114
  %11 = inttoptr i64 %8 to i64*, !insn.addr !115
  call void @free(i64* %11), !insn.addr !115
  br label %dec_label_pc_167e, !insn.addr !116

dec_label_pc_167e:                                ; preds = %dec_label_pc_163a, %dec_label_pc_1615
  ret i64 0, !insn.addr !117

; uselistorder directives
  uselistorder void (i64*)* @free, { 1, 0, 2 }
  uselistorder i64 (i64)* @get_directory_size, { 1, 0 }
  uselistorder i64 8, { 1, 0 }
  uselistorder i32 (i8*, ...)* @printf, { 1, 0, 2 }
  uselistorder i64 0, { 4, 11, 12, 13, 14, 23, 0, 8, 15, 16, 5, 6, 17, 18, 1, 19, 20, 2, 24, 7, 3, 25, 9, 10, 21, 22 }
  uselistorder i32 2, { 1, 0 }
  uselistorder i8** %argv, { 1, 0 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_1680:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !118

; uselistorder directives
  uselistorder i32 1, { 2, 19, 15, 8, 7, 6, 5, 4, 16, 12, 11, 10, 9, 1, 17, 13, 3, 0, 18, 14 }
}

declare void @free(i64*) local_unnamed_addr

declare i32 @puts(i8*) local_unnamed_addr

declare %__dirstream* @opendir(i8*) local_unnamed_addr

declare i32 @strlen(i8*) local_unnamed_addr

declare void @__stack_chk_fail() local_unnamed_addr

declare i32 @printf(i8*, ...) local_unnamed_addr

declare i32 @closedir(%__dirstream*) local_unnamed_addr

declare i32 @strcmp(i8*, i8*) local_unnamed_addr

declare i32 @stat(i8*, %stat*) local_unnamed_addr

declare %dirent* @readdir(%__dirstream*) local_unnamed_addr

declare i64* @malloc(i32) local_unnamed_addr

declare i32 @sprintf(i8*, i8*, ...) local_unnamed_addr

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
!6 = !{i64 4340}
!7 = !{i64 4356}
!8 = !{i64 4372}
!9 = !{i64 4388}
!10 = !{i64 4404}
!11 = !{i64 4420}
!12 = !{i64 4436}
!13 = !{i64 4452}
!14 = !{i64 4468}
!15 = !{i64 4484}
!16 = !{i64 4500}
!17 = !{i64 4516}
!18 = !{i64 4532}
!19 = !{i64 4575}
!20 = !{i64 4581}
!21 = !{i64 4632}
!22 = !{i64 4696}
!23 = !{i64 4708}
!24 = !{i64 4715}
!25 = !{i64 4718}
!26 = !{i64 4729}
!27 = !{i64 4731}
!28 = !{i64 4738}
!29 = !{i64 4743}
!30 = !{i64 4748}
!31 = !{i64 4756}
!32 = !{i64 4760}
!33 = !{i64 4772}
!34 = !{i64 4777}
!35 = !{i64 4799}
!36 = !{i64 4834}
!37 = !{i64 4845}
!38 = !{i64 4850}
!39 = !{i64 4855}
!40 = !{i64 4862}
!41 = !{i64 4871}
!42 = !{i64 4873}
!43 = !{i64 4879}
!44 = !{i64 4880}
!45 = !{i64 4903}
!46 = !{i64 4939}
!47 = !{i64 4951}
!48 = !{i64 4959}
!49 = !{i64 4990}
!50 = !{i64 5000}
!51 = !{i64 5026}
!52 = !{i64 5041}
!53 = !{i64 5048}
!54 = !{i64 5053}
!55 = !{i64 5056}
!56 = !{i64 5063}
!57 = !{i64 5075}
!58 = !{i64 5083}
!59 = !{i64 5129}
!60 = !{i64 5158}
!61 = !{i64 5163}
!62 = !{i64 5165}
!63 = !{i64 5195}
!64 = !{i64 5200}
!65 = !{i64 5202}
!66 = !{i64 5204}
!67 = !{i64 5214}
!68 = !{i64 5219}
!69 = !{i64 5221}
!70 = !{i64 5243}
!71 = !{i64 5248}
!72 = !{i64 5250}
!73 = !{i64 5272}
!74 = !{i64 5276}
!75 = !{i64 5278}
!76 = !{i64 5290}
!77 = !{i64 5295}
!78 = !{i64 5312}
!79 = !{i64 5327}
!80 = !{i64 5339}
!81 = !{i64 5347}
!82 = !{i64 5363}
!83 = !{i64 5368}
!84 = !{i64 5379}
!85 = !{i64 5388}
!86 = !{i64 5390}
!87 = !{i64 5400}
!88 = !{i64 5401}
!89 = !{i64 5417}
!90 = !{i64 5542}
!91 = !{i64 5508}
!92 = !{i64 5515}
!93 = !{i64 5518}
!94 = !{i64 5522}
!95 = !{i64 5530}
!96 = !{i64 5548}
!97 = !{i64 5406}
!98 = !{i64 5555}
!99 = !{i64 5569}
!100 = !{i64 5597}
!101 = !{i64 5610}
!102 = !{i64 5619}
!103 = !{i64 5621}
!104 = !{i64 5627}
!105 = !{i64 5640}
!106 = !{i64 5647}
!107 = !{i64 5651}
!108 = !{i64 5678}
!109 = !{i64 5688}
!110 = !{i64 5694}
!111 = !{i64 5698}
!112 = !{i64 5704}
!113 = !{i64 5720}
!114 = !{i64 5736}
!115 = !{i64 5748}
!116 = !{i64 5753}
!117 = !{i64 5759}
!118 = !{i64 5772}
