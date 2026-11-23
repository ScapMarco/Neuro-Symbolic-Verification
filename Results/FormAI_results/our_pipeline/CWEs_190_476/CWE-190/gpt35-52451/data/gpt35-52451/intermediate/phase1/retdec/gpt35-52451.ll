source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

@global_var_4010 = global i64 0
@global_var_2004 = constant [29 x i8] c"Usage: ./beautify <filename>\00"
@global_var_2021 = constant [28 x i8] c"Error: Unable to read file.\00"
@global_var_2043 = constant [15 x i8] c"\0A%sExiting...\0A\00"
@0 = external global i32
@1 = internal constant [6 x i8] c"\1B[31m\00"
@global_var_203d = constant i8* getelementptr inbounds ([6 x i8], [6 x i8]* @1, i64 0, i64 0)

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

define i32 @function_1130(i8* %s) local_unnamed_addr {
dec_label_pc_1130:
  %0 = call i32 @puts(i8* %s), !insn.addr !8
  ret i32 %0, !insn.addr !8
}

define i32 @function_1140(i32 %fd, i64* %buf, i32 %n) local_unnamed_addr {
dec_label_pc_1140:
  %0 = call i32 @write(i32 %fd, i64* %buf, i32 %n), !insn.addr !9
  ret i32 %0, !insn.addr !9
}

define void @function_1150() local_unnamed_addr {
dec_label_pc_1150:
  call void @__stack_chk_fail(), !insn.addr !10
  ret void, !insn.addr !10
}

define i32 @function_1160(i8* %format, ...) local_unnamed_addr {
dec_label_pc_1160:
  %0 = call i32 (i8*, ...) @printf(i8* %format), !insn.addr !11
  ret i32 %0, !insn.addr !11
}

define i32 @function_1170(i32 %fd, i32 %offset, i32 %whence) local_unnamed_addr {
dec_label_pc_1170:
  %0 = call i32 @lseek(i32 %fd, i32 %offset, i32 %whence), !insn.addr !12
  ret i32 %0, !insn.addr !12
}

define i64* @function_1180(i64* %s, i32 %c, i32 %n) local_unnamed_addr {
dec_label_pc_1180:
  %0 = call i64* @memset(i64* %s, i32 %c, i32 %n), !insn.addr !13
  ret i64* %0, !insn.addr !13
}

define i32 @function_1190(i32 %fd) local_unnamed_addr {
dec_label_pc_1190:
  %0 = call i32 @close(i32 %fd), !insn.addr !14
  ret i32 %0, !insn.addr !14
}

define i32 @function_11a0(i32 %fd, i64* %buf, i32 %nbytes) local_unnamed_addr {
dec_label_pc_11a0:
  %0 = call i32 @read(i32 %fd, i64* %buf, i32 %nbytes), !insn.addr !15
  ret i32 %0, !insn.addr !15
}

define void (i32)* @function_11b0(i32 %sig, void (i32)* %handler) local_unnamed_addr {
dec_label_pc_11b0:
  %0 = call void (i32)* @signal(i32 %sig, void (i32)* %handler), !insn.addr !16
  ret void (i32)* %0, !insn.addr !16
}

define i64* @function_11c0(i64* %dest, i64* %src, i32 %n) local_unnamed_addr {
dec_label_pc_11c0:
  %0 = call i64* @memcpy(i64* %dest, i64* %src, i32 %n), !insn.addr !17
  ret i64* %0, !insn.addr !17
}

define i64* @function_11d0(i32 %size) local_unnamed_addr {
dec_label_pc_11d0:
  %0 = call i64* @malloc(i32 %size), !insn.addr !18
  ret i64* %0, !insn.addr !18
}

define i32 @function_11e0(i8* %file, i32 %oflag, ...) local_unnamed_addr {
dec_label_pc_11e0:
  %0 = call i32 (i8*, i32, ...) @open(i8* %file, i32 %oflag), !insn.addr !19
  ret i32 %0, !insn.addr !19
}

define void @function_11f0(i32 %status) local_unnamed_addr {
dec_label_pc_11f0:
  call void @exit(i32 %status), !insn.addr !20
  ret void, !insn.addr !20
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
  ret i64 ptrtoint (i64* @global_var_4010 to i64), !insn.addr !23
}

define i64 @register_tm_clones() local_unnamed_addr {
dec_label_pc_1260:
  ret i64 0, !insn.addr !24
}

define i64 @__do_global_dtors_aux() local_unnamed_addr {
dec_label_pc_12a0:
  %0 = alloca i64
  %1 = load i64, i64* %0
  %2 = load i8, i8* bitcast (i64* @global_var_4010 to i8*), align 8, !insn.addr !25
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
  store i8 1, i8* bitcast (i64* @global_var_4010 to i8*), align 8, !insn.addr !32
  ret i64 %9, !insn.addr !33

dec_label_pc_12d8:                                ; preds = %dec_label_pc_12a0
  ret i64 %1, !insn.addr !34
}

