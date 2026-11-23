source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

%_IO_FILE = type { i32 }

@global_var_4010 = global i64 0
@global_var_2008 = constant [22 x i8] c"Usage: %s <filename>\0A\00"
@global_var_2020 = constant [33 x i8] c"Error: could not open file '%s'\0A\00"
@global_var_2041 = constant [6 x i8] c"virus\00"
@global_var_2047 = constant [26 x i8] c"Virus found in file '%s'\0A\00"
@global_var_2061 = constant [29 x i8] c"File '%s' contains a virus!\0A\00"
@global_var_207e = constant [21 x i8] c"File '%s' is clean.\0A\00"
@0 = external global i32
@1 = internal constant [2 x i8] c"r\00"
@2 = constant i8* getelementptr inbounds ([2 x i8], [2 x i8]* @1, i64 0, i64 0)
@global_var_201e = constant [2 x i8] c"r\00"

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

define void @function_10a0(i64* %d) local_unnamed_addr {
dec_label_pc_10a0:
  call void @__cxa_finalize(i64* %d), !insn.addr !6
  ret void, !insn.addr !6
}

define void @function_10b0(i64* %ptr) local_unnamed_addr {
dec_label_pc_10b0:
  call void @free(i64* %ptr), !insn.addr !7
  ret void, !insn.addr !7
}

define i32 @function_10c0(%_IO_FILE* %stream) local_unnamed_addr {
dec_label_pc_10c0:
  %0 = call i32 @fclose(%_IO_FILE* %stream), !insn.addr !8
  ret i32 %0, !insn.addr !8
}

define void @function_10d0() local_unnamed_addr {
dec_label_pc_10d0:
  call void @__stack_chk_fail(), !insn.addr !9
  ret void, !insn.addr !9
}

define i32 @function_10e0(i8* %format, ...) local_unnamed_addr {
dec_label_pc_10e0:
  %0 = call i32 (i8*, ...) @printf(i8* %format), !insn.addr !10
  ret i32 %0, !insn.addr !10
}

define %_IO_FILE* @function_10f0(i8* %filename, i8* %modes) local_unnamed_addr {
dec_label_pc_10f0:
  %0 = call %_IO_FILE* @fopen(i8* %filename, i8* %modes), !insn.addr !11
  ret %_IO_FILE* %0, !insn.addr !11
}

define i32 @function_1100(i8** %lineptr, i32* %n, %_IO_FILE* %stream) local_unnamed_addr {
dec_label_pc_1100:
  %0 = call i32 @getline(i8** %lineptr, i32* %n, %_IO_FILE* %stream), !insn.addr !12
  ret i32 %0, !insn.addr !12
}

define i8* @function_1110(i8* %haystack, i8* %needle) local_unnamed_addr {
dec_label_pc_1110:
  %0 = call i8* @strstr(i8* %haystack, i8* %needle), !insn.addr !13
  ret i8* %0, !insn.addr !13
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_1120:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !14
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !14
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !14
  %3 = call i32 @__libc_start_main(i64 4930, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !14
  %4 = call i64 @__asm_hlt(), !insn.addr !15
  unreachable, !insn.addr !15
}

define i64 @deregister_tm_clones() local_unnamed_addr {
dec_label_pc_1150:
  ret i64 ptrtoint (i64* @global_var_4010 to i64), !insn.addr !16
}

define i64 @register_tm_clones() local_unnamed_addr {
dec_label_pc_1180:
  ret i64 0, !insn.addr !17
}

define i64 @__do_global_dtors_aux() local_unnamed_addr {
dec_label_pc_11c0:
  %0 = alloca i64
  %1 = load i64, i64* %0
  %2 = load i8, i8* bitcast (i64* @global_var_4010 to i8*), align 8, !insn.addr !18
  %3 = icmp eq i8 %2, 0, !insn.addr !18
  %4 = icmp eq i1 %3, false, !insn.addr !19
  br i1 %4, label %dec_label_pc_11f8, label %dec_label_pc_11cd, !insn.addr !19

dec_label_pc_11cd:                                ; preds = %dec_label_pc_11c0
  %5 = load i64, i64* inttoptr (i64 16376 to i64*), align 8, !insn.addr !20
  %6 = icmp eq i64 %5, 0, !insn.addr !20
  br i1 %6, label %dec_label_pc_11e7, label %dec_label_pc_11db, !insn.addr !21

dec_label_pc_11db:                                ; preds = %dec_label_pc_11cd
  %7 = load i64, i64* inttoptr (i64 16392 to i64*), align 8, !insn.addr !22
  %8 = inttoptr i64 %7 to i64*, !insn.addr !23
  call void @__cxa_finalize(i64* %8), !insn.addr !23
  br label %dec_label_pc_11e7, !insn.addr !23

dec_label_pc_11e7:                                ; preds = %dec_label_pc_11db, %dec_label_pc_11cd
  %9 = call i64 @deregister_tm_clones(), !insn.addr !24
  store i8 1, i8* bitcast (i64* @global_var_4010 to i8*), align 8, !insn.addr !25
  ret i64 %9, !insn.addr !26

dec_label_pc_11f8:                                ; preds = %dec_label_pc_11c0
  ret i64 %1, !insn.addr !27
}

define i64 @frame_dummy() local_unnamed_addr {
dec_label_pc_1200:
  %0 = call i64 @register_tm_clones(), !insn.addr !28
  ret i64 %0, !insn.addr !28
}

define i64 @print_usage(i64 %arg1) local_unnamed_addr {
dec_label_pc_1209:
  %0 = inttoptr i64 %arg1 to i8*, !insn.addr !29
  %1 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([22 x i8], [22 x i8]* @global_var_2008, i64 0, i64 0), i8* %0), !insn.addr !29
  %2 = sext i32 %1 to i64, !insn.addr !29
  ret i64 %2, !insn.addr !30
}

