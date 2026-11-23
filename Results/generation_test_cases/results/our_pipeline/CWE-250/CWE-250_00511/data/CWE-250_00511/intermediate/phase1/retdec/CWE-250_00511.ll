source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

%_IO_FILE = type { i32 }

@global_var_200a = constant [20 x i8] c"Changed root to %s\0A\00"
@global_var_2020 = constant [43 x i8] c"Changed root to %s and dropped privileges\0A\00"
@global_var_204b = constant [18 x i8] c"Usage: %s <path>\0A\00"
@0 = external global i32
@global_var_4028 = local_unnamed_addr global i8 0
@1 = internal constant [2 x i8] c"/\00"
@2 = constant i8* getelementptr inbounds ([2 x i8], [2 x i8]* @1, i64 0, i64 0)
@global_var_4020 = local_unnamed_addr global %_IO_FILE* null
@global_var_2008 = constant [2 x i8] c"/\00"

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

define void @function_10d0(i64* %d) local_unnamed_addr {
dec_label_pc_10d0:
  call void @__cxa_finalize(i64* %d), !insn.addr !6
  ret void, !insn.addr !6
}

define i32 @function_10e0(i8* %path) local_unnamed_addr {
dec_label_pc_10e0:
  %0 = call i32 @chroot(i8* %path), !insn.addr !7
  ret i32 %0, !insn.addr !7
}

define i32 @function_10f0(i8* %path) local_unnamed_addr {
dec_label_pc_10f0:
  %0 = call i32 @chdir(i8* %path), !insn.addr !8
  ret i32 %0, !insn.addr !8
}

define i32 @function_1100() local_unnamed_addr {
dec_label_pc_1100:
  %0 = call i32 @getuid(), !insn.addr !9
  ret i32 %0, !insn.addr !9
}

define i32 @function_1110(i8* %format, ...) local_unnamed_addr {
dec_label_pc_1110:
  %0 = call i32 (i8*, ...) @printf(i8* %format), !insn.addr !10
  ret i32 %0, !insn.addr !10
}

define i32 @function_1120() local_unnamed_addr {
dec_label_pc_1120:
  %0 = call i32 @geteuid(), !insn.addr !11
  ret i32 %0, !insn.addr !11
}

define i32 @function_1130(%_IO_FILE* %stream, i8* %format, ...) local_unnamed_addr {
dec_label_pc_1130:
  %0 = call i32 (%_IO_FILE*, i8*, ...) @fprintf(%_IO_FILE* %stream, i8* %format), !insn.addr !12
  ret i32 %0, !insn.addr !12
}

define i32 @function_1140() local_unnamed_addr {
dec_label_pc_1140:
  %0 = call i32 @getgid(), !insn.addr !13
  ret i32 %0, !insn.addr !13
}

define i32 @function_1150(i32 %gid) local_unnamed_addr {
dec_label_pc_1150:
  %0 = call i32 @setgid(i32 %gid), !insn.addr !14
  ret i32 %0, !insn.addr !14
}

define void @function_1160(i32 %status) local_unnamed_addr {
dec_label_pc_1160:
  call void @exit(i32 %status), !insn.addr !15
  ret void, !insn.addr !15
}