define i64 @frame_dummy() local_unnamed_addr {
dec_label_pc_12e0:
  %0 = call i64 @register_tm_clones(), !insn.addr !35
  ret i64 %0, !insn.addr !35
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_12e9:
  %rax.1.reg2mem = alloca i64, !insn.addr !36
  %rax.0.reg2mem = alloca i64, !insn.addr !36
  %stack_var_-24 = alloca i64, align 8
  %0 = trunc i64 %argc to i32, !insn.addr !37
  %1 = call i64 @__readfsqword(i64 40), !insn.addr !38
  %2 = icmp eq i32 %0, 2, !insn.addr !39
  br i1 %2, label %dec_label_pc_132a, label %dec_label_pc_1311, !insn.addr !40

dec_label_pc_1311:                                ; preds = %dec_label_pc_12e9
  %3 = call i32 @puts(i8* getelementptr inbounds ([29 x i8], [29 x i8]* @global_var_2004, i64 0, i64 0)), !insn.addr !41
  store i64 1, i64* %rax.0.reg2mem, !insn.addr !42
  br label %dec_label_pc_13c5, !insn.addr !42

dec_label_pc_132a:                                ; preds = %dec_label_pc_12e9
  store i64 0, i64* %stack_var_-24, align 8, !insn.addr !43
  %4 = ptrtoint i8** %argv to i64, !insn.addr !44
  %5 = add i64 %4, 8, !insn.addr !45
  %6 = inttoptr i64 %5 to i64*, !insn.addr !46
  %7 = load i64, i64* %6, align 8, !insn.addr !46
  %8 = call i64 @read_file(i64 %7, i64* nonnull %stack_var_-24), !insn.addr !47
  %9 = trunc i64 %8 to i32, !insn.addr !48
  %10 = icmp eq i32 %9, -1, !insn.addr !49
  %11 = icmp eq i1 %10, false, !insn.addr !50
  br i1 %11, label %dec_label_pc_136b, label %dec_label_pc_1355, !insn.addr !50

dec_label_pc_1355:                                ; preds = %dec_label_pc_132a
  %12 = call i32 @puts(i8* getelementptr inbounds ([28 x i8], [28 x i8]* @global_var_2021, i64 0, i64 0)), !insn.addr !51
  store i64 1, i64* %rax.0.reg2mem, !insn.addr !52
  br label %dec_label_pc_13c5, !insn.addr !52

dec_label_pc_136b:                                ; preds = %dec_label_pc_132a
  %13 = call void (i32)* @signal(i32 2, void (i32)* inttoptr (i64 6022 to void (i32)*)), !insn.addr !53
  %sext = mul i64 %8, 4294967296
  %14 = ashr exact i64 %sext, 32, !insn.addr !54
  %15 = load i64, i64* %stack_var_-24, align 8, !insn.addr !55
  %16 = call i64 @beautify_html(i64 %15, i64 %14), !insn.addr !56
  %17 = load i64, i64* %stack_var_-24, align 8, !insn.addr !57
  %18 = load i64, i64* %6, align 8, !insn.addr !58
  %19 = call i64 @write_file(i64 %18, i64 %17, i64 %14), !insn.addr !59
  %20 = load i64, i64* %stack_var_-24, align 8, !insn.addr !60
  %21 = inttoptr i64 %20 to i64*, !insn.addr !61
  call void @free(i64* %21), !insn.addr !61
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !62
  br label %dec_label_pc_13c5, !insn.addr !62

dec_label_pc_13c5:                                ; preds = %dec_label_pc_136b, %dec_label_pc_1355, %dec_label_pc_1311
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  %22 = call i64 @__readfsqword(i64 40), !insn.addr !63
  %23 = icmp eq i64 %1, %22, !insn.addr !63
  store i64 %rax.0.reload, i64* %rax.1.reg2mem, !insn.addr !64
  br i1 %23, label %dec_label_pc_13d9, label %dec_label_pc_13d4, !insn.addr !64

dec_label_pc_13d4:                                ; preds = %dec_label_pc_13c5
  call void @__stack_chk_fail(), !insn.addr !65
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.1.reg2mem, !insn.addr !65
  br label %dec_label_pc_13d9, !insn.addr !65

dec_label_pc_13d9:                                ; preds = %dec_label_pc_13d4, %dec_label_pc_13c5
  %rax.1.reload = load i64, i64* %rax.1.reg2mem
  ret i64 %rax.1.reload, !insn.addr !66

; uselistorder directives
  uselistorder i64 %14, { 1, 0 }
  uselistorder i64* %stack_var_-24, { 1, 2, 3, 0, 4 }
  uselistorder i64* %rax.0.reg2mem, { 0, 3, 2, 1 }
  uselistorder i32 (i8*)* @puts, { 1, 0, 2 }
}

