source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

%_IO_FILE = type { i32 }

@global_var_2004 = constant [11 x i8] c"/lib/%s.so\00"
@global_var_200f = constant [27 x i8] c"Error loading library: %s\0A\00"
@global_var_202a = local_unnamed_addr constant [5 x i8] c"libm\00"
@global_var_202f = local_unnamed_addr constant [5 x i8] c"libc\00"
@global_var_2034 = local_unnamed_addr constant [6 x i8] c"libdl\00"
@global_var_203a = constant [22 x i8] c"Invalid library name\0A\00"
@global_var_2050 = constant [26 x i8] c"Usage: %s <library_name>\0A\00"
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

define void @function_10b0(i64* %d) local_unnamed_addr {
dec_label_pc_10b0:
  call void @__cxa_finalize(i64* %d), !insn.addr !6
  ret void, !insn.addr !6
}

define i8* @function_10c0() local_unnamed_addr {
dec_label_pc_10c0:
  %0 = call i8* @dlerror(), !insn.addr !7
  ret i8* %0, !insn.addr !7
}

define void @function_10d0() local_unnamed_addr {
dec_label_pc_10d0:
  call void @__stack_chk_fail(), !insn.addr !8
  ret void, !insn.addr !8
}

define i32 @function_10e0(i8* %s, i32 %maxlen, i8* %format, ...) local_unnamed_addr {
dec_label_pc_10e0:
  %0 = call i32 (i8*, i32, i8*, ...) @snprintf(i8* %s, i32 %maxlen, i8* %format), !insn.addr !9
  ret i32 %0, !insn.addr !9
}

define i32 @function_10f0(i8* %s1, i8* %s2) local_unnamed_addr {
dec_label_pc_10f0:
  %0 = call i32 @strcmp(i8* %s1, i8* %s2), !insn.addr !10
  ret i32 %0, !insn.addr !10
}

define i64* @function_1100(i8* %file, i32 %mode) local_unnamed_addr {
dec_label_pc_1100:
  %0 = call i64* @dlopen(i8* %file, i32 %mode), !insn.addr !11
  ret i64* %0, !insn.addr !11
}

define i32 @function_1110(%_IO_FILE* %stream, i8* %format, ...) local_unnamed_addr {
dec_label_pc_1110:
  %0 = call i32 (%_IO_FILE*, i8*, ...) @fprintf(%_IO_FILE* %stream, i8* %format), !insn.addr !12
  ret i32 %0, !insn.addr !12
}

define i32 @function_1120(i64* %ptr, i32 %size, i32 %n, %_IO_FILE* %s) local_unnamed_addr {
dec_label_pc_1120:
  %0 = call i32 @fwrite(i64* %ptr, i32 %size, i32 %n, %_IO_FILE* %s), !insn.addr !13
  ret i32 %0, !insn.addr !13
}

