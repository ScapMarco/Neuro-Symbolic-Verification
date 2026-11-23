source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

%_IO_FILE = type { i32 }

@global_var_2008 = constant [20 x i8] c"Changed root to %s\0A\00"
@global_var_2020 = constant [43 x i8] c"Changed root to %s and dropped privileges\0A\00"
@global_var_204b = constant [18 x i8] c"Usage: %s <path>\0A\00"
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

define void @function_10c0(i64* %d) local_unnamed_addr {
dec_label_pc_10c0:
  call void @__cxa_finalize(i64* %d), !insn.addr !6
  ret void, !insn.addr !6
}

define i32 @function_10d0(i8* %path) local_unnamed_addr {
dec_label_pc_10d0:
  %0 = call i32 @chroot(i8* %path), !insn.addr !7
  ret i32 %0, !insn.addr !7
}

define i32 @function_10e0() local_unnamed_addr {
dec_label_pc_10e0:
  %0 = call i32 @getuid(), !insn.addr !8
  ret i32 %0, !insn.addr !8
}

define i32 @function_10f0(i8* %format, ...) local_unnamed_addr {
dec_label_pc_10f0:
  %0 = call i32 (i8*, ...) @printf(i8* %format), !insn.addr !9
  ret i32 %0, !insn.addr !9
}

define i32 @function_1100() local_unnamed_addr {
dec_label_pc_1100:
  %0 = call i32 @geteuid(), !insn.addr !10
  ret i32 %0, !insn.addr !10
}

define i32 @function_1110(%_IO_FILE* %stream, i8* %format, ...) local_unnamed_addr {
dec_label_pc_1110:
  %0 = call i32 (%_IO_FILE*, i8*, ...) @fprintf(%_IO_FILE* %stream, i8* %format), !insn.addr !11
  ret i32 %0, !insn.addr !11
}

define i32 @function_1120() local_unnamed_addr {
dec_label_pc_1120:
  %0 = call i32 @getgid(), !insn.addr !12
  ret i32 %0, !insn.addr !12
}

define i32 @function_1130(i32 %gid) local_unnamed_addr {
dec_label_pc_1130:
  %0 = call i32 @setgid(i32 %gid), !insn.addr !13
  ret i32 %0, !insn.addr !13
}

define void @function_1140(i32 %status) local_unnamed_addr {
dec_label_pc_1140:
  call void @exit(i32 %status), !insn.addr !14
  ret void, !insn.addr !14
}