define i64 @read_file(i64 %arg1, i64* %arg2) local_unnamed_addr {
dec_label_pc_13db:
  %rax.0.reg2mem = alloca i64, !insn.addr !67
  %0 = inttoptr i64 %arg1 to i8*, !insn.addr !68
  %1 = call i32 (i8*, i32, ...) @open(i8* %0, i32 0), !insn.addr !68
  %2 = icmp eq i32 %1, -1, !insn.addr !69
  %3 = icmp eq i1 %2, false, !insn.addr !70
  store i64 4294967295, i64* %rax.0.reg2mem, !insn.addr !70
  br i1 %3, label %dec_label_pc_1418, label %dec_label_pc_14ae, !insn.addr !70

dec_label_pc_1418:                                ; preds = %dec_label_pc_13db
  %4 = call i32 @lseek(i32 %1, i32 0, i32 2), !insn.addr !71
  %5 = call i32 @lseek(i32 %1, i32 0, i32 0), !insn.addr !72
  %6 = add i32 %4, 1, !insn.addr !73
  %7 = call i64* @malloc(i32 %6), !insn.addr !74
  %8 = ptrtoint i64* %7 to i64, !insn.addr !74
  store i64 %8, i64* %arg2, align 8, !insn.addr !75
  %9 = call i64* @memset(i64* null, i32 0, i32 %6), !insn.addr !76
  %10 = call i32 @read(i32 %1, i64* null, i32 %4), !insn.addr !77
  %11 = icmp eq i32 %10, -1, !insn.addr !78
  %12 = icmp eq i1 %11, false, !insn.addr !79
  store i64 4294967295, i64* %rax.0.reg2mem, !insn.addr !79
  br i1 %12, label %dec_label_pc_14a1, label %dec_label_pc_14ae, !insn.addr !79

dec_label_pc_14a1:                                ; preds = %dec_label_pc_1418
  %13 = call i32 @close(i32 %1), !insn.addr !80
  %14 = zext i32 %4 to i64, !insn.addr !81
  store i64 %14, i64* %rax.0.reg2mem, !insn.addr !81
  br label %dec_label_pc_14ae, !insn.addr !81

dec_label_pc_14ae:                                ; preds = %dec_label_pc_1418, %dec_label_pc_13db, %dec_label_pc_14a1
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !82

; uselistorder directives
  uselistorder i32 %1, { 0, 1, 3, 2, 4 }
  uselistorder i64* %rax.0.reg2mem, { 0, 3, 1, 2 }
  uselistorder i32 (i32, i32, i32)* @lseek, { 1, 0, 2 }
  uselistorder label %dec_label_pc_14ae, { 2, 0, 1 }
}

define i64 @write_file(i64 %arg1, i64 %arg2, i64 %arg3) local_unnamed_addr {
dec_label_pc_14b0:
  %rax.0.reg2mem = alloca i64, !insn.addr !83
  %0 = inttoptr i64 %arg1 to i8*, !insn.addr !84
  %1 = call i32 (i8*, i32, ...) @open(i8* %0, i32 1), !insn.addr !84
  %2 = icmp eq i32 %1, -1, !insn.addr !85
  %3 = icmp eq i1 %2, false, !insn.addr !86
  store i64 4294967295, i64* %rax.0.reg2mem, !insn.addr !86
  br i1 %3, label %dec_label_pc_14ee, label %dec_label_pc_151f, !insn.addr !86

dec_label_pc_14ee:                                ; preds = %dec_label_pc_14b0
  %4 = inttoptr i64 %arg2 to i64*, !insn.addr !87
  %5 = trunc i64 %arg3 to i32, !insn.addr !87
  %6 = call i32 @write(i32 %1, i64* %4, i32 %5), !insn.addr !87
  %7 = icmp eq i32 %6, -1, !insn.addr !88
  %8 = icmp eq i1 %7, false, !insn.addr !89
  store i64 4294967295, i64* %rax.0.reg2mem, !insn.addr !89
  br i1 %8, label %dec_label_pc_1510, label %dec_label_pc_151f, !insn.addr !89

dec_label_pc_1510:                                ; preds = %dec_label_pc_14ee
  %9 = call i32 @close(i32 %1), !insn.addr !90
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !91
  br label %dec_label_pc_151f, !insn.addr !91

dec_label_pc_151f:                                ; preds = %dec_label_pc_14ee, %dec_label_pc_14b0, %dec_label_pc_1510
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !92

; uselistorder directives
  uselistorder i64* %rax.0.reg2mem, { 0, 3, 1, 2 }
  uselistorder i32 (i32)* @close, { 1, 0, 2 }
  uselistorder i32 (i8*, i32, ...)* @open, { 1, 0, 2 }
  uselistorder label %dec_label_pc_151f, { 2, 0, 1 }
}