define i32 @function_1130(i64* %handle) local_unnamed_addr {
dec_label_pc_1130:
  %0 = call i32 @dlclose(i64* %handle), !insn.addr !14
  ret i32 %0, !insn.addr !14
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_1140:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !15
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !15
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !15
  %3 = call i32 @__libc_start_main(i64 5237, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !15
  %4 = call i64 @__asm_hlt(), !insn.addr !16
  unreachable, !insn.addr !16
}

define i64 @deregister_tm_clones() local_unnamed_addr {
dec_label_pc_1170:
  ret i64 16400, !insn.addr !17
}

define i64 @register_tm_clones() local_unnamed_addr {
dec_label_pc_11a0:
  ret i64 0, !insn.addr !18
}

define i64 @__do_global_dtors_aux() local_unnamed_addr {
dec_label_pc_11e0:
  %0 = alloca i64
  %1 = load i64, i64* %0
  %2 = load i8, i8* @global_var_4028, align 1, !insn.addr !19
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
  store i8 1, i8* @global_var_4028, align 1, !insn.addr !26
  ret i64 %9, !insn.addr !27

dec_label_pc_1218:                                ; preds = %dec_label_pc_11e0
  ret i64 %1, !insn.addr !28

; uselistorder directives
  uselistorder i8 0, { 1, 0 }
  uselistorder i8* @global_var_4028, { 1, 0 }
}

define i64 @frame_dummy() local_unnamed_addr {
dec_label_pc_1220:
  %0 = call i64 @register_tm_clones(), !insn.addr !29
  ret i64 %0, !insn.addr !29
}

define i64 @function_bad(i64 %arg1) local_unnamed_addr {
dec_label_pc_1229:
  %rax.0.reg2mem = alloca i64, !insn.addr !30
  %stack_var_-280 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !31
  %1 = bitcast i64* %stack_var_-280 to i8*, !insn.addr !32
  %2 = inttoptr i64 %arg1 to i8*, !insn.addr !32
  %3 = call i32 (i8*, i32, i8*, ...) @snprintf(i8* nonnull %1, i32 256, i8* getelementptr inbounds ([11 x i8], [11 x i8]* @global_var_2004, i64 0, i64 0), i8* %2), !insn.addr !32
  %4 = call i64* @dlopen(i8* nonnull %1, i32 1), !insn.addr !33
  %5 = icmp eq i64* %4, null, !insn.addr !34
  %6 = icmp eq i1 %5, false, !insn.addr !35
  br i1 %6, label %dec_label_pc_12c5, label %dec_label_pc_129d, !insn.addr !35

dec_label_pc_129d:                                ; preds = %dec_label_pc_1229
  %7 = call i8* @dlerror(), !insn.addr !36
  %8 = load %_IO_FILE*, %_IO_FILE** @global_var_4020, align 8, !insn.addr !37
  %9 = call i32 (%_IO_FILE*, i8*, ...) @fprintf(%_IO_FILE* %8, i8* getelementptr inbounds ([27 x i8], [27 x i8]* @global_var_200f, i64 0, i64 0), i8* %7), !insn.addr !38
  br label %dec_label_pc_12d4, !insn.addr !39

dec_label_pc_12c5:                                ; preds = %dec_label_pc_1229
  %10 = call i32 @dlclose(i64* %4), !insn.addr !40
  br label %dec_label_pc_12d4, !insn.addr !40

dec_label_pc_12d4:                                ; preds = %dec_label_pc_12c5, %dec_label_pc_129d
  %11 = call i64 @__readfsqword(i64 40), !insn.addr !41
  %12 = icmp eq i64 %0, %11, !insn.addr !41
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !42
  br i1 %12, label %dec_label_pc_12e8, label %dec_label_pc_12e3, !insn.addr !42

dec_label_pc_12e3:                                ; preds = %dec_label_pc_12d4
  call void @__stack_chk_fail(), !insn.addr !43
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !43
  br label %dec_label_pc_12e8, !insn.addr !43

dec_label_pc_12e8:                                ; preds = %dec_label_pc_12e3, %dec_label_pc_12d4
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !44
}

define i64 @function_good(i64 %arg1) local_unnamed_addr {
dec_label_pc_12ea:
  %rax.0.reg2mem = alloca i64, !insn.addr !45
  %storemerge1.reg2mem = alloca i32, !insn.addr !45
  %.reg2mem = alloca i64, !insn.addr !45
  %stack_var_-280 = alloca i64, align 8
  %stack_var_-8 = alloca i64, align 8
  %0 = ptrtoint i64* %stack_var_-8 to i64, !insn.addr !46
  %1 = call i64 @__readfsqword(i64 40), !insn.addr !47
  %2 = add i64 %0, -304, !insn.addr !48
  %3 = inttoptr i64 %2 to i64*, !insn.addr !48
  %4 = load i64, i64* %3, align 8, !insn.addr !48
  %5 = icmp eq i64 %4, 0, !insn.addr !49
  %6 = icmp eq i1 %5, false, !insn.addr !50
  br i1 %6, label %dec_label_pc_135a.lr.ph, label %dec_label_pc_13b1.critedge, !insn.addr !50

dec_label_pc_135a.lr.ph:                          ; preds = %dec_label_pc_12ea
  %7 = inttoptr i64 %arg1 to i8*
  store i64 %4, i64* %.reg2mem
  store i32 0, i32* %storemerge1.reg2mem
  br label %dec_label_pc_135a

dec_label_pc_135a:                                ; preds = %dec_label_pc_135a.lr.ph, %dec_label_pc_1393
  %.reload = load i64, i64* %.reg2mem
  %8 = inttoptr i64 %.reload to i8*, !insn.addr !51
  %9 = call i32 @strcmp(i8* %7, i8* %8), !insn.addr !51
  %10 = icmp eq i32 %9, 0, !insn.addr !52
  %11 = icmp eq i1 %10, false, !insn.addr !53
  br i1 %11, label %dec_label_pc_1393, label %dec_label_pc_13d9, !insn.addr !53

dec_label_pc_1393:                                ; preds = %dec_label_pc_135a
  %storemerge1.reload = load i32, i32* %storemerge1.reg2mem
  %12 = add i32 %storemerge1.reload, 1, !insn.addr !54
  %13 = sext i32 %12 to i64, !insn.addr !55
  %14 = mul i64 %13, 8, !insn.addr !48
  %15 = add i64 %14, %2, !insn.addr !48
  %16 = inttoptr i64 %15 to i64*, !insn.addr !48
  %17 = load i64, i64* %16, align 8, !insn.addr !48
  %18 = icmp eq i64 %17, 0, !insn.addr !49
  %19 = icmp eq i1 %18, false, !insn.addr !50
  store i64 %17, i64* %.reg2mem, !insn.addr !50
  store i32 %12, i32* %storemerge1.reg2mem, !insn.addr !50
  br i1 %19, label %dec_label_pc_135a, label %dec_label_pc_13b1.critedge, !insn.addr !50

dec_label_pc_13b1.critedge:                       ; preds = %dec_label_pc_1393, %dec_label_pc_12ea
  %20 = load %_IO_FILE*, %_IO_FILE** @global_var_4020, align 8, !insn.addr !56
  %21 = call i32 @fwrite(i64* bitcast ([22 x i8]* @global_var_203a to i64*), i32 1, i32 21, %_IO_FILE* %20), !insn.addr !57
  br label %dec_label_pc_145f, !insn.addr !58

dec_label_pc_13d9:                                ; preds = %dec_label_pc_135a
  %22 = bitcast i64* %stack_var_-280 to i8*, !insn.addr !59
  %23 = call i32 (i8*, i32, i8*, ...) @snprintf(i8* nonnull %22, i32 256, i8* getelementptr inbounds ([11 x i8], [11 x i8]* @global_var_2004, i64 0, i64 0), i8* %7), !insn.addr !59
  %24 = call i64* @dlopen(i8* nonnull %22, i32 1), !insn.addr !60
  %25 = icmp eq i64* %24, null, !insn.addr !61
  %26 = icmp eq i1 %25, false, !insn.addr !62
  br i1 %26, label %dec_label_pc_1450, label %dec_label_pc_1428, !insn.addr !62

dec_label_pc_1428:                                ; preds = %dec_label_pc_13d9
  %27 = call i8* @dlerror(), !insn.addr !63
  %28 = load %_IO_FILE*, %_IO_FILE** @global_var_4020, align 8, !insn.addr !64
  %29 = call i32 (%_IO_FILE*, i8*, ...) @fprintf(%_IO_FILE* %28, i8* getelementptr inbounds ([27 x i8], [27 x i8]* @global_var_200f, i64 0, i64 0), i8* %27), !insn.addr !65
  br label %dec_label_pc_145f, !insn.addr !66

dec_label_pc_1450:                                ; preds = %dec_label_pc_13d9
  %30 = call i32 @dlclose(i64* %24), !insn.addr !67
  br label %dec_label_pc_145f, !insn.addr !67

dec_label_pc_145f:                                ; preds = %dec_label_pc_1450, %dec_label_pc_1428, %dec_label_pc_13b1.critedge
  %31 = call i64 @__readfsqword(i64 40), !insn.addr !68
  %32 = icmp eq i64 %1, %31, !insn.addr !68
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !69
  br i1 %32, label %dec_label_pc_1473, label %dec_label_pc_146e, !insn.addr !69

dec_label_pc_146e:                                ; preds = %dec_label_pc_145f
  call void @__stack_chk_fail(), !insn.addr !70
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !70
  br label %dec_label_pc_1473, !insn.addr !70

dec_label_pc_1473:                                ; preds = %dec_label_pc_146e, %dec_label_pc_145f
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !71

; uselistorder directives
  uselistorder i64* %.reg2mem, { 1, 0, 2 }
  uselistorder i32* %storemerge1.reg2mem, { 1, 0, 2 }
  uselistorder void ()* @__stack_chk_fail, { 1, 0, 2 }
  uselistorder i32 (i64*)* @dlclose, { 1, 0, 2 }
  uselistorder i8* ()* @dlerror, { 1, 0, 2 }
  uselistorder i64* (i8*, i32)* @dlopen, { 1, 0, 2 }
  uselistorder i32 0, { 1, 0 }
  uselistorder i1 false, { 1, 3, 2, 0, 4, 5 }
  uselistorder label %dec_label_pc_135a, { 1, 0 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_1475:
  %storemerge.reg2mem = alloca i64, !insn.addr !72
  %0 = trunc i64 %argc to i32, !insn.addr !73
  %1 = icmp sgt i32 %0, 1, !insn.addr !74
  br i1 %1, label %dec_label_pc_14ba, label %dec_label_pc_148e, !insn.addr !74

dec_label_pc_148e:                                ; preds = %dec_label_pc_1475
  %2 = load %_IO_FILE*, %_IO_FILE** @global_var_4020, align 8, !insn.addr !75
  %3 = call i32 (%_IO_FILE*, i8*, ...) @fprintf(%_IO_FILE* %2, i8* getelementptr inbounds ([26 x i8], [26 x i8]* @global_var_2050, i64 0, i64 0), i8** %argv), !insn.addr !76
  store i64 1, i64* %storemerge.reg2mem, !insn.addr !77
  br label %dec_label_pc_14e5, !insn.addr !77

dec_label_pc_14ba:                                ; preds = %dec_label_pc_1475
  %4 = ptrtoint i8** %argv to i64
  %5 = add i64 %4, 8, !insn.addr !78
  %6 = inttoptr i64 %5 to i64*, !insn.addr !79
  %7 = load i64, i64* %6, align 8, !insn.addr !79
  %8 = call i64 @function_bad(i64 %7), !insn.addr !80
  %9 = load i64, i64* %6, align 8, !insn.addr !81
  %10 = call i64 @function_good(i64 %9), !insn.addr !82
  store i64 0, i64* %storemerge.reg2mem, !insn.addr !83
  br label %dec_label_pc_14e5, !insn.addr !83

dec_label_pc_14e5:                                ; preds = %dec_label_pc_14ba, %dec_label_pc_148e
  %storemerge.reload = load i64, i64* %storemerge.reg2mem
  ret i64 %storemerge.reload, !insn.addr !84

; uselistorder directives
  uselistorder i64* %storemerge.reg2mem, { 0, 2, 1 }
  uselistorder i64 8, { 1, 0 }
  uselistorder i32 (%_IO_FILE*, i8*, ...)* @fprintf, { 2, 1, 0, 3 }
  uselistorder i64 0, { 0, 6, 7, 1, 12, 5, 2, 8, 9, 10, 11, 13, 4, 3, 14 }
  uselistorder %_IO_FILE** @global_var_4020, { 3, 2, 1, 0 }
  uselistorder i8** %argv, { 1, 0 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_14e8:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !85

; uselistorder directives
  uselistorder i32 1, { 1, 11, 2, 8, 9, 16, 13, 12, 5, 4, 3, 10, 14, 6, 0, 15, 7 }
}

declare i8* @dlerror() local_unnamed_addr

declare void @__stack_chk_fail() local_unnamed_addr

declare i32 @snprintf(i8*, i32, i8*, ...) local_unnamed_addr

declare i32 @strcmp(i8*, i8*) local_unnamed_addr

declare i64* @dlopen(i8*, i32) local_unnamed_addr

declare i32 @fprintf(%_IO_FILE*, i8*, ...) local_unnamed_addr

declare i32 @fwrite(i64*, i32, i32, %_IO_FILE*) local_unnamed_addr

declare i32 @dlclose(i64*) local_unnamed_addr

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
!31 = !{i64 4671}
!32 = !{i64 4723}
!33 = !{i64 4743}
!34 = !{i64 4755}
!35 = !{i64 4763}
!36 = !{i64 4765}
!37 = !{i64 4773}
!38 = !{i64 4798}
!39 = !{i64 4803}
!40 = !{i64 4815}
!41 = !{i64 4824}
!42 = !{i64 4833}
!43 = !{i64 4835}
!44 = !{i64 4841}
!45 = !{i64 4842}
!46 = !{i64 4847}
!47 = !{i64 4864}
!48 = !{i64 5019}
!49 = !{i64 5027}
!50 = !{i64 5030}
!51 = !{i64 4983}
!52 = !{i64 4988}
!53 = !{i64 4990}
!54 = !{i64 5004}
!55 = !{i64 5017}
!56 = !{i64 5041}
!57 = !{i64 5071}
!58 = !{i64 5076}
!59 = !{i64 5118}
!60 = !{i64 5138}
!61 = !{i64 5150}
!62 = !{i64 5158}
!63 = !{i64 5160}
!64 = !{i64 5168}
!65 = !{i64 5193}
!66 = !{i64 5198}
!67 = !{i64 5210}
!68 = !{i64 5219}
!69 = !{i64 5228}
!70 = !{i64 5230}
!71 = !{i64 5236}
!72 = !{i64 5237}
!73 = !{i64 5249}
!74 = !{i64 5260}
!75 = !{i64 5269}
!76 = !{i64 5294}
!77 = !{i64 5304}
!78 = !{i64 5310}
!79 = !{i64 5314}
!80 = !{i64 5320}
!81 = !{i64 5333}
!82 = !{i64 5339}
!83 = !{i64 5344}
!84 = !{i64 5350}
!85 = !{i64 5364}
