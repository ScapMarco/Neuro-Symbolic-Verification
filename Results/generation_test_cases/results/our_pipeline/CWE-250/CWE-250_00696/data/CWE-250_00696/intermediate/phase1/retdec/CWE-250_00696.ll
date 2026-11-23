source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

%_IO_FILE = type { i32 }

@global_var_4010 = global i64 0
@global_var_430 = local_unnamed_addr global i64 0
@global_var_2008 = constant [22 x i8] c"Running with uid: %d\0A\00"
@global_var_2020 = constant [12 x i8] c"/etc/shadow\00"
@global_var_202c = constant [21 x i8] c"Read from shadow: %s\00"
@global_var_2041 = constant [12 x i8] c"/etc/passwd\00"
@global_var_204d = constant [21 x i8] c"Read from passwd: %s\00"
@global_var_2068 = constant [42 x i8] c"Privileges dropped, running with uid: %d\0A\00"
@0 = external global i32
@1 = internal constant [2 x i8] c"r\00"
@2 = constant i8* getelementptr inbounds ([2 x i8], [2 x i8]* @1, i64 0, i64 0)
@global_var_400 = global i32 0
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

define void @function_10b0(i64* %d) local_unnamed_addr {
dec_label_pc_10b0:
  call void @__cxa_finalize(i64* %d), !insn.addr !6
  ret void, !insn.addr !6
}

define i32 @function_10c0(%_IO_FILE* %stream) local_unnamed_addr {
dec_label_pc_10c0:
  %0 = call i32 @fclose(%_IO_FILE* %stream), !insn.addr !7
  ret i32 %0, !insn.addr !7
}

define void @function_10d0() local_unnamed_addr {
dec_label_pc_10d0:
  call void @__stack_chk_fail(), !insn.addr !8
  ret void, !insn.addr !8
}

define i32 @function_10e0() local_unnamed_addr {
dec_label_pc_10e0:
  %0 = call i32 @getuid(), !insn.addr !9
  ret i32 %0, !insn.addr !9
}

define i32 @function_10f0(i8* %format, ...) local_unnamed_addr {
dec_label_pc_10f0:
  %0 = call i32 (i8*, ...) @printf(i8* %format), !insn.addr !10
  ret i32 %0, !insn.addr !10
}

define i8* @function_1100(i8* %s, i32 %n, %_IO_FILE* %stream) local_unnamed_addr {
dec_label_pc_1100:
  %0 = call i8* @fgets(i8* %s, i32 %n, %_IO_FILE* %stream), !insn.addr !11
  ret i8* %0, !insn.addr !11
}

define %_IO_FILE* @function_1110(i8* %filename, i8* %modes) local_unnamed_addr {
dec_label_pc_1110:
  %0 = call %_IO_FILE* @fopen(i8* %filename, i8* %modes), !insn.addr !12
  ret %_IO_FILE* %0, !insn.addr !12
}

define i32 @function_1120(i8* %nptr) local_unnamed_addr {
dec_label_pc_1120:
  %0 = call i32 @atoi(i8* %nptr), !insn.addr !13
  ret i32 %0, !insn.addr !13
}