define i64 @beautify_html(i64 %arg1, i64 %arg2) local_unnamed_addr {
dec_label_pc_1521:
  %stack_var_-24.4.reg2mem = alloca i64, !insn.addr !93
  %stack_var_-46.0.reg2mem = alloca i32, !insn.addr !93
  %stack_var_-47.0.reg2mem = alloca i32, !insn.addr !93
  %stack_var_-44.2.reg2mem = alloca i32, !insn.addr !93
  %stack_var_-24.3.reg2mem = alloca i64, !insn.addr !93
  %stack_var_-44.1.reg2mem = alloca i32, !insn.addr !93
  %stack_var_-24.214.reg2mem = alloca i64, !insn.addr !93
  %storemerge415.reg2mem = alloca i32, !insn.addr !93
  %stack_var_-24.1.reg2mem = alloca i64, !insn.addr !93
  %stack_var_-44.0.reg2mem = alloca i32, !insn.addr !93
  %storemerge12.reg2mem = alloca i32, !insn.addr !93
  %stack_var_-24.013.reg2mem = alloca i64, !insn.addr !93
  %stack_var_-44.317.reg2mem = alloca i32, !insn.addr !93
  %stack_var_-47.119.reg2mem = alloca i32, !insn.addr !93
  %stack_var_-46.121.reg2mem = alloca i32, !insn.addr !93
  %stack_var_-32.023.reg2mem = alloca i64, !insn.addr !93
  %stack_var_-24.525.reg2mem = alloca i64, !insn.addr !93
  %arg2.tr = trunc i64 %arg2 to i32
  %0 = mul i32 %arg2.tr, 2, !insn.addr !94
  %1 = call i64* @malloc(i32 %0), !insn.addr !94
  %2 = ptrtoint i64* %1 to i64, !insn.addr !94
  %3 = call i64* @memset(i64* %1, i32 0, i32 %0), !insn.addr !95
  %4 = icmp eq i64 %arg2, 0, !insn.addr !96
  store i64 0, i64* %stack_var_-24.525.reg2mem, !insn.addr !97
  store i64 0, i64* %stack_var_-32.023.reg2mem, !insn.addr !97
  store i32 0, i32* %stack_var_-46.121.reg2mem, !insn.addr !97
  store i32 0, i32* %stack_var_-47.119.reg2mem, !insn.addr !97
  store i32 0, i32* %stack_var_-44.317.reg2mem, !insn.addr !97
  br i1 %4, label %dec_label_pc_175c, label %dec_label_pc_1585, !insn.addr !97

dec_label_pc_1585:                                ; preds = %dec_label_pc_1521, %dec_label_pc_1749
  %stack_var_-44.317.reload = load i32, i32* %stack_var_-44.317.reg2mem
  %stack_var_-46.121.reload = load i32, i32* %stack_var_-46.121.reg2mem
  %stack_var_-32.023.reload = load i64, i64* %stack_var_-32.023.reg2mem
  %stack_var_-24.525.reload = load i64, i64* %stack_var_-24.525.reg2mem
  %5 = add i64 %stack_var_-32.023.reload, %arg1
  %6 = inttoptr i64 %5 to i8*, !insn.addr !98
  %7 = load i8, i8* %6, align 1, !insn.addr !98
  %8 = icmp eq i8 %7, 60, !insn.addr !99
  %9 = icmp eq i1 %8, false, !insn.addr !100
  br i1 %9, label %dec_label_pc_162b, label %dec_label_pc_15a0, !insn.addr !100

dec_label_pc_15a0:                                ; preds = %dec_label_pc_1585
  %10 = icmp slt i32 %stack_var_-44.317.reload, 4, !insn.addr !101
  store i32 %stack_var_-44.317.reload, i32* %stack_var_-44.0.reg2mem, !insn.addr !101
  store i64 %stack_var_-24.525.reload, i64* %stack_var_-24.1.reg2mem, !insn.addr !101
  br i1 %10, label %dec_label_pc_15ef, label %dec_label_pc_15aa, !insn.addr !101

dec_label_pc_15aa:                                ; preds = %dec_label_pc_15a0
  %11 = add i64 %stack_var_-24.525.reload, %2, !insn.addr !102
  %12 = inttoptr i64 %11 to i8*, !insn.addr !103
  store i8 10, i8* %12, align 1, !insn.addr !103
  %13 = add i32 %stack_var_-44.317.reload, -4, !insn.addr !104
  %stack_var_-24.011 = add i64 %stack_var_-24.525.reload, 1
  %14 = icmp sgt i32 %13, 0, !insn.addr !105
  store i64 %stack_var_-24.011, i64* %stack_var_-24.013.reg2mem, !insn.addr !105
  store i32 0, i32* %storemerge12.reg2mem, !insn.addr !105
  store i32 0, i32* %stack_var_-44.0.reg2mem, !insn.addr !105
  store i64 %stack_var_-24.011, i64* %stack_var_-24.1.reg2mem, !insn.addr !105
  br i1 %14, label %dec_label_pc_15cd, label %dec_label_pc_15ef, !insn.addr !105

dec_label_pc_15cd:                                ; preds = %dec_label_pc_15aa, %dec_label_pc_15cd
  %storemerge12.reload = load i32, i32* %storemerge12.reg2mem
  %stack_var_-24.013.reload = load i64, i64* %stack_var_-24.013.reg2mem
  %15 = add i64 %stack_var_-24.013.reload, %2, !insn.addr !106
  %16 = inttoptr i64 %15 to i8*, !insn.addr !107
  store i8 32, i8* %16, align 1, !insn.addr !107
  %17 = add nuw nsw i32 %storemerge12.reload, 1, !insn.addr !108
  %stack_var_-24.0 = add i64 %stack_var_-24.013.reload, 1
  %exitcond = icmp eq i32 %17, %13
  store i64 %stack_var_-24.0, i64* %stack_var_-24.013.reg2mem, !insn.addr !105
  store i32 %17, i32* %storemerge12.reg2mem, !insn.addr !105
  store i32 %13, i32* %stack_var_-44.0.reg2mem, !insn.addr !105
  store i64 %stack_var_-24.0, i64* %stack_var_-24.1.reg2mem, !insn.addr !105
  br i1 %exitcond, label %dec_label_pc_15ef, label %dec_label_pc_15cd, !insn.addr !105

dec_label_pc_15ef:                                ; preds = %dec_label_pc_15cd, %dec_label_pc_15aa, %dec_label_pc_15a0
  %stack_var_-24.1.reload = load i64, i64* %stack_var_-24.1.reg2mem
  %stack_var_-44.0.reload = load i32, i32* %stack_var_-44.0.reg2mem
  %18 = add i64 %stack_var_-24.1.reload, 1, !insn.addr !109
  %19 = add i64 %stack_var_-24.1.reload, %2, !insn.addr !110
  %20 = inttoptr i64 %19 to i8*, !insn.addr !111
  store i8 %7, i8* %20, align 1, !insn.addr !111
  %21 = add i64 %5, 1, !insn.addr !112
  %22 = inttoptr i64 %21 to i8*, !insn.addr !113
  %23 = load i8, i8* %22, align 1, !insn.addr !113
  %24 = icmp eq i8 %23, 47, !insn.addr !114
  %25 = add i32 %stack_var_-44.0.reload, 4
  %spec.select = select i1 %24, i32 %stack_var_-44.0.reload, i32 %25
  store i32 %spec.select, i32* %stack_var_-44.2.reg2mem
  store i32 1, i32* %stack_var_-47.0.reg2mem
  store i32 %stack_var_-46.121.reload, i32* %stack_var_-46.0.reg2mem
  store i64 %18, i64* %stack_var_-24.4.reg2mem
  br label %dec_label_pc_1749

dec_label_pc_162b:                                ; preds = %dec_label_pc_1585
  %26 = icmp eq i8 %7, 62, !insn.addr !115
  %27 = icmp eq i1 %26, false, !insn.addr !116
  br i1 %27, label %dec_label_pc_16c8, label %dec_label_pc_1635, !insn.addr !116

dec_label_pc_1635:                                ; preds = %dec_label_pc_162b
  %28 = add i64 %stack_var_-24.525.reload, 1, !insn.addr !117
  %29 = add i64 %stack_var_-24.525.reload, %2, !insn.addr !118
  %30 = inttoptr i64 %29 to i8*, !insn.addr !119
  store i8 %7, i8* %30, align 1, !insn.addr !119
  %31 = add i64 %5, -1, !insn.addr !120
  %32 = inttoptr i64 %31 to i8*, !insn.addr !121
  %33 = load i8, i8* %32, align 1, !insn.addr !121
  %34 = icmp eq i8 %33, 47, !insn.addr !122
  %35 = icmp eq i1 %34, false, !insn.addr !123
  store i32 %stack_var_-44.317.reload, i32* %stack_var_-44.1.reg2mem, !insn.addr !123
  store i64 %28, i64* %stack_var_-24.3.reg2mem, !insn.addr !123
  br i1 %35, label %dec_label_pc_16ad, label %dec_label_pc_1668, !insn.addr !123

dec_label_pc_1668:                                ; preds = %dec_label_pc_1635
  %36 = add i64 %stack_var_-24.525.reload, 2, !insn.addr !124
  %37 = add i64 %28, %2, !insn.addr !125
  %38 = inttoptr i64 %37 to i8*, !insn.addr !126
  store i8 10, i8* %38, align 1, !insn.addr !126
  %39 = add i32 %stack_var_-44.317.reload, -4, !insn.addr !127
  %40 = icmp sgt i32 %39, 0, !insn.addr !128
  store i32 0, i32* %storemerge415.reg2mem, !insn.addr !128
  store i64 %36, i64* %stack_var_-24.214.reg2mem, !insn.addr !128
  store i32 %39, i32* %stack_var_-44.1.reg2mem, !insn.addr !128
  store i64 %36, i64* %stack_var_-24.3.reg2mem, !insn.addr !128
  br i1 %40, label %dec_label_pc_168b, label %dec_label_pc_16ad, !insn.addr !128

dec_label_pc_168b:                                ; preds = %dec_label_pc_1668, %dec_label_pc_168b
  %stack_var_-24.214.reload = load i64, i64* %stack_var_-24.214.reg2mem
  %storemerge415.reload = load i32, i32* %storemerge415.reg2mem
  %41 = add i64 %stack_var_-24.214.reload, 1, !insn.addr !129
  %42 = add i64 %stack_var_-24.214.reload, %2, !insn.addr !130
  %43 = inttoptr i64 %42 to i8*, !insn.addr !131
  store i8 32, i8* %43, align 1, !insn.addr !131
  %44 = add nuw nsw i32 %storemerge415.reload, 1, !insn.addr !132
  %exitcond27 = icmp eq i32 %44, %39
  store i32 %44, i32* %storemerge415.reg2mem, !insn.addr !128
  store i64 %41, i64* %stack_var_-24.214.reg2mem, !insn.addr !128
  store i32 %39, i32* %stack_var_-44.1.reg2mem, !insn.addr !128
  store i64 %41, i64* %stack_var_-24.3.reg2mem, !insn.addr !128
  br i1 %exitcond27, label %dec_label_pc_16ad, label %dec_label_pc_168b, !insn.addr !128

dec_label_pc_16ad:                                ; preds = %dec_label_pc_168b, %dec_label_pc_1668, %dec_label_pc_1635
  %stack_var_-24.3.reload = load i64, i64* %stack_var_-24.3.reg2mem
  %stack_var_-44.1.reload = load i32, i32* %stack_var_-44.1.reg2mem
  %45 = add i64 %stack_var_-24.3.reload, 1, !insn.addr !133
  %46 = add i64 %stack_var_-24.3.reload, %2, !insn.addr !134
  %47 = inttoptr i64 %46 to i8*, !insn.addr !135
  store i8 10, i8* %47, align 1, !insn.addr !135
  store i32 %stack_var_-44.1.reload, i32* %stack_var_-44.2.reg2mem, !insn.addr !136
  store i32 0, i32* %stack_var_-47.0.reg2mem, !insn.addr !136
  store i32 %stack_var_-46.121.reload, i32* %stack_var_-46.0.reg2mem, !insn.addr !136
  store i64 %45, i64* %stack_var_-24.4.reg2mem, !insn.addr !136
  br label %dec_label_pc_1749, !insn.addr !136

dec_label_pc_16c8:                                ; preds = %dec_label_pc_162b
  %stack_var_-47.119.reload = load i32, i32* %stack_var_-47.119.reg2mem
  %48 = icmp eq i8 %7, 34, !insn.addr !137
  %49 = icmp eq i1 %48, false, !insn.addr !138
  br i1 %49, label %dec_label_pc_16ff, label %dec_label_pc_16ce, !insn.addr !138

dec_label_pc_16ce:                                ; preds = %dec_label_pc_16c8
  %50 = urem i32 %stack_var_-46.121.reload, 256
  %51 = icmp eq i32 %50, 0, !insn.addr !139
  %52 = zext i1 %51 to i32, !insn.addr !140
  %53 = add i64 %stack_var_-24.525.reload, 1, !insn.addr !141
  %54 = add i64 %stack_var_-24.525.reload, %2, !insn.addr !142
  %55 = inttoptr i64 %54 to i8*, !insn.addr !143
  store i8 %7, i8* %55, align 1, !insn.addr !143
  store i32 %stack_var_-44.317.reload, i32* %stack_var_-44.2.reg2mem, !insn.addr !144
  store i32 %stack_var_-47.119.reload, i32* %stack_var_-47.0.reg2mem, !insn.addr !144
  store i32 %52, i32* %stack_var_-46.0.reg2mem, !insn.addr !144
  store i64 %53, i64* %stack_var_-24.4.reg2mem, !insn.addr !144
  br label %dec_label_pc_1749, !insn.addr !144

dec_label_pc_16ff:                                ; preds = %dec_label_pc_16c8
  %56 = trunc i32 %stack_var_-46.121.reload to i8
  %57 = icmp eq i8 %56, 1, !insn.addr !145
  %58 = trunc i32 %stack_var_-47.119.reload to i8
  %59 = icmp eq i8 %58, 1, !insn.addr !146
  %or.cond = or i1 %57, %59
  br i1 %or.cond, label %dec_label_pc_172d, label %dec_label_pc_1715, !insn.addr !147

dec_label_pc_1715:                                ; preds = %dec_label_pc_16ff
  store i32 %stack_var_-44.317.reload, i32* %stack_var_-44.2.reg2mem
  store i32 %stack_var_-44.317.reload, i32* %stack_var_-44.2.reg2mem
  store i32 %stack_var_-44.317.reload, i32* %stack_var_-44.2.reg2mem
  store i32 %stack_var_-44.317.reload, i32* %stack_var_-44.2.reg2mem
  store i32 %stack_var_-47.119.reload, i32* %stack_var_-47.0.reg2mem
  store i32 %stack_var_-47.119.reload, i32* %stack_var_-47.0.reg2mem
  store i32 %stack_var_-47.119.reload, i32* %stack_var_-47.0.reg2mem
  store i32 %stack_var_-47.119.reload, i32* %stack_var_-47.0.reg2mem
  store i32 %stack_var_-46.121.reload, i32* %stack_var_-46.0.reg2mem
  store i32 %stack_var_-46.121.reload, i32* %stack_var_-46.0.reg2mem
  store i32 %stack_var_-46.121.reload, i32* %stack_var_-46.0.reg2mem
  store i32 %stack_var_-46.121.reload, i32* %stack_var_-46.0.reg2mem
  store i64 %stack_var_-24.525.reload, i64* %stack_var_-24.4.reg2mem
  store i64 %stack_var_-24.525.reload, i64* %stack_var_-24.4.reg2mem
  store i64 %stack_var_-24.525.reload, i64* %stack_var_-24.4.reg2mem
  store i64 %stack_var_-24.525.reload, i64* %stack_var_-24.4.reg2mem
  switch i8 %7, label %dec_label_pc_172d [
    i8 32, label %dec_label_pc_1749
    i8 13, label %dec_label_pc_1749
    i8 10, label %dec_label_pc_1749
    i8 9, label %dec_label_pc_1749
  ]

dec_label_pc_172d:                                ; preds = %dec_label_pc_1715, %dec_label_pc_16ff
  %60 = add i64 %stack_var_-24.525.reload, 1, !insn.addr !148
  %61 = add i64 %stack_var_-24.525.reload, %2, !insn.addr !149
  %62 = inttoptr i64 %61 to i8*, !insn.addr !150
  store i8 %7, i8* %62, align 1, !insn.addr !150
  store i32 %stack_var_-44.317.reload, i32* %stack_var_-44.2.reg2mem, !insn.addr !151
  store i32 %stack_var_-47.119.reload, i32* %stack_var_-47.0.reg2mem, !insn.addr !151
  store i32 %stack_var_-46.121.reload, i32* %stack_var_-46.0.reg2mem, !insn.addr !151
  store i64 %60, i64* %stack_var_-24.4.reg2mem, !insn.addr !151
  br label %dec_label_pc_1749, !insn.addr !151

dec_label_pc_1749:                                ; preds = %dec_label_pc_15ef, %dec_label_pc_1715, %dec_label_pc_1715, %dec_label_pc_1715, %dec_label_pc_1715, %dec_label_pc_172d, %dec_label_pc_16ce, %dec_label_pc_16ad
  %stack_var_-24.4.reload = load i64, i64* %stack_var_-24.4.reg2mem
  %stack_var_-46.0.reload = load i32, i32* %stack_var_-46.0.reg2mem
  %stack_var_-47.0.reload = load i32, i32* %stack_var_-47.0.reg2mem
  %stack_var_-44.2.reload = load i32, i32* %stack_var_-44.2.reg2mem
  %63 = add nuw i64 %stack_var_-32.023.reload, 1, !insn.addr !152
  %exitcond28 = icmp eq i64 %63, %arg2
  store i64 %stack_var_-24.4.reload, i64* %stack_var_-24.525.reg2mem, !insn.addr !97
  store i64 %63, i64* %stack_var_-32.023.reg2mem, !insn.addr !97
  store i32 %stack_var_-46.0.reload, i32* %stack_var_-46.121.reg2mem, !insn.addr !97
  store i32 %stack_var_-47.0.reload, i32* %stack_var_-47.119.reg2mem, !insn.addr !97
  store i32 %stack_var_-44.2.reload, i32* %stack_var_-44.317.reg2mem, !insn.addr !97
  br i1 %exitcond28, label %dec_label_pc_175c, label %dec_label_pc_1585, !insn.addr !97

dec_label_pc_175c:                                ; preds = %dec_label_pc_1749, %dec_label_pc_1521
  %64 = inttoptr i64 %arg1 to i64*, !insn.addr !153
  %65 = call i64* @memcpy(i64* %64, i64* %1, i32 %0), !insn.addr !153
  call void @free(i64* %1), !insn.addr !154
  ret i64 ptrtoint (i32* @0 to i64), !insn.addr !155

; uselistorder directives
  uselistorder i32 %stack_var_-47.119.reload, { 5, 0, 1, 2, 4, 6, 3 }
  uselistorder i64 %stack_var_-24.3.reload, { 1, 0 }
  uselistorder i64 %stack_var_-24.214.reload, { 1, 0 }
  uselistorder i32 %39, { 0, 2, 1, 3 }
  uselistorder i64 %28, { 1, 0 }
  uselistorder i32 %stack_var_-44.0.reload, { 1, 0 }
  uselistorder i64 %stack_var_-24.1.reload, { 1, 0 }
  uselistorder i8 %7, { 4, 0, 3, 5, 2, 6, 1, 7 }
  uselistorder i64 %stack_var_-24.525.reload, { 13, 9, 0, 1, 2, 3, 12, 8, 6, 11, 7, 5, 10, 4 }
  uselistorder i32 %stack_var_-46.121.reload, { 6, 0, 1, 2, 5, 7, 8, 4, 3 }
  uselistorder i32 %stack_var_-44.317.reload, { 5, 0, 1, 2, 4, 3, 10, 6, 8, 7, 9 }
  uselistorder i32 %0, { 2, 1, 0 }
  uselistorder i64* %stack_var_-24.525.reg2mem, { 2, 0, 1 }
  uselistorder i64* %stack_var_-32.023.reg2mem, { 2, 0, 1 }
  uselistorder i32* %stack_var_-46.121.reg2mem, { 2, 0, 1 }
  uselistorder i32* %stack_var_-47.119.reg2mem, { 2, 0, 1 }
  uselistorder i32* %stack_var_-44.317.reg2mem, { 2, 0, 1 }
  uselistorder i64* %stack_var_-24.013.reg2mem, { 2, 0, 1 }
  uselistorder i32* %storemerge12.reg2mem, { 2, 0, 1 }
  uselistorder i32* %storemerge415.reg2mem, { 2, 0, 1 }
  uselistorder i64* %stack_var_-24.214.reg2mem, { 2, 0, 1 }
  uselistorder i32* %stack_var_-44.2.reg2mem, { 0, 8, 1, 2, 3, 7, 6, 5, 4 }
  uselistorder i32* %stack_var_-47.0.reg2mem, { 0, 8, 1, 2, 3, 7, 6, 5, 4 }
  uselistorder i32* %stack_var_-46.0.reg2mem, { 0, 8, 1, 2, 3, 7, 6, 5, 4 }
  uselistorder i64* %stack_var_-24.4.reg2mem, { 0, 8, 1, 2, 3, 7, 6, 5, 4 }
  uselistorder void (i64*)* @free, { 1, 0, 2 }
  uselistorder i64 1, { 5, 6, 7, 9, 8, 10, 3, 11, 4, 2, 1, 0 }
  uselistorder i32 4, { 1, 0 }
  uselistorder i64* (i64*, i32, i32)* @memset, { 1, 0, 2 }
  uselistorder i32 0, { 15, 0, 1, 7, 2, 3, 8, 4, 5, 6, 9, 10, 11, 12, 13, 14 }
  uselistorder i64* (i32)* @malloc, { 1, 0, 2 }
  uselistorder i32 2, { 0, 1, 3, 2 }
  uselistorder i64 %arg1, { 1, 0 }
  uselistorder label %dec_label_pc_1749, { 5, 1, 2, 3, 4, 6, 7, 0 }
  uselistorder label %dec_label_pc_168b, { 1, 0 }
  uselistorder label %dec_label_pc_15cd, { 1, 0 }
  uselistorder label %dec_label_pc_1585, { 1, 0 }
}

