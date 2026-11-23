source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

%_IO_FILE = type { i32 }

@global_var_2008 = constant [32 x i8] c"Privilege escalated to gid: %d\0A\00"
@global_var_2028 = constant [21 x i8] c"test_data_for_gid_%d\00"
@global_var_203d = constant [20 x i8] c"Buffer content: %s\0A\00"
@global_var_2058 = constant [34 x i8] c"Privilege dropped to regular user\00"
@global_var_207a = constant [23 x i8] c"Usage: %s <gid_value>\0A\00"
@0 = external global i32
@global_var_4028 = local_unnamed_addr global i8 0
@global_var_400 = global i32 0
@global_var_3e8 = global i32 0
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

define i32 @function_10e0(i8* %format, ...) local_unnamed_addr {
dec_label_pc_10e0:
  %0 = call i32 (i8*, ...) @printf(i8* %format), !insn.addr !9
  ret i32 %0, !insn.addr !9
}

define i32 @function_10f0(%_IO_FILE* %stream, i8* %format, ...) local_unnamed_addr {
dec_label_pc_10f0:
  %0 = call i32 (%_IO_FILE*, i8*, ...) @fprintf(%_IO_FILE* %stream, i8* %format), !insn.addr !10
  ret i32 %0, !insn.addr !10
}

define i64* @function_1100(i32 %size) local_unnamed_addr {
dec_label_pc_1100:
  %0 = call i64* @malloc(i32 %size), !insn.addr !11
  ret i64* %0, !insn.addr !11
}

define i32 @function_1110(i32 %gid) local_unnamed_addr {
dec_label_pc_1110:
  %0 = call i32 @setgid(i32 %gid), !insn.addr !12
  ret i32 %0, !insn.addr !12
}

define i32 @function_1120(i8* %nptr) local_unnamed_addr {
dec_label_pc_1120:
  %0 = call i32 @atoi(i8* %nptr), !insn.addr !13
  ret i32 %0, !insn.addr !13
}

define i32 @function_1130(i8* %s, i8* %format, ...) local_unnamed_addr {
dec_label_pc_1130:
  %0 = call i32 (i8*, i8*, ...) @sprintf(i8* %s, i8* %format), !insn.addr !14
  ret i32 %0, !insn.addr !14
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_1140:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !15
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !15
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !15
  %3 = call i32 @__libc_start_main(i64 4960, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !15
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
  %0 = trunc i64 %arg1 to i32, !insn.addr !31
  %1 = call i32 @setgid(i32 %0), !insn.addr !32
  %2 = and i64 %arg1, 4294967295, !insn.addr !33
  %3 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([32 x i8], [32 x i8]* @global_var_2008, i64 0, i64 0), i64 %2), !insn.addr !34
  %4 = call i64* @malloc(i32 ptrtoint (i32* @global_var_400 to i32)), !insn.addr !35
  %5 = ptrtoint i64* %4 to i64, !insn.addr !35
  %6 = icmp eq i64* %4, null, !insn.addr !36
  store i64 %5, i64* %rax.0.reg2mem, !insn.addr !37
  br i1 %6, label %dec_label_pc_12b5, label %dec_label_pc_1270, !insn.addr !37

dec_label_pc_1270:                                ; preds = %dec_label_pc_1229
  %7 = bitcast i64* %4 to i8*
  %8 = call i32 (i8*, i8*, ...) @sprintf(i8* %7, i8* getelementptr inbounds ([21 x i8], [21 x i8]* @global_var_2028, i64 0, i64 0), i64 %2), !insn.addr !38
  %9 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([20 x i8], [20 x i8]* @global_var_203d, i64 0, i64 0), i64* nonnull %4), !insn.addr !39
  call void @free(i64* nonnull %4), !insn.addr !40
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !40
  br label %dec_label_pc_12b5, !insn.addr !40

dec_label_pc_12b5:                                ; preds = %dec_label_pc_1270, %dec_label_pc_1229
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !41

; uselistorder directives
  uselistorder i64* %4, { 1, 0, 3, 2, 4 }
}

define i64 @function_good(i64 %arg1) local_unnamed_addr {
dec_label_pc_12b8:
  %0 = trunc i64 %arg1 to i32, !insn.addr !42
  %1 = call i32 @setgid(i32 %0), !insn.addr !43
  %2 = and i64 %arg1, 4294967295, !insn.addr !44
  %3 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([32 x i8], [32 x i8]* @global_var_2008, i64 0, i64 0), i64 %2), !insn.addr !45
  %4 = call i64* @malloc(i32 ptrtoint (i32* @global_var_400 to i32)), !insn.addr !46
  %5 = icmp eq i64* %4, null, !insn.addr !47
  br i1 %5, label %dec_label_pc_1344, label %dec_label_pc_12ff, !insn.addr !48

dec_label_pc_12ff:                                ; preds = %dec_label_pc_12b8
  %6 = bitcast i64* %4 to i8*
  %7 = call i32 (i8*, i8*, ...) @sprintf(i8* %6, i8* getelementptr inbounds ([21 x i8], [21 x i8]* @global_var_2028, i64 0, i64 0), i64 %2), !insn.addr !49
  %8 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([20 x i8], [20 x i8]* @global_var_203d, i64 0, i64 0), i64* nonnull %4), !insn.addr !50
  call void @free(i64* nonnull %4), !insn.addr !51
  br label %dec_label_pc_1344, !insn.addr !51

