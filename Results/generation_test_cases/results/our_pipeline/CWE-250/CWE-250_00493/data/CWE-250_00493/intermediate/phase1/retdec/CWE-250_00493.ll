source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

%stat = type { i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32 }

@global_var_4010 = global i64 0
@global_var_200a = constant [20 x i8] c"Changed root to %s\0A\00"
@global_var_2020 = constant [43 x i8] c"Changed root to %s and dropped privileges\0A\00"
@0 = external global i32
@1 = internal constant [2 x i8] c"/\00"
@2 = constant i8* getelementptr inbounds ([2 x i8], [2 x i8]* @1, i64 0, i64 0)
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

define i32 @function_10e0(i8* %path) local_unnamed_addr {
dec_label_pc_10e0:
  %0 = call i32 @chdir(i8* %path), !insn.addr !8
  ret i32 %0, !insn.addr !8
}

define void @function_10f0() local_unnamed_addr {
dec_label_pc_10f0:
  call void @__stack_chk_fail(), !insn.addr !9
  ret void, !insn.addr !9
}

define i32 @function_1100() local_unnamed_addr {
dec_label_pc_1100:
  %0 = call i32 @getuid(), !insn.addr !10
  ret i32 %0, !insn.addr !10
}

define i32 @function_1110(i8* %format, ...) local_unnamed_addr {
dec_label_pc_1110:
  %0 = call i32 (i8*, ...) @printf(i8* %format), !insn.addr !11
  ret i32 %0, !insn.addr !11
}

define i32 @function_1120(i8* %file, %stat* %buf) local_unnamed_addr {
dec_label_pc_1120:
  %0 = call i32 @stat(i8* %file, %stat* %buf), !insn.addr !12
  ret i32 %0, !insn.addr !12
}

define i32 @function_1130() local_unnamed_addr {
dec_label_pc_1130:
  %0 = call i32 @getgid(), !insn.addr !13
  ret i32 %0, !insn.addr !13
}

define i32 @function_1140(i32 %gid) local_unnamed_addr {
dec_label_pc_1140:
  %0 = call i32 @setgid(i32 %gid), !insn.addr !14
  ret i32 %0, !insn.addr !14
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
  %3 = call i32 @__libc_start_main(i64 5023, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !16
  %4 = call i64 @__asm_hlt(), !insn.addr !17
  unreachable, !insn.addr !17
}

define i64 @deregister_tm_clones() local_unnamed_addr {
dec_label_pc_1190:
  ret i64 ptrtoint (i64* @global_var_4010 to i64), !insn.addr !18
}

define i64 @register_tm_clones() local_unnamed_addr {
dec_label_pc_11c0:
  ret i64 0, !insn.addr !19
}

define i64 @__do_global_dtors_aux() local_unnamed_addr {
dec_label_pc_1200:
  %0 = alloca i64
  %1 = load i64, i64* %0
  %2 = load i8, i8* bitcast (i64* @global_var_4010 to i8*), align 8, !insn.addr !20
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
  store i8 1, i8* bitcast (i64* @global_var_4010 to i8*), align 8, !insn.addr !27
  ret i64 %9, !insn.addr !28

dec_label_pc_1238:                                ; preds = %dec_label_pc_1200
  ret i64 %1, !insn.addr !29
}

define i64 @frame_dummy() local_unnamed_addr {
dec_label_pc_1240:
  %0 = call i64 @register_tm_clones(), !insn.addr !30
  ret i64 %0, !insn.addr !30
}

define i64 @function_bad(i64 %arg1) local_unnamed_addr {
dec_label_pc_1249:
  %0 = alloca i32
  %rax.0.reg2mem = alloca i64, !insn.addr !31
  %1 = load i32, i32* %0
  %stack_var_-168 = alloca i64, align 8
  %2 = call i64 @__readfsqword(i64 40), !insn.addr !32
  %3 = inttoptr i64 %arg1 to i8*, !insn.addr !33
  %4 = bitcast i64* %stack_var_-168 to %stat*, !insn.addr !33
  %5 = call i32 @stat(i8* %3, %stat* nonnull %4), !insn.addr !33
  %6 = or i32 %5, %1
  %7 = icmp eq i32 %6, 0
  br i1 %7, label %dec_label_pc_1295, label %dec_label_pc_12d1, !insn.addr !34

dec_label_pc_1295:                                ; preds = %dec_label_pc_1249
  %8 = call i32 @chroot(i8* %3), !insn.addr !35
  %9 = call i32 @chdir(i8* getelementptr inbounds ([2 x i8], [2 x i8]* @global_var_2008, i64 0, i64 0)), !insn.addr !36
  %10 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([20 x i8], [20 x i8]* @global_var_200a, i64 0, i64 0), i8* %3), !insn.addr !37
  br label %dec_label_pc_12d1, !insn.addr !37

dec_label_pc_12d1:                                ; preds = %dec_label_pc_1249, %dec_label_pc_1295
  %11 = call i64 @__readfsqword(i64 40), !insn.addr !38
  %12 = icmp eq i64 %2, %11, !insn.addr !38
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !39
  br i1 %12, label %dec_label_pc_12e6, label %dec_label_pc_12e1, !insn.addr !39

dec_label_pc_12e1:                                ; preds = %dec_label_pc_12d1
  call void @__stack_chk_fail(), !insn.addr !40
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !40
  br label %dec_label_pc_12e6, !insn.addr !40

dec_label_pc_12e6:                                ; preds = %dec_label_pc_12e1, %dec_label_pc_12d1
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !41

; uselistorder directives
  uselistorder i8* %3, { 1, 0, 2 }
  uselistorder label %dec_label_pc_12d1, { 1, 0 }
}

