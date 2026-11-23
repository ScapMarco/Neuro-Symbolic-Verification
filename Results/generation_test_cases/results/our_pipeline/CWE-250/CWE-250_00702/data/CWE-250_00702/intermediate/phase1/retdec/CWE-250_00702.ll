source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

%_IO_FILE = type { i32 }

@global_var_4010 = global i64 0
@global_var_2004 = constant [14 x i8] c"setgid failed\00"
@global_var_2014 = constant [12 x i8] c"/etc/passwd\00"
@global_var_2020 = constant [26 x i8] c"Failed to drop privileges\00"
@global_var_203a = constant [15 x i8] c"/tmp/safe_file\00"
@0 = external global i32
@1 = internal constant [2 x i8] c"r\00"
@2 = constant i8* getelementptr inbounds ([2 x i8], [2 x i8]* @1, i64 0, i64 0)
@global_var_2012 = constant [2 x i8] c"r\00"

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

define i8* @function_10e0(i8* %s, i32 %n, %_IO_FILE* %stream) local_unnamed_addr {
dec_label_pc_10e0:
  %0 = call i8* @fgets(i8* %s, i32 %n, %_IO_FILE* %stream), !insn.addr !9
  ret i8* %0, !insn.addr !9
}

define i32 @function_10f0() local_unnamed_addr {
dec_label_pc_10f0:
  %0 = call i32 @getgid(), !insn.addr !10
  ret i32 %0, !insn.addr !10
}

define i32 @function_1100(i32 %gid) local_unnamed_addr {
dec_label_pc_1100:
  %0 = call i32 @setgid(i32 %gid), !insn.addr !11
  ret i32 %0, !insn.addr !11
}

define %_IO_FILE* @function_1110(i8* %filename, i8* %modes) local_unnamed_addr {
dec_label_pc_1110:
  %0 = call %_IO_FILE* @fopen(i8* %filename, i8* %modes), !insn.addr !12
  ret %_IO_FILE* %0, !insn.addr !12
}

define void @function_1120(i8* %s) local_unnamed_addr {
dec_label_pc_1120:
  call void @perror(i8* %s), !insn.addr !13
  ret void, !insn.addr !13
}