dec_label_pc_1344:                                ; preds = %dec_label_pc_12ff, %dec_label_pc_12b8
  %9 = call i32 @setgid(i32 ptrtoint (i32* @global_var_3e8 to i32)), !insn.addr !52
  %10 = call i32 @puts(i8* getelementptr inbounds ([34 x i8], [34 x i8]* @global_var_2058, i64 0, i64 0)), !insn.addr !53
  %11 = sext i32 %10 to i64, !insn.addr !53
  ret i64 %11, !insn.addr !54

; uselistorder directives
  uselistorder i64* %4, { 1, 0, 3, 2 }
  uselistorder void (i64*)* @free, { 1, 0, 2 }
  uselistorder i64* (i32)* @malloc, { 1, 0, 2 }
  uselistorder i32 (i8*, ...)* @printf, { 1, 3, 2, 0, 4 }
  uselistorder i32 (i32)* @setgid, { 2, 1, 0, 3 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_1360:
  %storemerge.reg2mem = alloca i64, !insn.addr !55
  %0 = trunc i64 %argc to i32, !insn.addr !56
  %1 = icmp sgt i32 %0, 1, !insn.addr !57
  br i1 %1, label %dec_label_pc_13a5, label %dec_label_pc_1379, !insn.addr !57

dec_label_pc_1379:                                ; preds = %dec_label_pc_1360
  %2 = load %_IO_FILE*, %_IO_FILE** @global_var_4020, align 8, !insn.addr !58
  %3 = call i32 (%_IO_FILE*, i8*, ...) @fprintf(%_IO_FILE* %2, i8* getelementptr inbounds ([23 x i8], [23 x i8]* @global_var_207a, i64 0, i64 0), i8** %argv), !insn.addr !59
  store i64 1, i64* %storemerge.reg2mem, !insn.addr !60
  br label %dec_label_pc_13d4, !insn.addr !60

dec_label_pc_13a5:                                ; preds = %dec_label_pc_1360
  %4 = ptrtoint i8** %argv to i64
  %5 = add i64 %4, 8, !insn.addr !61
  %6 = inttoptr i64 %5 to i64*, !insn.addr !62
  %7 = load i64, i64* %6, align 8, !insn.addr !62
  %8 = inttoptr i64 %7 to i8*, !insn.addr !63
  %9 = call i32 @atoi(i8* %8), !insn.addr !63
  %10 = zext i32 %9 to i64, !insn.addr !64
  %11 = call i64 @function_bad(i64 %10), !insn.addr !65
  %12 = call i64 @function_good(i64 %10), !insn.addr !66
  store i64 0, i64* %storemerge.reg2mem, !insn.addr !67
  br label %dec_label_pc_13d4, !insn.addr !67

dec_label_pc_13d4:                                ; preds = %dec_label_pc_13a5, %dec_label_pc_1379
  %storemerge.reload = load i64, i64* %storemerge.reg2mem
  ret i64 %storemerge.reload, !insn.addr !68

; uselistorder directives
  uselistorder i64* %storemerge.reg2mem, { 0, 2, 1 }
  uselistorder i64 0, { 0, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 2, 1, 14 }
  uselistorder i8** %argv, { 1, 0 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_13d8:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !69

; uselistorder directives
  uselistorder i32 1, { 1, 5, 2, 3, 0, 6, 4 }
}

declare void @free(i64*) local_unnamed_addr

declare i32 @puts(i8*) local_unnamed_addr

declare i32 @printf(i8*, ...) local_unnamed_addr

declare i32 @fprintf(%_IO_FILE*, i8*, ...) local_unnamed_addr

declare i64* @malloc(i32) local_unnamed_addr

declare i32 @setgid(i32) local_unnamed_addr

declare i32 @atoi(i8*) local_unnamed_addr

declare i32 @sprintf(i8*, i8*, ...) local_unnamed_addr

declare i32 @__libc_start_main(i64, i32, i8**, void ()*, void ()*, void ()*) local_unnamed_addr

declare void @__gmon_start__() local_unnamed_addr

declare void @__cxa_finalize(i64*) local_unnamed_addr

declare i64 @__asm_hlt() local_unnamed_addr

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
!33 = !{i64 4677}
!34 = !{i64 4694}
!35 = !{i64 4704}
!36 = !{i64 4713}
!37 = !{i64 4718}
!38 = !{i64 4745}
!39 = !{i64 4772}
!40 = !{i64 4784}
!41 = !{i64 4791}
!42 = !{i64 4804}
!43 = !{i64 4812}
!44 = !{i64 4820}
!45 = !{i64 4837}
!46 = !{i64 4847}
!47 = !{i64 4856}
!48 = !{i64 4861}
!49 = !{i64 4888}
!50 = !{i64 4915}
!51 = !{i64 4927}
!52 = !{i64 4937}
!53 = !{i64 4952}
!54 = !{i64 4959}
!55 = !{i64 4960}
!56 = !{i64 4972}
!57 = !{i64 4983}
!58 = !{i64 4992}
!59 = !{i64 5017}
!60 = !{i64 5027}
!61 = !{i64 5033}
!62 = !{i64 5037}
!63 = !{i64 5043}
!64 = !{i64 5054}
!65 = !{i64 5056}
!66 = !{i64 5066}
!67 = !{i64 5071}
!68 = !{i64 5077}
!69 = !{i64 5092}