define i64 @function_good(i64 %arg1) local_unnamed_addr {
dec_label_pc_12e8:
  %0 = alloca i32
  %rax.0.reg2mem = alloca i64, !insn.addr !42
  %1 = load i32, i32* %0
  %stack_var_-168 = alloca i64, align 8
  %2 = call i64 @__readfsqword(i64 40), !insn.addr !43
  %3 = inttoptr i64 %arg1 to i8*, !insn.addr !44
  %4 = bitcast i64* %stack_var_-168 to %stat*, !insn.addr !44
  %5 = call i32 @stat(i8* %3, %stat* nonnull %4), !insn.addr !44
  %6 = or i32 %5, %1
  %7 = icmp eq i32 %6, 0
  br i1 %7, label %dec_label_pc_1334, label %dec_label_pc_1388, !insn.addr !45

dec_label_pc_1334:                                ; preds = %dec_label_pc_12e8
  %8 = call i32 @chroot(i8* %3), !insn.addr !46
  %9 = call i32 @chdir(i8* getelementptr inbounds ([2 x i8], [2 x i8]* @global_var_2008, i64 0, i64 0)), !insn.addr !47
  %10 = call i32 @getuid(), !insn.addr !48
  %11 = call i32 @setuid(i32 %10), !insn.addr !49
  %12 = call i32 @getgid(), !insn.addr !50
  %13 = call i32 @setgid(i32 %12), !insn.addr !51
  %14 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([43 x i8], [43 x i8]* @global_var_2020, i64 0, i64 0), i8* %3), !insn.addr !52
  br label %dec_label_pc_1388, !insn.addr !52

dec_label_pc_1388:                                ; preds = %dec_label_pc_12e8, %dec_label_pc_1334
  %15 = call i64 @__readfsqword(i64 40), !insn.addr !53
  %16 = icmp eq i64 %2, %15, !insn.addr !53
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !54
  br i1 %16, label %dec_label_pc_139d, label %dec_label_pc_1398, !insn.addr !54

dec_label_pc_1398:                                ; preds = %dec_label_pc_1388
  call void @__stack_chk_fail(), !insn.addr !55
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !55
  br label %dec_label_pc_139d, !insn.addr !55