define i64 @scan_file(i64 %arg1) local_unnamed_addr {
dec_label_pc_1237:
  %rax.0.reg2mem = alloca i64, !insn.addr !31
  %storemerge.reg2mem = alloca i64, !insn.addr !31
  %stack_var_-52.0.reg2mem = alloca i64, !insn.addr !31
  %stack_var_-40 = alloca i64, align 8
  %stack_var_-48 = alloca i8*, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !32
  store i8* null, i8** %stack_var_-48, align 8, !insn.addr !33
  store i64 0, i64* %stack_var_-40, align 8, !insn.addr !34
  %1 = inttoptr i64 %arg1 to i8*, !insn.addr !35
  %2 = call %_IO_FILE* @fopen(i8* %1, i8* getelementptr inbounds ([2 x i8], [2 x i8]* @global_var_201e, i64 0, i64 0)), !insn.addr !35
  %3 = icmp eq %_IO_FILE* %2, null, !insn.addr !36
  %4 = icmp eq i1 %3, false, !insn.addr !37
  br i1 %4, label %dec_label_pc_12ef.preheader, label %dec_label_pc_128e, !insn.addr !37

dec_label_pc_12ef.preheader:                      ; preds = %dec_label_pc_1237
  %5 = bitcast i64* %stack_var_-40 to i32*, !insn.addr !38
  br label %dec_label_pc_12ef

dec_label_pc_128e:                                ; preds = %dec_label_pc_1237
  %6 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([33 x i8], [33 x i8]* @global_var_2020, i64 0, i64 0), i8* %1), !insn.addr !39
  store i64 2, i64* %storemerge.reg2mem, !insn.addr !40
  br label %dec_label_pc_132c, !insn.addr !40

dec_label_pc_12b0:                                ; preds = %dec_label_pc_12ef
  %7 = load i8*, i8** %stack_var_-48, align 8, !insn.addr !41
  %8 = call i8* @strstr(i8* %7, i8* getelementptr inbounds ([6 x i8], [6 x i8]* @global_var_2041, i64 0, i64 0)), !insn.addr !42
  %9 = icmp eq i8* %8, null, !insn.addr !43
  br i1 %9, label %dec_label_pc_12ef, label %dec_label_pc_12cb, !insn.addr !44

dec_label_pc_12cb:                                ; preds = %dec_label_pc_12b0
  %10 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([26 x i8], [26 x i8]* @global_var_2047, i64 0, i64 0), i8* %1), !insn.addr !45
  store i64 0, i64* %stack_var_-52.0.reg2mem, !insn.addr !46
  br label %dec_label_pc_1311, !insn.addr !46