define i64 @handle_signal(i64 %arg1) local_unnamed_addr {
dec_label_pc_1786:
  %0 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([15 x i8], [15 x i8]* @global_var_2043, i64 0, i64 0), i8* bitcast (i8** @global_var_203d to i8*)), !insn.addr !156
  call void @exit(i32 1), !insn.addr !157
  ret i64 ptrtoint (i32* @0 to i64), !insn.addr !157

; uselistorder directives
  uselistorder i64 ptrtoint (i32* @0 to i64), { 2, 3, 0, 1 }
  uselistorder i64 0, { 9, 10, 0, 1, 6, 2, 3, 11, 12, 16, 13, 14, 17, 5, 4, 18, 7, 8, 15 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_17c0:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !158

; uselistorder directives
  uselistorder i32 1, { 1, 25, 29, 4, 30, 19, 18, 17, 16, 15, 14, 13, 12, 11, 10, 9, 8, 7, 6, 5, 3, 2, 26, 20, 31, 21, 27, 23, 22, 0, 28, 24 }
}

declare void @free(i64*) local_unnamed_addr

declare i32 @puts(i8*) local_unnamed_addr

declare i32 @write(i32, i64*, i32) local_unnamed_addr

declare void @__stack_chk_fail() local_unnamed_addr

declare i32 @printf(i8*, ...) local_unnamed_addr

