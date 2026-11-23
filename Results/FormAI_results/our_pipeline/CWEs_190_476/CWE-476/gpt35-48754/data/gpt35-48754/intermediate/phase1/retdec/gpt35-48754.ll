source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

%_IO_FILE = type { i32 }

@global_var_4010 = global i64 0
@global_var_2006 = constant [19 x i8] c"Error opening file\00"
@global_var_201b = constant [5 x i8] c"    \00"
@global_var_2020 = constant [11 x i8] c"index.html\00"
@0 = external global i32
@1 = internal constant [2 x i8] c"r\00"
@2 = constant i8* getelementptr inbounds ([2 x i8], [2 x i8]* @1, i64 0, i64 0)
@3 = internal constant [2 x i8] c"\09\00"
@4 = constant i8* getelementptr inbounds ([2 x i8], [2 x i8]* @3, i64 0, i64 0)
@global_var_2004 = constant [2 x i8] c"r\00"
@global_var_2019 = constant [2 x i8] c"\09\00"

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

define i8* @function_1110(i8* %dest, i8* %src, i32 %n) local_unnamed_addr {
dec_label_pc_1110:
  %0 = call i8* @strncpy(i8* %dest, i8* %src, i32 %n), !insn.addr !8
  ret i8* %0, !insn.addr !8
}

define i32 @function_1120(i8* %s) local_unnamed_addr {
dec_label_pc_1120:
  %0 = call i32 @puts(i8* %s), !insn.addr !9
  ret i32 %0, !insn.addr !9
}

define i32 @function_1130(%_IO_FILE* %stream) local_unnamed_addr {
dec_label_pc_1130:
  %0 = call i32 @fclose(%_IO_FILE* %stream), !insn.addr !10
  ret i32 %0, !insn.addr !10
}

define i32 @function_1140(i8* %s) local_unnamed_addr {
dec_label_pc_1140:
  %0 = call i32 @strlen(i8* %s), !insn.addr !11
  ret i32 %0, !insn.addr !11
}

define void @function_1150() local_unnamed_addr {
dec_label_pc_1150:
  call void @__stack_chk_fail(), !insn.addr !12
  ret void, !insn.addr !12
}

define i64* @function_1160(i64* %dest, i64* %src, i32 %n) local_unnamed_addr {
dec_label_pc_1160:
  %0 = call i64* @memmove(i64* %dest, i64* %src, i32 %n), !insn.addr !13
  ret i64* %0, !insn.addr !13
}

define %_IO_FILE* @function_1170(i8* %filename, i8* %modes) local_unnamed_addr {
dec_label_pc_1170:
  %0 = call %_IO_FILE* @fopen(i8* %filename, i8* %modes), !insn.addr !14
  ret %_IO_FILE* %0, !insn.addr !14
}

define void @function_1180(i8* %s) local_unnamed_addr {
dec_label_pc_1180:
  call void @perror(i8* %s), !insn.addr !15
  ret void, !insn.addr !15
}

define i32 @function_1190(i8** %lineptr, i32* %n, %_IO_FILE* %stream) local_unnamed_addr {
dec_label_pc_1190:
  %0 = call i32 @getline(i8** %lineptr, i32* %n, %_IO_FILE* %stream), !insn.addr !16
  ret i32 %0, !insn.addr !16
}

define void @function_11a0(i32 %status) local_unnamed_addr {
dec_label_pc_11a0:
  call void @exit(i32 %status), !insn.addr !17
  ret void, !insn.addr !17
}