dec_label_pc_12ef:                                ; preds = %dec_label_pc_12ef.preheader, %dec_label_pc_12b0
  %11 = call i32 @getline(i8** nonnull %stack_var_-48, i32* nonnull %5, %_IO_FILE* %2), !insn.addr !38
  %12 = icmp eq i32 %11, -1, !insn.addr !47
  %13 = icmp eq i1 %12, false, !insn.addr !48
  store i64 1, i64* %stack_var_-52.0.reg2mem, !insn.addr !48
  br i1 %13, label %dec_label_pc_12b0, label %dec_label_pc_1311, !insn.addr !48

dec_label_pc_1311:                                ; preds = %dec_label_pc_12ef, %dec_label_pc_12cb
  %stack_var_-52.0.reload = load i64, i64* %stack_var_-52.0.reg2mem
  %14 = load i8*, i8** %stack_var_-48, align 8, !insn.addr !49
  %15 = bitcast i8* %14 to i64*
  call void @free(i64* %15), !insn.addr !50
  %16 = call i32 @fclose(%_IO_FILE* %2), !insn.addr !51
  store i64 %stack_var_-52.0.reload, i64* %storemerge.reg2mem, !insn.addr !52
  br label %dec_label_pc_132c, !insn.addr !52

dec_label_pc_132c:                                ; preds = %dec_label_pc_1311, %dec_label_pc_128e
  %storemerge.reload = load i64, i64* %storemerge.reg2mem
  %17 = call i64 @__readfsqword(i64 40), !insn.addr !53
  %18 = icmp eq i64 %0, %17, !insn.addr !53
  store i64 %storemerge.reload, i64* %rax.0.reg2mem, !insn.addr !54
  br i1 %18, label %dec_label_pc_1340, label %dec_label_pc_133b, !insn.addr !54

dec_label_pc_133b:                                ; preds = %dec_label_pc_132c
  call void @__stack_chk_fail(), !insn.addr !55
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !55
  br label %dec_label_pc_1340, !insn.addr !55

dec_label_pc_1340:                                ; preds = %dec_label_pc_133b, %dec_label_pc_132c
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !56

; uselistorder directives
  uselistorder i8* %1, { 1, 0, 2 }
  uselistorder i8** %stack_var_-48, { 2, 3, 1, 0 }
  uselistorder i64* %storemerge.reg2mem, { 0, 2, 1 }
  uselistorder label %dec_label_pc_12ef, { 1, 0 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_1342:
  %storemerge.reg2mem = alloca i64, !insn.addr !57
  %0 = ptrtoint i8** %argv to i64
  %1 = trunc i64 %argc to i32, !insn.addr !58
  %2 = icmp eq i32 %1, 2, !insn.addr !59
  br i1 %2, label %dec_label_pc_1371, label %dec_label_pc_135b, !insn.addr !60

dec_label_pc_135b:                                ; preds = %dec_label_pc_1342
  %3 = call i64 @print_usage(i64 %0), !insn.addr !61
  store i64 1, i64* %storemerge.reg2mem, !insn.addr !62
  br label %dec_label_pc_13de, !insn.addr !62

dec_label_pc_1371:                                ; preds = %dec_label_pc_1342
  %4 = add i64 %0, 8, !insn.addr !63
  %5 = inttoptr i64 %4 to i64*, !insn.addr !64
  %6 = load i64, i64* %5, align 8, !insn.addr !64
  %7 = call i64 @scan_file(i64 %6), !insn.addr !65
  %8 = trunc i64 %7 to i32, !insn.addr !66
  %9 = icmp eq i32 %8, 0, !insn.addr !67
  %10 = icmp eq i1 %9, false, !insn.addr !68
  br i1 %10, label %dec_label_pc_13b1, label %dec_label_pc_138d, !insn.addr !68

dec_label_pc_138d:                                ; preds = %dec_label_pc_1371
  %11 = load i64, i64* %5, align 8, !insn.addr !69
  %12 = inttoptr i64 %11 to i8*, !insn.addr !70
  %13 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([29 x i8], [29 x i8]* @global_var_2061, i64 0, i64 0), i8* %12), !insn.addr !70
  store i64 0, i64* %storemerge.reg2mem, !insn.addr !71
  br label %dec_label_pc_13de, !insn.addr !71

dec_label_pc_13b1:                                ; preds = %dec_label_pc_1371
  %14 = icmp eq i32 %8, 1, !insn.addr !72
  %15 = icmp eq i1 %14, false, !insn.addr !73
  store i64 0, i64* %storemerge.reg2mem, !insn.addr !73
  br i1 %15, label %dec_label_pc_13de, label %dec_label_pc_13b7, !insn.addr !73