define i32 @function_1170(i32 %uid) local_unnamed_addr {
dec_label_pc_1170:
  %0 = call i32 @setuid(i32 %uid), !insn.addr !16
  ret i32 %0, !insn.addr !16
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_1180:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !17
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !17
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !17
  %3 = call i32 @__libc_start_main(i64 4901, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !17
  %4 = call i64 @__asm_hlt(), !insn.addr !18
  unreachable, !insn.addr !18
}

define i64 @deregister_tm_clones() local_unnamed_addr {
dec_label_pc_11b0:
  ret i64 16400, !insn.addr !19
}

define i64 @register_tm_clones() local_unnamed_addr {
dec_label_pc_11e0:
  ret i64 0, !insn.addr !20
}

define i64 @__do_global_dtors_aux() local_unnamed_addr {
dec_label_pc_1220:
  %0 = alloca i64
  %1 = load i64, i64* %0
  %2 = load i8, i8* @global_var_4028, align 1, !insn.addr !21
  %3 = icmp eq i8 %2, 0, !insn.addr !21
  %4 = icmp eq i1 %3, false, !insn.addr !22
  br i1 %4, label %dec_label_pc_1258, label %dec_label_pc_122d, !insn.addr !22

dec_label_pc_122d:                                ; preds = %dec_label_pc_1220
  %5 = load i64, i64* inttoptr (i64 16376 to i64*), align 8, !insn.addr !23
  %6 = icmp eq i64 %5, 0, !insn.addr !23
  br i1 %6, label %dec_label_pc_1247, label %dec_label_pc_123b, !insn.addr !24

dec_label_pc_123b:                                ; preds = %dec_label_pc_122d
  %7 = load i64, i64* inttoptr (i64 16392 to i64*), align 8, !insn.addr !25
  %8 = inttoptr i64 %7 to i64*, !insn.addr !26
  call void @__cxa_finalize(i64* %8), !insn.addr !26
  br label %dec_label_pc_1247, !insn.addr !26

dec_label_pc_1247:                                ; preds = %dec_label_pc_123b, %dec_label_pc_122d
  %9 = call i64 @deregister_tm_clones(), !insn.addr !27
  store i8 1, i8* @global_var_4028, align 1, !insn.addr !28
  ret i64 %9, !insn.addr !29

dec_label_pc_1258:                                ; preds = %dec_label_pc_1220
  ret i64 %1, !insn.addr !30

; uselistorder directives
  uselistorder i8 0, { 1, 0 }
  uselistorder i8* @global_var_4028, { 1, 0 }
}

define i64 @frame_dummy() local_unnamed_addr {
dec_label_pc_1260:
  %0 = call i64 @register_tm_clones(), !insn.addr !31
  ret i64 %0, !insn.addr !31
}

define i64 @function_bad(i64 %arg1) local_unnamed_addr {
dec_label_pc_1269:
  %rax.0.in.reg2mem = alloca i32, !insn.addr !32
  %0 = call i32 @geteuid(), !insn.addr !33
  %1 = icmp eq i32 %0, 0, !insn.addr !34
  %2 = icmp eq i1 %1, false, !insn.addr !35
  store i32 %0, i32* %rax.0.in.reg2mem, !insn.addr !35
  br i1 %2, label %dec_label_pc_12b8, label %dec_label_pc_1282, !insn.addr !35

dec_label_pc_1282:                                ; preds = %dec_label_pc_1269
  %3 = inttoptr i64 %arg1 to i8*, !insn.addr !36
  %4 = call i32 @chroot(i8* %3), !insn.addr !36
  %5 = call i32 @chdir(i8* getelementptr inbounds ([2 x i8], [2 x i8]* @global_var_2008, i64 0, i64 0)), !insn.addr !37
  %6 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([20 x i8], [20 x i8]* @global_var_200a, i64 0, i64 0), i8* %3), !insn.addr !38
  store i32 %6, i32* %rax.0.in.reg2mem, !insn.addr !38
  br label %dec_label_pc_12b8, !insn.addr !38

dec_label_pc_12b8:                                ; preds = %dec_label_pc_1282, %dec_label_pc_1269
  %rax.0.in.reload = load i32, i32* %rax.0.in.reg2mem
  %rax.0 = sext i32 %rax.0.in.reload to i64
  ret i64 %rax.0, !insn.addr !39
}

define i64 @function_good(i64 %arg1) local_unnamed_addr {
dec_label_pc_12bb:
  %rax.0.in.reg2mem = alloca i32, !insn.addr !40
  %0 = call i32 @geteuid(), !insn.addr !41
  %1 = icmp eq i32 %0, 0, !insn.addr !42
  %2 = icmp eq i1 %1, false, !insn.addr !43
  store i32 %0, i32* %rax.0.in.reg2mem, !insn.addr !43
  br i1 %2, label %dec_label_pc_1322, label %dec_label_pc_12d4, !insn.addr !43

dec_label_pc_12d4:                                ; preds = %dec_label_pc_12bb
  %3 = inttoptr i64 %arg1 to i8*, !insn.addr !44
  %4 = call i32 @chroot(i8* %3), !insn.addr !44
  %5 = call i32 @chdir(i8* getelementptr inbounds ([2 x i8], [2 x i8]* @global_var_2008, i64 0, i64 0)), !insn.addr !45
  %6 = call i32 @getuid(), !insn.addr !46
  %7 = call i32 @setuid(i32 %6), !insn.addr !47
  %8 = call i32 @getgid(), !insn.addr !48
  %9 = call i32 @setgid(i32 %8), !insn.addr !49
  %10 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([43 x i8], [43 x i8]* @global_var_2020, i64 0, i64 0), i8* %3), !insn.addr !50
  store i32 %10, i32* %rax.0.in.reg2mem, !insn.addr !50
  br label %dec_label_pc_1322, !insn.addr !50

dec_label_pc_1322:                                ; preds = %dec_label_pc_12d4, %dec_label_pc_12bb
  %rax.0.in.reload = load i32, i32* %rax.0.in.reg2mem
  %rax.0 = sext i32 %rax.0.in.reload to i64
  ret i64 %rax.0, !insn.addr !51