define i32 @function_1150(i32 %uid) local_unnamed_addr {
dec_label_pc_1150:
  %0 = call i32 @setuid(i32 %uid), !insn.addr !15
  ret i32 %0, !insn.addr !15
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_1160:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !16
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !16
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !16
  %3 = call i32 @__libc_start_main(i64 4839, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !16
  %4 = call i64 @__asm_hlt(), !insn.addr !17
  unreachable, !insn.addr !17
}

define i64 @deregister_tm_clones() local_unnamed_addr {
dec_label_pc_1190:
  ret i64 16400, !insn.addr !18
}

define i64 @register_tm_clones() local_unnamed_addr {
dec_label_pc_11c0:
  ret i64 0, !insn.addr !19
}

define i64 @__do_global_dtors_aux() local_unnamed_addr {
dec_label_pc_1200:
  %0 = alloca i64
  %1 = load i64, i64* %0
  %2 = load i8, i8* @global_var_4028, align 1, !insn.addr !20
  %3 = icmp eq i8 %2, 0, !insn.addr !20
  %4 = icmp eq i1 %3, false, !insn.addr !21
  br i1 %4, label %dec_label_pc_1238, label %dec_label_pc_120d, !insn.addr !21

dec_label_pc_120d:                                ; preds = %dec_label_pc_1200
  %5 = load i64, i64* inttoptr (i64 16376 to i64*), align 8, !insn.addr !22
  %6 = icmp eq i64 %5, 0, !insn.addr !22
  br i1 %6, label %dec_label_pc_1227, label %dec_label_pc_121b, !insn.addr !23

dec_label_pc_121b:                                ; preds = %dec_label_pc_120d
  %7 = load i64, i64* inttoptr (i64 16392 to i64*), align 8, !insn.addr !24
  %8 = inttoptr i64 %7 to i64*, !insn.addr !25
  call void @__cxa_finalize(i64* %8), !insn.addr !25
  br label %dec_label_pc_1227, !insn.addr !25

dec_label_pc_1227:                                ; preds = %dec_label_pc_121b, %dec_label_pc_120d
  %9 = call i64 @deregister_tm_clones(), !insn.addr !26
  store i8 1, i8* @global_var_4028, align 1, !insn.addr !27
  ret i64 %9, !insn.addr !28

dec_label_pc_1238:                                ; preds = %dec_label_pc_1200
  ret i64 %1, !insn.addr !29

; uselistorder directives
  uselistorder i8 0, { 1, 0 }
  uselistorder i8* @global_var_4028, { 1, 0 }
}

define i64 @frame_dummy() local_unnamed_addr {
dec_label_pc_1240:
  %0 = call i64 @register_tm_clones(), !insn.addr !30
  ret i64 %0, !insn.addr !30
}

define i64 @function_bad(i64 %arg1) local_unnamed_addr {
dec_label_pc_1249:
  %rax.0.in.reg2mem = alloca i32, !insn.addr !31
  %0 = call i32 @geteuid(), !insn.addr !32
  %1 = icmp eq i32 %0, 0, !insn.addr !33
  %2 = icmp eq i1 %1, false, !insn.addr !34
  store i32 %0, i32* %rax.0.in.reg2mem, !insn.addr !34
  br i1 %2, label %dec_label_pc_1289, label %dec_label_pc_1262, !insn.addr !34

dec_label_pc_1262:                                ; preds = %dec_label_pc_1249
  %3 = inttoptr i64 %arg1 to i8*, !insn.addr !35
  %4 = call i32 @chroot(i8* %3), !insn.addr !35
  %5 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([20 x i8], [20 x i8]* @global_var_2008, i64 0, i64 0), i8* %3), !insn.addr !36
  store i32 %5, i32* %rax.0.in.reg2mem, !insn.addr !36
  br label %dec_label_pc_1289, !insn.addr !36

dec_label_pc_1289:                                ; preds = %dec_label_pc_1262, %dec_label_pc_1249
  %rax.0.in.reload = load i32, i32* %rax.0.in.reg2mem
  %rax.0 = sext i32 %rax.0.in.reload to i64
  ret i64 %rax.0, !insn.addr !37
}

define i64 @function_good(i64 %arg1) local_unnamed_addr {
dec_label_pc_128c:
  %rax.0.in.reg2mem = alloca i32, !insn.addr !38
  %0 = call i32 @geteuid(), !insn.addr !39
  %1 = icmp eq i32 %0, 0, !insn.addr !40
  %2 = icmp eq i1 %1, false, !insn.addr !41
  store i32 %0, i32* %rax.0.in.reg2mem, !insn.addr !41
  br i1 %2, label %dec_label_pc_12e4, label %dec_label_pc_12a5, !insn.addr !41

dec_label_pc_12a5:                                ; preds = %dec_label_pc_128c
  %3 = inttoptr i64 %arg1 to i8*, !insn.addr !42
  %4 = call i32 @chroot(i8* %3), !insn.addr !42
  %5 = call i32 @getuid(), !insn.addr !43
  %6 = call i32 @setuid(i32 %5), !insn.addr !44
  %7 = call i32 @getgid(), !insn.addr !45
  %8 = call i32 @setgid(i32 %7), !insn.addr !46
  %9 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([43 x i8], [43 x i8]* @global_var_2020, i64 0, i64 0), i8* %3), !insn.addr !47
  store i32 %9, i32* %rax.0.in.reg2mem, !insn.addr !47
  br label %dec_label_pc_12e4, !insn.addr !47