dec_label_pc_139d:                                ; preds = %dec_label_pc_1398, %dec_label_pc_1388
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !56

; uselistorder directives
  uselistorder i32 (i8*, ...)* @printf, { 1, 0, 2 }
  uselistorder i32 (i8*)* @chdir, { 1, 0, 2 }
  uselistorder i32 (i8*)* @chroot, { 1, 0, 2 }
  uselistorder label %dec_label_pc_1388, { 1, 0 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_139f:
  %storemerge.reg2mem = alloca i64, !insn.addr !57
  %0 = trunc i64 %argc to i32, !insn.addr !58
  %1 = icmp sgt i32 %0, 1, !insn.addr !59
  store i64 1, i64* %storemerge.reg2mem, !insn.addr !59
  br i1 %1, label %dec_label_pc_13bf, label %dec_label_pc_13ea, !insn.addr !59

dec_label_pc_13bf:                                ; preds = %dec_label_pc_139f
  %2 = ptrtoint i8** %argv to i64, !insn.addr !60
  %3 = add i64 %2, 8, !insn.addr !61
  %4 = inttoptr i64 %3 to i64*, !insn.addr !62
  %5 = load i64, i64* %4, align 8, !insn.addr !62
  %6 = call i64 @function_bad(i64 %5), !insn.addr !63
  %7 = load i64, i64* %4, align 8, !insn.addr !64
  %8 = call i64 @function_good(i64 %7), !insn.addr !65
  store i64 0, i64* %storemerge.reg2mem, !insn.addr !66
  br label %dec_label_pc_13ea, !insn.addr !66

dec_label_pc_13ea:                                ; preds = %dec_label_pc_139f, %dec_label_pc_13bf
  %storemerge.reload = load i64, i64* %storemerge.reg2mem
  ret i64 %storemerge.reload, !insn.addr !67

; uselistorder directives
  uselistorder i64* %storemerge.reg2mem, { 0, 2, 1 }
  uselistorder i64 0, { 0, 1, 9, 10, 2, 11, 12, 4, 5, 14, 6, 3, 15, 7, 8, 13 }
  uselistorder label %dec_label_pc_13ea, { 1, 0 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_13ec:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !68

; uselistorder directives
  uselistorder i32 1, { 1, 8, 4, 9, 5, 3, 10, 6, 2, 0, 11, 7 }
}

declare i32 @chroot(i8*) local_unnamed_addr

declare i32 @chdir(i8*) local_unnamed_addr

declare void @__stack_chk_fail() local_unnamed_addr

declare i32 @getuid() local_unnamed_addr

declare i32 @printf(i8*, ...) local_unnamed_addr

declare i32 @stat(i8*, %stat*) local_unnamed_addr

declare i32 @getgid() local_unnamed_addr

declare i32 @setgid(i32) local_unnamed_addr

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
!32 = !{i64 4703}
!33 = !{i64 4738}
!34 = !{i64 4745}
!35 = !{i64 4767}
!36 = !{i64 4782}
!37 = !{i64 4812}
!38 = !{i64 4822}
!39 = !{i64 4831}
!40 = !{i64 4833}
!41 = !{i64 4839}
!42 = !{i64 4840}
!43 = !{i64 4862}
!44 = !{i64 4897}
!45 = !{i64 4904}
!46 = !{i64 4926}
!47 = !{i64 4941}
!48 = !{i64 4946}
!49 = !{i64 4953}
!50 = !{i64 4958}
!51 = !{i64 4965}
!52 = !{i64 4995}
!53 = !{i64 5005}
!54 = !{i64 5014}
!55 = !{i64 5016}
!56 = !{i64 5022}
!57 = !{i64 5023}
!58 = !{i64 5035}
!59 = !{i64 5046}
!60 = !{i64 5055}
!61 = !{i64 5059}
!62 = !{i64 5063}
!63 = !{i64 5069}
!64 = !{i64 5082}
!65 = !{i64 5088}
!66 = !{i64 5093}
!67 = !{i64 5099}
!68 = !{i64 5112}