define i8* @function_11b0(i8* %haystack, i8* %needle) local_unnamed_addr {
dec_label_pc_11b0:
  %0 = call i8* @strstr(i8* %haystack, i8* %needle), !insn.addr !18
  ret i8* %0, !insn.addr !18
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_11c0:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !19
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !19
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !19
  %3 = call i32 @__libc_start_main(i64 5359, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !19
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

define i64 @beautifyHTML(i64 %arg1) local_unnamed_addr {
dec_label_pc_12a9:
  %rax.0.reg2mem = alloca i64, !insn.addr !34
  %storemerge9.reg2mem = alloca i32, !insn.addr !34
  %.lcssa.reg2mem = alloca i32, !insn.addr !34
  %.reg2mem22 = alloca i64, !insn.addr !34
  %.reg2mem20 = alloca i32, !insn.addr !34
  %.reg2mem18 = alloca i32, !insn.addr !34
  %.reg2mem16 = alloca i8*, !insn.addr !34
  %.reg2mem = alloca i8*, !insn.addr !34
  %stack_var_-88 = alloca i64, align 8
  %stack_var_-96 = alloca i8*, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !35
  store i8* null, i8** %stack_var_-96, align 8, !insn.addr !36
  store i64 0, i64* %stack_var_-88, align 8, !insn.addr !37
  %1 = inttoptr i64 %arg1 to i8*, !insn.addr !38
  %2 = call %_IO_FILE* @fopen(i8* %1, i8* getelementptr inbounds ([2 x i8], [2 x i8]* @global_var_2004, i64 0, i64 0)), !insn.addr !38
  %3 = icmp eq %_IO_FILE* %2, null, !insn.addr !39
  %4 = icmp eq i1 %3, false, !insn.addr !40
  br i1 %4, label %dec_label_pc_1486.preheader, label %dec_label_pc_1304, !insn.addr !40

dec_label_pc_1486.preheader:                      ; preds = %dec_label_pc_12a9
  %5 = bitcast i64* %stack_var_-88 to i32*, !insn.addr !41
  %6 = call i32 @getline(i8** nonnull %stack_var_-96, i32* nonnull %5, %_IO_FILE* %2), !insn.addr !41
  %7 = icmp eq i32 %6, -1, !insn.addr !42
  %8 = icmp eq i1 %7, false, !insn.addr !43
  br i1 %8, label %dec_label_pc_1343.preheader, label %dec_label_pc_14ac, !insn.addr !43

dec_label_pc_1304:                                ; preds = %dec_label_pc_12a9
  call void @perror(i8* getelementptr inbounds ([19 x i8], [19 x i8]* @global_var_2006, i64 0, i64 0)), !insn.addr !44
  call void @exit(i32 1), !insn.addr !45
  unreachable, !insn.addr !45

dec_label_pc_131d:                                ; preds = %dec_label_pc_1343.preheader, %dec_label_pc_131d
  %.reload = load i8*, i8** %.reg2mem
  %9 = call i32 @strlen(i8* %.reload), !insn.addr !46
  %10 = load i8*, i8** %stack_var_-96, align 8
  %11 = ptrtoint i8* %10 to i64, !insn.addr !47
  %12 = add i64 %11, 1, !insn.addr !48
  %13 = bitcast i8* %10 to i64*
  %14 = inttoptr i64 %12 to i64*, !insn.addr !49
  %15 = call i64* @memmove(i64* %13, i64* %14, i32 %9), !insn.addr !49
  %16 = load i8*, i8** %stack_var_-96, align 8, !insn.addr !50
  %17 = load i8, i8* %16, align 1, !insn.addr !51
  %18 = icmp eq i8 %17, 32, !insn.addr !52
  store i8* %16, i8** %.reg2mem, !insn.addr !53
  store i8* %16, i8** %.reg2mem16, !insn.addr !53
  br i1 %18, label %dec_label_pc_131d, label %dec_label_pc_1410.preheader, !insn.addr !53

dec_label_pc_1410.preheader:                      ; preds = %dec_label_pc_131d, %dec_label_pc_1343.preheader
  %.reload17 = load i8*, i8** %.reg2mem16, !insn.addr !54
  %19 = call i8* @strstr(i8* %.reload17, i8* getelementptr inbounds ([2 x i8], [2 x i8]* @global_var_2019, i64 0, i64 0)), !insn.addr !55
  %20 = ptrtoint i8* %19 to i64, !insn.addr !55
  %21 = load i8*, i8** %stack_var_-96, align 8
  %22 = ptrtoint i8* %21 to i64, !insn.addr !56
  %23 = sub i64 %20, %22, !insn.addr !57
  %24 = trunc i64 %23 to i32, !insn.addr !58
  %25 = icmp eq i32 %24, -1, !insn.addr !59
  %26 = icmp eq i1 %25, false, !insn.addr !60
  %27 = call i32 @strlen(i8* %21)
  store i32 %27, i32* %.reg2mem18, !insn.addr !60
  store i32 %24, i32* %.reg2mem20, !insn.addr !60
  store i64 %23, i64* %.reg2mem22, !insn.addr !60
  store i32 %27, i32* %.lcssa.reg2mem, !insn.addr !60
  br i1 %26, label %dec_label_pc_1370, label %dec_label_pc_1461.preheader, !insn.addr !60

dec_label_pc_1370:                                ; preds = %dec_label_pc_1410.preheader, %dec_label_pc_1370
  %.reload23 = load i64, i64* %.reg2mem22
  %.reload21 = load i32, i32* %.reg2mem20
  %.reload19 = load i32, i32* %.reg2mem18
  %28 = call i32 @strlen(i8* getelementptr inbounds ([2 x i8], [2 x i8]* @global_var_2019, i64 0, i64 0)), !insn.addr !61
  %29 = add i32 %.reload19, 1, !insn.addr !62
  %30 = sub i32 %29, %.reload21, !insn.addr !63
  %31 = sub i32 %30, %28, !insn.addr !64
  %32 = load i8*, i8** %stack_var_-96, align 8, !insn.addr !65
  %33 = ptrtoint i8* %32 to i64, !insn.addr !65
  %sext = mul i64 %.reload23, 4294967296
  %34 = ashr exact i64 %sext, 32, !insn.addr !66
  %35 = call i32 @strlen(i8* getelementptr inbounds ([2 x i8], [2 x i8]* @global_var_2019, i64 0, i64 0)), !insn.addr !67
  %36 = sext i32 %35 to i64, !insn.addr !67
  %37 = add i64 %34, %33, !insn.addr !68
  %38 = add i64 %37, %36, !insn.addr !69
  %39 = load i8*, i8** %stack_var_-96, align 8, !insn.addr !70
  %40 = ptrtoint i8* %39 to i64, !insn.addr !70
  %41 = call i32 @strlen(i8* getelementptr inbounds ([5 x i8], [5 x i8]* @global_var_201b, i64 0, i64 0)), !insn.addr !71
  %42 = sext i32 %41 to i64, !insn.addr !71
  %43 = add i64 %34, %40, !insn.addr !72
  %44 = add i64 %43, %42, !insn.addr !73
  %45 = inttoptr i64 %44 to i64*, !insn.addr !74
  %46 = inttoptr i64 %38 to i64*, !insn.addr !74
  %47 = call i64* @memmove(i64* %45, i64* %46, i32 %31), !insn.addr !74
  %48 = call i32 @strlen(i8* getelementptr inbounds ([5 x i8], [5 x i8]* @global_var_201b, i64 0, i64 0)), !insn.addr !75
  %49 = load i8*, i8** %stack_var_-96, align 8, !insn.addr !76
  %50 = ptrtoint i8* %49 to i64, !insn.addr !76
  %51 = add i64 %34, %50, !insn.addr !77
  %52 = inttoptr i64 %51 to i8*, !insn.addr !78
  %53 = call i8* @strncpy(i8* %52, i8* getelementptr inbounds ([5 x i8], [5 x i8]* @global_var_201b, i64 0, i64 0), i32 %48), !insn.addr !78
  %54 = load i8*, i8** %stack_var_-96, align 8, !insn.addr !54
  %55 = call i8* @strstr(i8* %54, i8* getelementptr inbounds ([2 x i8], [2 x i8]* @global_var_2019, i64 0, i64 0)), !insn.addr !55
  %56 = ptrtoint i8* %55 to i64, !insn.addr !55
  %57 = load i8*, i8** %stack_var_-96, align 8
  %58 = ptrtoint i8* %57 to i64, !insn.addr !56
  %59 = sub i64 %56, %58, !insn.addr !57
  %60 = trunc i64 %59 to i32, !insn.addr !58
  %61 = icmp eq i32 %60, -1, !insn.addr !59
  %62 = icmp eq i1 %61, false, !insn.addr !60
  %63 = call i32 @strlen(i8* %57)
  store i32 %63, i32* %.reg2mem18, !insn.addr !60
  store i32 %60, i32* %.reg2mem20, !insn.addr !60
  store i64 %59, i64* %.reg2mem22, !insn.addr !60
  store i32 %63, i32* %.lcssa.reg2mem, !insn.addr !60
  br i1 %62, label %dec_label_pc_1370, label %dec_label_pc_1461.preheader, !insn.addr !60

dec_label_pc_1461.preheader:                      ; preds = %dec_label_pc_1370, %dec_label_pc_1410.preheader
  %.lcssa.reload = load i32, i32* %.lcssa.reg2mem
  %storemerge8 = add i32 %.lcssa.reload, -1
  %64 = icmp slt i32 %storemerge8, 0, !insn.addr !79
  store i32 %storemerge8, i32* %storemerge9.reg2mem, !insn.addr !80
  br i1 %64, label %dec_label_pc_147a, label %dec_label_pc_1467, !insn.addr !80

dec_label_pc_144e:                                ; preds = %dec_label_pc_1467
  store i8 0, i8* %70, align 1, !insn.addr !81
  %storemerge = add i32 %storemerge9.reload, -1
  %65 = icmp slt i32 %storemerge, 0, !insn.addr !79
  store i32 %storemerge, i32* %storemerge9.reg2mem, !insn.addr !80
  br i1 %65, label %dec_label_pc_147a, label %dec_label_pc_1467, !insn.addr !80

dec_label_pc_1467:                                ; preds = %dec_label_pc_1461.preheader, %dec_label_pc_144e
  %storemerge9.reload = load i32, i32* %storemerge9.reg2mem
  %66 = load i8*, i8** %stack_var_-96, align 8, !insn.addr !82
  %67 = ptrtoint i8* %66 to i64, !insn.addr !82
  %68 = sext i32 %storemerge9.reload to i64, !insn.addr !83
  %69 = add i64 %67, %68, !insn.addr !84
  %70 = inttoptr i64 %69 to i8*, !insn.addr !85
  %71 = load i8, i8* %70, align 1, !insn.addr !85
  %72 = icmp eq i8 %71, 32, !insn.addr !86
  br i1 %72, label %dec_label_pc_144e, label %dec_label_pc_147a, !insn.addr !87

dec_label_pc_147a:                                ; preds = %dec_label_pc_144e, %dec_label_pc_1467, %dec_label_pc_1461.preheader
  %73 = load i8*, i8** %stack_var_-96, align 8, !insn.addr !88
  %74 = call i32 @puts(i8* %73), !insn.addr !89
  %75 = call i32 @getline(i8** nonnull %stack_var_-96, i32* nonnull %5, %_IO_FILE* %2), !insn.addr !41
  %76 = icmp eq i32 %75, -1, !insn.addr !42
  %77 = icmp eq i1 %76, false, !insn.addr !43
  br i1 %77, label %dec_label_pc_1343.preheader, label %dec_label_pc_14ac, !insn.addr !43

dec_label_pc_1343.preheader:                      ; preds = %dec_label_pc_1486.preheader, %dec_label_pc_147a
  %78 = load i8*, i8** %stack_var_-96, align 8, !insn.addr !50
  %79 = load i8, i8* %78, align 1, !insn.addr !51
  %80 = icmp eq i8 %79, 32, !insn.addr !52
  store i8* %78, i8** %.reg2mem, !insn.addr !53
  store i8* %78, i8** %.reg2mem16, !insn.addr !53
  br i1 %80, label %dec_label_pc_131d, label %dec_label_pc_1410.preheader, !insn.addr !53

dec_label_pc_14ac:                                ; preds = %dec_label_pc_147a, %dec_label_pc_1486.preheader
  %81 = call i32 @fclose(%_IO_FILE* %2), !insn.addr !90
  %82 = load i8*, i8** %stack_var_-96, align 8, !insn.addr !91
  %83 = icmp eq i8* %82, null, !insn.addr !92
  br i1 %83, label %dec_label_pc_14cd, label %dec_label_pc_14c1, !insn.addr !93

dec_label_pc_14c1:                                ; preds = %dec_label_pc_14ac
  %84 = bitcast i8* %82 to i64*
  call void @free(i64* %84), !insn.addr !94
  br label %dec_label_pc_14cd, !insn.addr !94

dec_label_pc_14cd:                                ; preds = %dec_label_pc_14c1, %dec_label_pc_14ac
  %85 = call i64 @__readfsqword(i64 40), !insn.addr !95
  %86 = icmp eq i64 %0, %85, !insn.addr !95
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !96
  br i1 %86, label %dec_label_pc_14e2, label %dec_label_pc_14dd, !insn.addr !96

dec_label_pc_14dd:                                ; preds = %dec_label_pc_14cd
  call void @__stack_chk_fail(), !insn.addr !97
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !97
  br label %dec_label_pc_14e2, !insn.addr !97

dec_label_pc_14e2:                                ; preds = %dec_label_pc_14dd, %dec_label_pc_14cd
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !98

; uselistorder directives
  uselistorder i8* %70, { 1, 0 }
  uselistorder i32* %5, { 1, 0 }
  uselistorder %_IO_FILE* %2, { 1, 2, 0, 3 }
  uselistorder i8** %stack_var_-96, { 13, 2, 14, 12, 11, 10, 9, 8, 7, 6, 1, 5, 4, 0, 3 }
  uselistorder i8** %.reg2mem, { 1, 2, 0 }
  uselistorder i8** %.reg2mem16, { 2, 0, 1 }
  uselistorder i32* %.reg2mem18, { 2, 0, 1 }
  uselistorder i32* %.reg2mem20, { 2, 0, 1 }
  uselistorder i64* %.reg2mem22, { 2, 0, 1 }
  uselistorder i32* %storemerge9.reg2mem, { 0, 2, 1 }
  uselistorder i32 0, { 1, 0 }
  uselistorder i8* (i8*, i8*)* @strstr, { 1, 0, 2 }
  uselistorder i64* (i64*, i64*, i32)* @memmove, { 1, 0, 2 }
  uselistorder i32 (i8*)* @strlen, { 2, 6, 5, 4, 3, 0, 1, 7 }
  uselistorder i32 -1, { 5, 3, 1, 4, 2, 0 }
  uselistorder i32 (i8**, i32*, %_IO_FILE*)* @getline, { 1, 0, 2 }
  uselistorder i1 false, { 2, 3, 1, 0, 4, 5 }
  uselistorder label %dec_label_pc_1343.preheader, { 1, 0 }
  uselistorder label %dec_label_pc_147a, { 1, 0, 2 }
  uselistorder label %dec_label_pc_1467, { 1, 0 }
  uselistorder label %dec_label_pc_1370, { 1, 0 }
  uselistorder label %dec_label_pc_1410.preheader, { 1, 0 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_14ef:
  %0 = call i64 @beautifyHTML(i64 ptrtoint ([11 x i8]* @global_var_2020 to i64)), !insn.addr !99
  ret i64 0, !insn.addr !100

; uselistorder directives
  uselistorder i64 0, { 2, 0, 12, 13, 3, 4, 14, 15, 5, 6, 17, 18, 7, 1, 19, 8, 9, 10, 11, 16 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_151c:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !101

; uselistorder directives
  uselistorder i32 1, { 1, 11, 12, 13, 14, 9, 8, 7, 6, 5, 4, 3, 2, 0, 15, 10 }
}

declare void @free(i64*) local_unnamed_addr

declare i8* @strncpy(i8*, i8*, i32) local_unnamed_addr

declare i32 @puts(i8*) local_unnamed_addr

declare i32 @fclose(%_IO_FILE*) local_unnamed_addr

declare i32 @strlen(i8*) local_unnamed_addr

declare void @__stack_chk_fail() local_unnamed_addr

declare i64* @memmove(i64*, i64*, i32) local_unnamed_addr

declare %_IO_FILE* @fopen(i8*, i8*) local_unnamed_addr

declare void @perror(i8*) local_unnamed_addr

declare i32 @getline(i8**, i32*, %_IO_FILE*) local_unnamed_addr

declare void @exit(i32) local_unnamed_addr

declare i8* @strstr(i8*, i8*) local_unnamed_addr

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
!35 = !{i64 4800}
!36 = !{i64 4815}
!37 = !{i64 4823}
!38 = !{i64 4848}
!39 = !{i64 4857}
!40 = !{i64 4862}
!41 = !{i64 5272}
!42 = !{i64 5281}
!43 = !{i64 5286}
!44 = !{i64 4878}
!45 = !{i64 4888}
!46 = !{i64 4900}
!47 = !{i64 4908}
!48 = !{i64 4912}
!49 = !{i64 4926}
!50 = !{i64 4931}
!51 = !{i64 4935}
!52 = !{i64 4938}
!53 = !{i64 4940}
!54 = !{i64 5136}
!55 = !{i64 5150}
!56 = !{i64 5158}
!57 = !{i64 5162}
!58 = !{i64 5165}
!59 = !{i64 5168}
!60 = !{i64 5172}
!61 = !{i64 5009}
!62 = !{i64 4999}
!63 = !{i64 5014}
!64 = !{i64 5020}
!65 = !{i64 5024}
!66 = !{i64 5031}
!67 = !{i64 5041}
!68 = !{i64 5046}
!69 = !{i64 5049}
!70 = !{i64 5052}
!71 = !{i64 5069}
!72 = !{i64 5074}
!73 = !{i64 5077}
!74 = !{i64 5089}
!75 = !{i64 5101}
!76 = !{i64 5109}
!77 = !{i64 5118}
!78 = !{i64 5131}
!79 = !{i64 5217}
!80 = !{i64 5221}
!81 = !{i64 5210}
!82 = !{i64 5223}
!83 = !{i64 5230}
!84 = !{i64 5232}
!85 = !{i64 5235}
!86 = !{i64 5238}
!87 = !{i64 5240}
!88 = !{i64 5242}
!89 = !{i64 5249}
!90 = !{i64 5299}
!91 = !{i64 5304}
!92 = !{i64 5308}
!93 = !{i64 5311}
!94 = !{i64 5320}
!95 = !{i64 5330}
!96 = !{i64 5339}
!97 = !{i64 5341}
!98 = !{i64 5358}
!99 = !{i64 5389}
!100 = !{i64 5400}
!101 = !{i64 5416}