define i32 @function_1130(i32 %uid) local_unnamed_addr {
dec_label_pc_1130:
  %0 = call i32 @setuid(i32 %uid), !insn.addr !14
  ret i32 %0, !insn.addr !14
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_1140:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !15
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !15
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !15
  %3 = call i32 @__libc_start_main(i64 5085, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !15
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

define i64 @function_bad(i64 %arg1) local_unnamed_addr {
dec_label_pc_1229:
  %rax.0.reg2mem = alloca i64, !insn.addr !30
  %stack_var_-1048 = alloca i64, align 8
  %0 = trunc i64 %arg1 to i32, !insn.addr !31
  %1 = call i64 @__readfsqword(i64 40), !insn.addr !32
  %2 = call i32 @setuid(i32 %0), !insn.addr !33
  %3 = call i32 @getuid(), !insn.addr !34
  %4 = zext i32 %3 to i64, !insn.addr !35
  %5 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([22 x i8], [22 x i8]* @global_var_2008, i64 0, i64 0), i64 %4), !insn.addr !36
  %6 = call %_IO_FILE* @fopen(i8* getelementptr inbounds ([12 x i8], [12 x i8]* @global_var_2020, i64 0, i64 0), i8* getelementptr inbounds ([2 x i8], [2 x i8]* @global_var_201e, i64 0, i64 0)), !insn.addr !37
  %7 = icmp eq %_IO_FILE* %6, null, !insn.addr !38
  br i1 %7, label %dec_label_pc_12ec, label %dec_label_pc_129f, !insn.addr !39

dec_label_pc_129f:                                ; preds = %dec_label_pc_1229
  %8 = bitcast i64* %stack_var_-1048 to i8*, !insn.addr !40
  %9 = call i8* @fgets(i8* nonnull %8, i32 ptrtoint (i32* @global_var_400 to i32), %_IO_FILE* nonnull %6), !insn.addr !40
  %10 = icmp eq i8* %9, null, !insn.addr !41
  br i1 %10, label %dec_label_pc_12dd, label %dec_label_pc_12bf, !insn.addr !42

dec_label_pc_12bf:                                ; preds = %dec_label_pc_129f
  %11 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([21 x i8], [21 x i8]* @global_var_202c, i64 0, i64 0), i64* nonnull %stack_var_-1048), !insn.addr !43
  br label %dec_label_pc_12dd, !insn.addr !43

dec_label_pc_12dd:                                ; preds = %dec_label_pc_12bf, %dec_label_pc_129f
  %12 = call i32 @fclose(%_IO_FILE* nonnull %6), !insn.addr !44
  br label %dec_label_pc_12ec, !insn.addr !44

dec_label_pc_12ec:                                ; preds = %dec_label_pc_12dd, %dec_label_pc_1229
  %13 = call i64 @__readfsqword(i64 40), !insn.addr !45
  %14 = icmp eq i64 %1, %13, !insn.addr !45
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !46
  br i1 %14, label %dec_label_pc_1301, label %dec_label_pc_12fc, !insn.addr !46

dec_label_pc_12fc:                                ; preds = %dec_label_pc_12ec
  call void @__stack_chk_fail(), !insn.addr !47
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !47
  br label %dec_label_pc_1301, !insn.addr !47

dec_label_pc_1301:                                ; preds = %dec_label_pc_12fc, %dec_label_pc_12ec
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !48
}

define i64 @function_good(i64 %arg1) local_unnamed_addr {
dec_label_pc_1303:
  %rax.0.reg2mem = alloca i64, !insn.addr !49
  %stack_var_-1048 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !50
  %1 = call %_IO_FILE* @fopen(i8* getelementptr inbounds ([12 x i8], [12 x i8]* @global_var_2041, i64 0, i64 0), i8* getelementptr inbounds ([2 x i8], [2 x i8]* @global_var_201e, i64 0, i64 0)), !insn.addr !51
  %2 = icmp eq %_IO_FILE* %1, null, !insn.addr !52
  br i1 %2, label %dec_label_pc_139e, label %dec_label_pc_1351, !insn.addr !53

dec_label_pc_1351:                                ; preds = %dec_label_pc_1303
  %3 = bitcast i64* %stack_var_-1048 to i8*, !insn.addr !54
  %4 = call i8* @fgets(i8* nonnull %3, i32 ptrtoint (i32* @global_var_400 to i32), %_IO_FILE* nonnull %1), !insn.addr !54
  %5 = icmp eq i8* %4, null, !insn.addr !55
  br i1 %5, label %dec_label_pc_138f, label %dec_label_pc_1371, !insn.addr !56

dec_label_pc_1371:                                ; preds = %dec_label_pc_1351
  %6 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([21 x i8], [21 x i8]* @global_var_204d, i64 0, i64 0), i64* nonnull %stack_var_-1048), !insn.addr !57
  br label %dec_label_pc_138f, !insn.addr !57

dec_label_pc_138f:                                ; preds = %dec_label_pc_1371, %dec_label_pc_1351
  %7 = call i32 @fclose(%_IO_FILE* nonnull %1), !insn.addr !58
  br label %dec_label_pc_139e, !insn.addr !58

dec_label_pc_139e:                                ; preds = %dec_label_pc_138f, %dec_label_pc_1303
  %8 = trunc i64 %arg1 to i32, !insn.addr !59
  %9 = call i32 @setuid(i32 %8), !insn.addr !60
  %10 = call i32 @getuid(), !insn.addr !61
  %11 = zext i32 %10 to i64, !insn.addr !62
  %12 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([42 x i8], [42 x i8]* @global_var_2068, i64 0, i64 0), i64 %11), !insn.addr !63
  %13 = call i64 @__readfsqword(i64 40), !insn.addr !64
  %14 = icmp eq i64 %0, %13, !insn.addr !64
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !65
  br i1 %14, label %dec_label_pc_13db, label %dec_label_pc_13d6, !insn.addr !65

dec_label_pc_13d6:                                ; preds = %dec_label_pc_139e
  call void @__stack_chk_fail(), !insn.addr !66
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !66
  br label %dec_label_pc_13db, !insn.addr !66

dec_label_pc_13db:                                ; preds = %dec_label_pc_13d6, %dec_label_pc_139e
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !67