dec_label_pc_12e4:                                ; preds = %dec_label_pc_12a5, %dec_label_pc_128c
  %rax.0.in.reload = load i32, i32* %rax.0.in.reg2mem
  %rax.0 = sext i32 %rax.0.in.reload to i64
  ret i64 %rax.0, !insn.addr !48

; uselistorder directives
  uselistorder i32 (i8*, ...)* @printf, { 1, 0, 2 }
  uselistorder i32 ()* @geteuid, { 1, 0, 2 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_12e7:
  %0 = trunc i64 %argc to i32, !insn.addr !49
  %1 = icmp sgt i32 %0, 1, !insn.addr !50
  br i1 %1, label %dec_label_pc_132f, label %dec_label_pc_1300, !insn.addr !50

dec_label_pc_1300:                                ; preds = %dec_label_pc_12e7
  %2 = load %_IO_FILE*, %_IO_FILE** @global_var_4020, align 8, !insn.addr !51
  %3 = call i32 (%_IO_FILE*, i8*, ...) @fprintf(%_IO_FILE* %2, i8* getelementptr inbounds ([18 x i8], [18 x i8]* @global_var_204b, i64 0, i64 0), i8** %argv), !insn.addr !52
  call void @exit(i32 1), !insn.addr !53
  unreachable, !insn.addr !53

dec_label_pc_132f:                                ; preds = %dec_label_pc_12e7
  %4 = ptrtoint i8** %argv to i64
  %5 = add i64 %4, 8, !insn.addr !54
  %6 = inttoptr i64 %5 to i64*, !insn.addr !55
  %7 = load i64, i64* %6, align 8, !insn.addr !55
  %8 = call i64 @function_bad(i64 %7), !insn.addr !56
  %9 = load i64, i64* %6, align 8, !insn.addr !57
  %10 = call i64 @function_good(i64 %9), !insn.addr !58
  ret i64 0, !insn.addr !59

; uselistorder directives
  uselistorder i64 0, { 1, 3, 4, 5, 6, 7, 8, 9, 2, 0, 10 }
  uselistorder i8** %argv, { 1, 0 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_135c:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !60

; uselistorder directives
  uselistorder i32 1, { 1, 5, 6, 2, 3, 0, 7, 4 }
}

declare i32 @chroot(i8*) local_unnamed_addr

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
!6 = !{i64 4292}
!7 = !{i64 4308}
!8 = !{i64 4324}
!9 = !{i64 4340}
!10 = !{i64 4356}
!11 = !{i64 4372}
!12 = !{i64 4388}
!13 = !{i64 4404}
!14 = !{i64 4420}
!15 = !{i64 4436}
!16 = !{i64 4479}
!17 = !{i64 4485}
!18 = !{i64 4536}
!19 = !{i64 4600}
!20 = !{i64 4612}
!21 = !{i64 4619}
!22 = !{i64 4622}
!23 = !{i64 4633}
!24 = !{i64 4635}
!25 = !{i64 4642}
!26 = !{i64 4647}
!27 = !{i64 4652}
!28 = !{i64 4660}
!29 = !{i64 4664}
!30 = !{i64 4676}
!31 = !{i64 4681}
!32 = !{i64 4697}
!33 = !{i64 4702}
!34 = !{i64 4704}
!35 = !{i64 4713}
!36 = !{i64 4740}
!37 = !{i64 4747}
!38 = !{i64 4748}
!39 = !{i64 4764}
!40 = !{i64 4769}
!41 = !{i64 4771}
!42 = !{i64 4780}
!43 = !{i64 4785}
!44 = !{i64 4792}
!45 = !{i64 4797}
!46 = !{i64 4804}
!47 = !{i64 4831}
!48 = !{i64 4838}
!49 = !{i64 4851}
!50 = !{i64 4862}
!51 = !{i64 4871}
!52 = !{i64 4896}
!53 = !{i64 4906}
!54 = !{i64 4915}
!55 = !{i64 4919}
!56 = !{i64 4925}
!57 = !{i64 4938}
!58 = !{i64 4944}
!59 = !{i64 4955}
!60 = !{i64 4968}