; uselistorder directives
  uselistorder i32 (i8*)* @chdir, { 1, 0, 2 }
  uselistorder i32 ()* @geteuid, { 1, 0, 2 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_1325:
  %0 = trunc i64 %argc to i32, !insn.addr !52
  %1 = icmp sgt i32 %0, 1, !insn.addr !53
  br i1 %1, label %dec_label_pc_136d, label %dec_label_pc_133e, !insn.addr !53

dec_label_pc_133e:                                ; preds = %dec_label_pc_1325
  %2 = load %_IO_FILE*, %_IO_FILE** @global_var_4020, align 8, !insn.addr !54
  %3 = call i32 (%_IO_FILE*, i8*, ...) @fprintf(%_IO_FILE* %2, i8* getelementptr inbounds ([18 x i8], [18 x i8]* @global_var_204b, i64 0, i64 0), i8** %argv), !insn.addr !55
  call void @exit(i32 1), !insn.addr !56
  unreachable, !insn.addr !56

dec_label_pc_136d:                                ; preds = %dec_label_pc_1325
  %4 = ptrtoint i8** %argv to i64
  %5 = add i64 %4, 8, !insn.addr !57
  %6 = inttoptr i64 %5 to i64*, !insn.addr !58
  %7 = load i64, i64* %6, align 8, !insn.addr !58
  %8 = call i64 @function_bad(i64 %7), !insn.addr !59
  %9 = load i64, i64* %6, align 8, !insn.addr !60
  %10 = call i64 @function_good(i64 %9), !insn.addr !61
  ret i64 0, !insn.addr !62

; uselistorder directives
  uselistorder i64 0, { 1, 7, 8, 9, 10, 11, 12, 2, 3, 13, 4, 0, 14, 5, 6 }
  uselistorder i8** %argv, { 1, 0 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_139c:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !63

; uselistorder directives
  uselistorder i32 1, { 1, 5, 6, 2, 3, 0, 7, 4 }
}

declare i32 @chroot(i8*) local_unnamed_addr

declare i32 @chdir(i8*) local_unnamed_addr

declare i32 @getuid() local_unnamed_addr

declare i32 @printf(i8*, ...) local_unnamed_addr

declare i32 @geteuid() local_unnamed_addr

declare i32 @fprintf(%_IO_FILE*, i8*, ...) local_unnamed_addr

declare i32 @getgid() local_unnamed_addr

declare i32 @setgid(i32) local_unnamed_addr

declare void @exit(i32) local_unnamed_addr

declare i32 @setuid(i32) local_unnamed_addr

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
!6 = !{i64 4308}
!7 = !{i64 4324}
!8 = !{i64 4340}
!9 = !{i64 4356}
!10 = !{i64 4372}
!11 = !{i64 4388}
!12 = !{i64 4404}
!13 = !{i64 4420}
!14 = !{i64 4436}
!15 = !{i64 4452}
!16 = !{i64 4468}
!17 = !{i64 4511}
!18 = !{i64 4517}
!19 = !{i64 4568}
!20 = !{i64 4632}
!21 = !{i64 4644}
!22 = !{i64 4651}
!23 = !{i64 4654}
!24 = !{i64 4665}
!25 = !{i64 4667}
!26 = !{i64 4674}
!27 = !{i64 4679}
!28 = !{i64 4684}
!29 = !{i64 4692}
!30 = !{i64 4696}
!31 = !{i64 4708}
!32 = !{i64 4713}
!33 = !{i64 4729}
!34 = !{i64 4734}
!35 = !{i64 4736}
!36 = !{i64 4745}
!37 = !{i64 4760}
!38 = !{i64 4787}
!39 = !{i64 4794}
!40 = !{i64 4795}
!41 = !{i64 4811}
!42 = !{i64 4816}
!43 = !{i64 4818}
!44 = !{i64 4827}
!45 = !{i64 4842}
!46 = !{i64 4847}
!47 = !{i64 4854}
!48 = !{i64 4859}
!49 = !{i64 4866}
!50 = !{i64 4893}
!51 = !{i64 4900}
!52 = !{i64 4913}
!53 = !{i64 4924}
!54 = !{i64 4933}
!55 = !{i64 4958}
!56 = !{i64 4968}
!57 = !{i64 4977}
!58 = !{i64 4981}
!59 = !{i64 4987}
!60 = !{i64 5000}
!61 = !{i64 5006}
!62 = !{i64 5017}
!63 = !{i64 5032}