; uselistorder directives
  uselistorder i32 ()* @getuid, { 1, 0, 2 }
  uselistorder i32 (i32)* @setuid, { 1, 0, 2 }
  uselistorder i32 (%_IO_FILE*)* @fclose, { 1, 0, 2 }
  uselistorder i32 (i8*, ...)* @printf, { 1, 3, 2, 0, 4 }
  uselistorder %_IO_FILE* (i8*, i8*)* @fopen, { 1, 0, 2 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_13dd:
  %storemerge.reg2mem = alloca i64, !insn.addr !68
  %0 = trunc i64 %argc to i32, !insn.addr !69
  %1 = icmp sgt i32 %0, 1, !insn.addr !70
  store i64 1, i64* %storemerge.reg2mem, !insn.addr !70
  br i1 %1, label %dec_label_pc_13fd, label %dec_label_pc_142c, !insn.addr !70

dec_label_pc_13fd:                                ; preds = %dec_label_pc_13dd
  %2 = ptrtoint i8** %argv to i64, !insn.addr !71
  %3 = add i64 %2, 8, !insn.addr !72
  %4 = inttoptr i64 %3 to i64*, !insn.addr !73
  %5 = load i64, i64* %4, align 8, !insn.addr !73
  %6 = inttoptr i64 %5 to i8*, !insn.addr !74
  %7 = call i32 @atoi(i8* %6), !insn.addr !74
  %8 = zext i32 %7 to i64, !insn.addr !75
  %9 = call i64 @function_bad(i64 %8), !insn.addr !76
  %10 = call i64 @function_good(i64 %8), !insn.addr !77
  store i64 0, i64* %storemerge.reg2mem, !insn.addr !78
  br label %dec_label_pc_142c, !insn.addr !78

dec_label_pc_142c:                                ; preds = %dec_label_pc_13dd, %dec_label_pc_13fd
  %storemerge.reload = load i64, i64* %storemerge.reg2mem
  ret i64 %storemerge.reload, !insn.addr !79

; uselistorder directives
  uselistorder i64* %storemerge.reg2mem, { 0, 2, 1 }
  uselistorder i64 0, { 0, 1, 9, 10, 11, 12, 13, 14, 2, 15, 16, 4, 5, 17, 18, 19, 20, 23, 6, 3, 24, 7, 8, 21, 22 }
  uselistorder label %dec_label_pc_142c, { 1, 0 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_1430:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !80

; uselistorder directives
  uselistorder i32 1, { 1, 6, 2, 7, 3, 8, 4, 0, 9, 5 }
}

declare i32 @fclose(%_IO_FILE*) local_unnamed_addr

declare void @__stack_chk_fail() local_unnamed_addr

declare i32 @getuid() local_unnamed_addr

declare i32 @printf(i8*, ...) local_unnamed_addr

declare i8* @fgets(i8*, i32, %_IO_FILE*) local_unnamed_addr

declare %_IO_FILE* @fopen(i8*, i8*) local_unnamed_addr

declare i32 @atoi(i8*) local_unnamed_addr

declare i32 @setuid(i32) local_unnamed_addr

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
!31 = !{i64 4664}
!32 = !{i64 4670}
!33 = !{i64 4693}
!34 = !{i64 4698}
!35 = !{i64 4703}
!36 = !{i64 4720}
!37 = !{i64 4745}
!38 = !{i64 4757}
!39 = !{i64 4765}
!40 = !{i64 4789}
!41 = !{i64 4794}
!42 = !{i64 4797}
!43 = !{i64 4824}
!44 = !{i64 4839}
!45 = !{i64 4849}
!46 = !{i64 4858}
!47 = !{i64 4860}
!48 = !{i64 4866}
!49 = !{i64 4867}
!50 = !{i64 4888}
!51 = !{i64 4923}
!52 = !{i64 4935}
!53 = !{i64 4943}
!54 = !{i64 4967}
!55 = !{i64 4972}
!56 = !{i64 4975}
!57 = !{i64 5002}
!58 = !{i64 5017}
!59 = !{i64 5022}
!60 = !{i64 5030}
!61 = !{i64 5035}
!62 = !{i64 5040}
!63 = !{i64 5057}
!64 = !{i64 5067}
!65 = !{i64 5076}
!66 = !{i64 5078}
!67 = !{i64 5084}
!68 = !{i64 5085}
!69 = !{i64 5097}
!70 = !{i64 5108}
!71 = !{i64 5117}
!72 = !{i64 5121}
!73 = !{i64 5125}
!74 = !{i64 5131}
!75 = !{i64 5142}
!76 = !{i64 5144}
!77 = !{i64 5154}
!78 = !{i64 5159}
!79 = !{i64 5165}
!80 = !{i64 5180}