declare i32 @lseek(i32, i32, i32) local_unnamed_addr

declare i64* @memset(i64*, i32, i32) local_unnamed_addr

declare i32 @close(i32) local_unnamed_addr

declare i32 @read(i32, i64*, i32) local_unnamed_addr

declare void (i32)* @signal(i32, void (i32)*) local_unnamed_addr

declare i64* @memcpy(i64*, i64*, i32) local_unnamed_addr

declare i64* @malloc(i32) local_unnamed_addr

declare i32 @open(i8*, i32, ...) local_unnamed_addr

declare void @exit(i32) local_unnamed_addr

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
!37 = !{i64 4853}
!38 = !{i64 4860}
!39 = !{i64 4875}
!40 = !{i64 4879}
!41 = !{i64 4891}
!42 = !{i64 4901}
!43 = !{i64 4906}
!44 = !{i64 4914}
!45 = !{i64 4918}
!46 = !{i64 4922}
!47 = !{i64 4935}
!48 = !{i64 4940}
!49 = !{i64 4943}
!50 = !{i64 4947}
!51 = !{i64 4959}
!52 = !{i64 4969}
!53 = !{i64 4986}
!54 = !{i64 4994}
!55 = !{i64 4997}
!56 = !{i64 5007}
!57 = !{i64 5018}
!58 = !{i64 5030}
!59 = !{i64 5039}
!60 = !{i64 5044}
!61 = !{i64 5051}
!62 = !{i64 5056}
!63 = !{i64 5065}
!64 = !{i64 5074}
!65 = !{i64 5076}
!66 = !{i64 5082}
!67 = !{i64 5083}
!68 = !{i64 5120}
!69 = !{i64 5128}
!70 = !{i64 5132}
!71 = !{i64 5159}
!72 = !{i64 5182}
!73 = !{i64 5190}
!74 = !{i64 5198}
!75 = !{i64 5210}
!76 = !{i64 5237}
!77 = !{i64 5263}
!78 = !{i64 5268}
!79 = !{i64 5272}
!80 = !{i64 5286}
!81 = !{i64 5291}
!82 = !{i64 5295}
!83 = !{i64 5296}
!84 = !{i64 5337}
!85 = !{i64 5345}
!86 = !{i64 5349}
!87 = !{i64 5374}
!88 = !{i64 5379}
!89 = !{i64 5383}
!90 = !{i64 5397}
!91 = !{i64 5402}
!92 = !{i64 5408}
!93 = !{i64 5409}
!94 = !{i64 5439}
!95 = !{i64 5468}
!96 = !{i64 5970}
!97 = !{i64 5974}
!98 = !{i64 5520}
!99 = !{i64 5526}
!100 = !{i64 5530}
!101 = !{i64 5544}
!102 = !{i64 5562}
!103 = !{i64 5565}
!104 = !{i64 5568}
!105 = !{i64 5613}
!106 = !{i64 5597}
!107 = !{i64 5600}
!108 = !{i64 5603}
!109 = !{i64 5619}
!110 = !{i64 5631}
!111 = !{i64 5638}
!112 = !{i64 5652}
!113 = !{i64 5655}
!114 = !{i64 5658}
!115 = !{i64 5675}
!116 = !{i64 5679}
!117 = !{i64 5693}
!118 = !{i64 5705}
!119 = !{i64 5712}
!120 = !{i64 5726}
!121 = !{i64 5729}
!122 = !{i64 5732}
!123 = !{i64 5734}
!124 = !{i64 5740}
!125 = !{i64 5752}
!126 = !{i64 5755}
!127 = !{i64 5758}
!128 = !{i64 5803}
!129 = !{i64 5775}
!130 = !{i64 5787}
!131 = !{i64 5790}
!132 = !{i64 5793}
!133 = !{i64 5809}
!134 = !{i64 5821}
!135 = !{i64 5824}
!136 = !{i64 5827}
!137 = !{i64 5832}
!138 = !{i64 5836}
!139 = !{i64 5842}
!140 = !{i64 5856}
!141 = !{i64 5864}
!142 = !{i64 5876}
!143 = !{i64 5883}
!144 = !{i64 5885}
!145 = !{i64 5894}
!146 = !{i64 5905}
!147 = !{i64 5896}
!148 = !{i64 5937}
!149 = !{i64 5949}
!150 = !{i64 5956}
!151 = !{i64 5958}
!152 = !{i64 5961}
!153 = !{i64 6002}
!154 = !{i64 6014}
!155 = !{i64 6021}
!156 = !{i64 6062}
!157 = !{i64 6072}
!158 = !{i64 6092}