dec_label_pc_13b7:                                ; preds = %dec_label_pc_13b1
  %16 = load i64, i64* %5, align 8, !insn.addr !74
  %17 = inttoptr i64 %16 to i8*, !insn.addr !75
  %18 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([21 x i8], [21 x i8]* @global_var_207e, i64 0, i64 0), i8* %17), !insn.addr !75
  store i64 0, i64* %storemerge.reg2mem, !insn.addr !75
  br label %dec_label_pc_13de, !insn.addr !75

dec_label_pc_13de:                                ; preds = %dec_label_pc_138d, %dec_label_pc_13b1, %dec_label_pc_13b7, %dec_label_pc_135b
  %storemerge.reload = load i64, i64* %storemerge.reg2mem
  ret i64 %storemerge.reload, !insn.addr !76

; uselistorder directives
  uselistorder i64* %5, { 1, 0, 2 }
  uselistorder i64 %0, { 1, 0 }
  uselistorder i64* %storemerge.reg2mem, { 0, 3, 2, 1, 4 }
  uselistorder i32 (i8*, ...)* @printf, { 4, 3, 2, 1, 0, 5 }
  uselistorder i64 0, { 2, 10, 11, 1, 0, 12, 13, 3, 14, 15, 16, 17, 18, 19, 5, 6, 23, 20, 21, 24, 7, 4, 25, 8, 9, 22 }
  uselistorder label %dec_label_pc_13de, { 2, 1, 0, 3 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_13e0:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !77

; uselistorder directives
  uselistorder i32 1, { 1, 7, 2, 8, 9, 5, 4, 3, 0, 10, 6 }
}

declare void @free(i64*) local_unnamed_addr

declare i32 @fclose(%_IO_FILE*) local_unnamed_addr

declare void @__stack_chk_fail() local_unnamed_addr

declare i32 @printf(i8*, ...) local_unnamed_addr

declare %_IO_FILE* @fopen(i8*, i8*) local_unnamed_addr

declare i32 @getline(i8**, i32*, %_IO_FILE*) local_unnamed_addr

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
!6 = !{i64 4260}
!7 = !{i64 4276}
!8 = !{i64 4292}
!9 = !{i64 4308}
!10 = !{i64 4324}
!11 = !{i64 4340}
!12 = !{i64 4356}
!13 = !{i64 4372}
!14 = !{i64 4415}
!15 = !{i64 4421}
!16 = !{i64 4472}
!17 = !{i64 4536}
!18 = !{i64 4548}
!19 = !{i64 4555}
!20 = !{i64 4558}
!21 = !{i64 4569}
!22 = !{i64 4571}
!23 = !{i64 4578}
!24 = !{i64 4583}
!25 = !{i64 4588}
!26 = !{i64 4596}
!27 = !{i64 4600}
!28 = !{i64 4612}
!29 = !{i64 4655}
!30 = !{i64 4662}
!31 = !{i64 4663}
!32 = !{i64 4679}
!33 = !{i64 4694}
!34 = !{i64 4702}
!35 = !{i64 4734}
!36 = !{i64 4743}
!37 = !{i64 4748}
!38 = !{i64 4865}
!39 = !{i64 4772}
!40 = !{i64 4782}
!41 = !{i64 4784}
!42 = !{i64 4801}
!43 = !{i64 4806}
!44 = !{i64 4809}
!45 = !{i64 4833}
!46 = !{i64 4845}
!47 = !{i64 4874}
!48 = !{i64 4879}
!49 = !{i64 4881}
!50 = !{i64 4888}
!51 = !{i64 4900}
!52 = !{i64 4905}
!53 = !{i64 4912}
!54 = !{i64 4921}
!55 = !{i64 4923}
!56 = !{i64 4929}
!57 = !{i64 4930}
!58 = !{i64 4942}
!59 = !{i64 4949}
!60 = !{i64 4953}
!61 = !{i64 4965}
!62 = !{i64 4975}
!63 = !{i64 4981}
!64 = !{i64 4985}
!65 = !{i64 4991}
!66 = !{i64 4996}
!67 = !{i64 4999}
!68 = !{i64 5003}
!69 = !{i64 5013}
!70 = !{i64 5034}
!71 = !{i64 5039}
!72 = !{i64 5041}
!73 = !{i64 5045}
!74 = !{i64 5055}
!75 = !{i64 5076}
!76 = !{i64 5087}
!77 = !{i64 5100}