define i32 @function_1130(i8* %nptr) local_unnamed_addr {
dec_label_pc_1130:
  %0 = call i32 @atoi(i8* %nptr), !insn.addr !14
  ret i32 %0, !insn.addr !14
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_1140:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !15
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !15
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !15
  %3 = call i32 @__libc_start_main(i64 5021, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !15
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

define i64 @mock_setgid(i64 %arg1) local_unnamed_addr {
dec_label_pc_1229:
  %rax.0.reg2mem = alloca i64, !insn.addr !30
  %0 = trunc i64 %arg1 to i32, !insn.addr !31
  %1 = call i32 @setgid(i32 %0), !insn.addr !32
  %2 = icmp eq i32 %1, 0, !insn.addr !33
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !34
  br i1 %2, label %dec_label_pc_1255, label %dec_label_pc_1246, !insn.addr !34

dec_label_pc_1246:                                ; preds = %dec_label_pc_1229
  call void @perror(i8* getelementptr inbounds ([14 x i8], [14 x i8]* @global_var_2004, i64 0, i64 0)), !insn.addr !35
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !35
  br label %dec_label_pc_1255, !insn.addr !35

dec_label_pc_1255:                                ; preds = %dec_label_pc_1246, %dec_label_pc_1229
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !36
}

define i64 @function_bad(i64 %arg1) local_unnamed_addr {
dec_label_pc_1258:
  %rax.0.reg2mem = alloca i64, !insn.addr !37
  %stack_var_-120 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !38
  %1 = and i64 %arg1, 4294967295, !insn.addr !39
  %2 = call i64 @mock_setgid(i64 %1), !insn.addr !40
  %3 = call %_IO_FILE* @fopen(i8* getelementptr inbounds ([12 x i8], [12 x i8]* @global_var_2014, i64 0, i64 0), i8* getelementptr inbounds ([2 x i8], [2 x i8]* @global_var_2012, i64 0, i64 0)), !insn.addr !41
  %4 = icmp eq %_IO_FILE* %3, null, !insn.addr !42
  br i1 %4, label %dec_label_pc_12d4, label %dec_label_pc_12b3, !insn.addr !43

dec_label_pc_12b3:                                ; preds = %dec_label_pc_1258
  %5 = bitcast i64* %stack_var_-120 to i8*, !insn.addr !44
  %6 = call i8* @fgets(i8* nonnull %5, i32 100, %_IO_FILE* nonnull %3), !insn.addr !44
  %7 = call i32 @fclose(%_IO_FILE* nonnull %3), !insn.addr !45
  br label %dec_label_pc_12d4, !insn.addr !45

dec_label_pc_12d4:                                ; preds = %dec_label_pc_12b3, %dec_label_pc_1258
  %8 = call i64 @__readfsqword(i64 40), !insn.addr !46
  %9 = icmp eq i64 %0, %8, !insn.addr !46
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !47
  br i1 %9, label %dec_label_pc_12e9, label %dec_label_pc_12e4, !insn.addr !47

dec_label_pc_12e4:                                ; preds = %dec_label_pc_12d4
  call void @__stack_chk_fail(), !insn.addr !48
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !48
  br label %dec_label_pc_12e9, !insn.addr !48

dec_label_pc_12e9:                                ; preds = %dec_label_pc_12e4, %dec_label_pc_12d4
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !49

; uselistorder directives
  uselistorder %_IO_FILE* %3, { 1, 0, 2 }
}

define i64 @function_good(i64 %arg1) local_unnamed_addr {
dec_label_pc_12eb:
  %rax.0.reg2mem = alloca i64, !insn.addr !50
  %stack_var_-120 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !51
  %1 = and i64 %arg1, 4294967295, !insn.addr !52
  %2 = call i64 @mock_setgid(i64 %1), !insn.addr !53
  %3 = call i32 @getgid(), !insn.addr !54
  %4 = call i32 @setgid(i32 %3), !insn.addr !55
  %5 = icmp eq i32 %4, 0, !insn.addr !56
  br i1 %5, label %dec_label_pc_1341, label %dec_label_pc_1332, !insn.addr !57

dec_label_pc_1332:                                ; preds = %dec_label_pc_12eb
  call void @perror(i8* getelementptr inbounds ([26 x i8], [26 x i8]* @global_var_2020, i64 0, i64 0)), !insn.addr !58
  br label %dec_label_pc_1341, !insn.addr !58

dec_label_pc_1341:                                ; preds = %dec_label_pc_1332, %dec_label_pc_12eb
  %6 = call %_IO_FILE* @fopen(i8* getelementptr inbounds ([15 x i8], [15 x i8]* @global_var_203a, i64 0, i64 0), i8* getelementptr inbounds ([2 x i8], [2 x i8]* @global_var_2012, i64 0, i64 0)), !insn.addr !59
  %7 = icmp eq %_IO_FILE* %6, null, !insn.addr !60
  br i1 %7, label %dec_label_pc_1386, label %dec_label_pc_1365, !insn.addr !61

dec_label_pc_1365:                                ; preds = %dec_label_pc_1341
  %8 = bitcast i64* %stack_var_-120 to i8*, !insn.addr !62
  %9 = call i8* @fgets(i8* nonnull %8, i32 100, %_IO_FILE* nonnull %6), !insn.addr !62
  %10 = call i32 @fclose(%_IO_FILE* nonnull %6), !insn.addr !63
  br label %dec_label_pc_1386, !insn.addr !63

dec_label_pc_1386:                                ; preds = %dec_label_pc_1365, %dec_label_pc_1341
  %11 = call i64 @__readfsqword(i64 40), !insn.addr !64
  %12 = icmp eq i64 %0, %11, !insn.addr !64
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !65
  br i1 %12, label %dec_label_pc_139b, label %dec_label_pc_1396, !insn.addr !65

dec_label_pc_1396:                                ; preds = %dec_label_pc_1386
  call void @__stack_chk_fail(), !insn.addr !66
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !66
  br label %dec_label_pc_139b, !insn.addr !66

dec_label_pc_139b:                                ; preds = %dec_label_pc_1396, %dec_label_pc_1386
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !67

; uselistorder directives
  uselistorder %_IO_FILE* %6, { 1, 0, 2 }
  uselistorder i32 (%_IO_FILE*)* @fclose, { 1, 0, 2 }
  uselistorder void (i8*)* @perror, { 1, 0, 2 }
  uselistorder i32 (i32)* @setgid, { 1, 0, 2 }
  uselistorder i64 (i64)* @mock_setgid, { 1, 0 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_139d:
  %storemerge.reg2mem = alloca i64, !insn.addr !68
  %0 = trunc i64 %argc to i32, !insn.addr !69
  %1 = icmp sgt i32 %0, 1, !insn.addr !70
  store i64 1, i64* %storemerge.reg2mem, !insn.addr !70
  br i1 %1, label %dec_label_pc_13bd, label %dec_label_pc_13ec, !insn.addr !70

dec_label_pc_13bd:                                ; preds = %dec_label_pc_139d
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
  br label %dec_label_pc_13ec, !insn.addr !78

dec_label_pc_13ec:                                ; preds = %dec_label_pc_139d, %dec_label_pc_13bd
  %storemerge.reload = load i64, i64* %storemerge.reg2mem
  ret i64 %storemerge.reload, !insn.addr !79

; uselistorder directives
  uselistorder i64* %storemerge.reg2mem, { 0, 2, 1 }
  uselistorder i64 0, { 0, 1, 10, 11, 12, 13, 2, 5, 6, 14, 15, 16, 17, 3, 19, 7, 4, 20, 8, 9, 18 }
  uselistorder label %dec_label_pc_13ec, { 1, 0 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_13f0:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !80

; uselistorder directives
  uselistorder i32 1, { 1, 7, 2, 8, 3, 9, 4, 5, 0, 10, 6 }
}

declare i32 @fclose(%_IO_FILE*) local_unnamed_addr

declare void @__stack_chk_fail() local_unnamed_addr

declare i8* @fgets(i8*, i32, %_IO_FILE*) local_unnamed_addr

declare i32 @getgid() local_unnamed_addr

declare i32 @setgid(i32) local_unnamed_addr

declare %_IO_FILE* @fopen(i8*, i8*) local_unnamed_addr

declare void @perror(i8*) local_unnamed_addr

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
!32 = !{i64 4669}
!33 = !{i64 4674}
!34 = !{i64 4676}
!35 = !{i64 4688}
!36 = !{i64 4695}
!37 = !{i64 4696}
!38 = !{i64 4717}
!39 = !{i64 4744}
!40 = !{i64 4746}
!41 = !{i64 4771}
!42 = !{i64 4780}
!43 = !{i64 4785}
!44 = !{i64 4803}
!45 = !{i64 4815}
!46 = !{i64 4825}
!47 = !{i64 4834}
!48 = !{i64 4836}
!49 = !{i64 4842}
!50 = !{i64 4843}
!51 = !{i64 4864}
!52 = !{i64 4891}
!53 = !{i64 4893}
!54 = !{i64 4898}
!55 = !{i64 4905}
!56 = !{i64 4910}
!57 = !{i64 4912}
!58 = !{i64 4924}
!59 = !{i64 4949}
!60 = !{i64 4958}
!61 = !{i64 4963}
!62 = !{i64 4981}
!63 = !{i64 4993}
!64 = !{i64 5003}
!65 = !{i64 5012}
!66 = !{i64 5014}
!67 = !{i64 5020}
!68 = !{i64 5021}
!69 = !{i64 5033}
!70 = !{i64 5044}
!71 = !{i64 5053}
!72 = !{i64 5057}
!73 = !{i64 5061}
!74 = !{i64 5067}
!75 = !{i64 5078}
!76 = !{i64 5080}
!77 = !{i64 5090}
!78 = !{i64 5095}
!79 = !{i64 5101}
!80 = !{i64 5116}
