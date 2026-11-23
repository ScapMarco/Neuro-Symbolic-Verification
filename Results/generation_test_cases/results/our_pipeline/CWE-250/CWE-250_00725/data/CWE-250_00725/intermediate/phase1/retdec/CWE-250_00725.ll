source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

@global_var_4010 = global i64 0
@global_var_2008 = constant [34 x i8] c"Processing user data with gid %d\0A\00"
@global_var_202a = constant [3 x i8] c"%s\00"
@0 = external global i32
@global_var_400 = global i32 0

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

define i32 @function_10d0(i8* %format, ...) local_unnamed_addr {
dec_label_pc_10d0:
  %0 = call i32 (i8*, ...) @printf(i8* %format), !insn.addr !8
  ret i32 %0, !insn.addr !8
}

define i32 @function_10e0() local_unnamed_addr {
dec_label_pc_10e0:
  %0 = call i32 @getgid(), !insn.addr !9
  ret i32 %0, !insn.addr !9
}

define i64* @function_10f0(i32 %size) local_unnamed_addr {
dec_label_pc_10f0:
  %0 = call i64* @malloc(i32 %size), !insn.addr !10
  ret i64* %0, !insn.addr !10
}

define i32 @function_1100(i32 %gid) local_unnamed_addr {
dec_label_pc_1100:
  %0 = call i32 @setgid(i32 %gid), !insn.addr !11
  ret i32 %0, !insn.addr !11
}

define i32 @function_1110(i8* %nptr) local_unnamed_addr {
dec_label_pc_1110:
  %0 = call i32 @atoi(i8* %nptr), !insn.addr !12
  ret i32 %0, !insn.addr !12
}

define i32 @function_1120(i8* %s, i8* %format, ...) local_unnamed_addr {
dec_label_pc_1120:
  %0 = call i32 (i8*, i8*, ...) @sprintf(i8* %s, i8* %format), !insn.addr !13
  ret i32 %0, !insn.addr !13
}

define void @function_1130(i32 %status) local_unnamed_addr {
dec_label_pc_1130:
  call void @exit(i32 %status), !insn.addr !14
  ret void, !insn.addr !14
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_1140:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !15
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !15
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !15
  %3 = call i32 @__libc_start_main(i64 4939, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !15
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
  %0 = trunc i64 %arg1 to i32, !insn.addr !31
  %1 = call i32 @setgid(i32 %0), !insn.addr !32
  %2 = icmp eq i32 %1, 0, !insn.addr !33
  br i1 %2, label %dec_label_pc_1250, label %dec_label_pc_1246, !insn.addr !34

dec_label_pc_1246:                                ; preds = %dec_label_pc_1229
  call void @exit(i32 1), !insn.addr !35
  unreachable, !insn.addr !35

dec_label_pc_1250:                                ; preds = %dec_label_pc_1229
  %3 = call i64* @malloc(i32 ptrtoint (i32* @global_var_400 to i32)), !insn.addr !36
  %4 = ptrtoint i64* %3 to i64, !insn.addr !36
  %5 = icmp eq i64* %3, null, !insn.addr !37
  store i64 %4, i64* %rax.0.reg2mem, !insn.addr !38
  br i1 %5, label %dec_label_pc_12aa, label %dec_label_pc_1265, !insn.addr !38

dec_label_pc_1265:                                ; preds = %dec_label_pc_1250
  %6 = and i64 %arg1, 4294967295
  %7 = bitcast i64* %3 to i8*
  %8 = call i32 (i8*, i8*, ...) @sprintf(i8* %7, i8* getelementptr inbounds ([34 x i8], [34 x i8]* @global_var_2008, i64 0, i64 0), i64 %6), !insn.addr !39
  %9 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([3 x i8], [3 x i8]* @global_var_202a, i64 0, i64 0), i64* nonnull %3), !insn.addr !40
  call void @free(i64* nonnull %3), !insn.addr !41
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !41
  br label %dec_label_pc_12aa, !insn.addr !41

dec_label_pc_12aa:                                ; preds = %dec_label_pc_1265, %dec_label_pc_1250
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !42

; uselistorder directives
  uselistorder i64* %3, { 1, 0, 3, 2, 4 }
}

define i64 @function_good(i64 %arg1) local_unnamed_addr {
dec_label_pc_12ad:
  %0 = trunc i64 %arg1 to i32, !insn.addr !43
  %1 = call i32 @setgid(i32 %0), !insn.addr !44
  %2 = icmp eq i32 %1, 0, !insn.addr !45
  br i1 %2, label %dec_label_pc_12d4, label %dec_label_pc_12ca, !insn.addr !46

dec_label_pc_12ca:                                ; preds = %dec_label_pc_12ad
  call void @exit(i32 1), !insn.addr !47
  unreachable, !insn.addr !47

dec_label_pc_12d4:                                ; preds = %dec_label_pc_12ad
  %3 = call i64* @malloc(i32 ptrtoint (i32* @global_var_400 to i32)), !insn.addr !48
  %4 = icmp eq i64* %3, null, !insn.addr !49
  br i1 %4, label %dec_label_pc_132e, label %dec_label_pc_12e9, !insn.addr !50

dec_label_pc_12e9:                                ; preds = %dec_label_pc_12d4
  %5 = and i64 %arg1, 4294967295
  %6 = bitcast i64* %3 to i8*
  %7 = call i32 (i8*, i8*, ...) @sprintf(i8* %6, i8* getelementptr inbounds ([34 x i8], [34 x i8]* @global_var_2008, i64 0, i64 0), i64 %5), !insn.addr !51
  %8 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([3 x i8], [3 x i8]* @global_var_202a, i64 0, i64 0), i64* nonnull %3), !insn.addr !52
  call void @free(i64* nonnull %3), !insn.addr !53
  br label %dec_label_pc_132e, !insn.addr !53

dec_label_pc_132e:                                ; preds = %dec_label_pc_12e9, %dec_label_pc_12d4
  %9 = call i32 @getgid(), !insn.addr !54
  %10 = call i32 @setgid(i32 %9), !insn.addr !55
  %11 = icmp eq i32 %10, 0, !insn.addr !56
  br i1 %11, label %dec_label_pc_1348, label %dec_label_pc_133e, !insn.addr !57

dec_label_pc_133e:                                ; preds = %dec_label_pc_132e
  call void @exit(i32 1), !insn.addr !58
  unreachable, !insn.addr !58

dec_label_pc_1348:                                ; preds = %dec_label_pc_132e
  ret i64 0, !insn.addr !59

; uselistorder directives
  uselistorder i64* %3, { 1, 0, 3, 2 }
  uselistorder void (i64*)* @free, { 1, 0, 2 }
  uselistorder i64* (i32)* @malloc, { 1, 0, 2 }
  uselistorder void (i32)* @exit, { 2, 1, 0, 3 }
  uselistorder i32 0, { 1, 2, 3, 0 }
  uselistorder i32 (i32)* @setgid, { 2, 1, 0, 3 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_134b:
  %storemerge.reg2mem = alloca i64, !insn.addr !60
  %0 = trunc i64 %argc to i32, !insn.addr !61
  %1 = icmp eq i32 %0, 2, !insn.addr !62
  store i64 1, i64* %storemerge.reg2mem, !insn.addr !63
  br i1 %1, label %dec_label_pc_136b, label %dec_label_pc_139a, !insn.addr !63

dec_label_pc_136b:                                ; preds = %dec_label_pc_134b
  %2 = ptrtoint i8** %argv to i64, !insn.addr !64
  %3 = add i64 %2, 8, !insn.addr !65
  %4 = inttoptr i64 %3 to i64*, !insn.addr !66
  %5 = load i64, i64* %4, align 8, !insn.addr !66
  %6 = inttoptr i64 %5 to i8*, !insn.addr !67
  %7 = call i32 @atoi(i8* %6), !insn.addr !67
  %8 = zext i32 %7 to i64, !insn.addr !68
  %9 = call i64 @function_bad(i64 %8), !insn.addr !69
  %10 = call i64 @function_good(i64 %8), !insn.addr !70
  store i64 0, i64* %storemerge.reg2mem, !insn.addr !71
  br label %dec_label_pc_139a, !insn.addr !71

dec_label_pc_139a:                                ; preds = %dec_label_pc_134b, %dec_label_pc_136b
  %storemerge.reload = load i64, i64* %storemerge.reg2mem
  ret i64 %storemerge.reload, !insn.addr !72

; uselistorder directives
  uselistorder i64* %storemerge.reg2mem, { 0, 2, 1 }
  uselistorder i64 0, { 0, 2, 4, 5, 6, 7, 9, 3, 1, 10, 8 }
  uselistorder label %dec_label_pc_139a, { 1, 0 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_139c:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !73

; uselistorder directives
  uselistorder i32 1, { 1, 2, 5, 6, 7, 3, 0, 8, 4 }
}

declare void @free(i64*) local_unnamed_addr

declare i32 @printf(i8*, ...) local_unnamed_addr

declare i32 @getgid() local_unnamed_addr

declare i64* @malloc(i32) local_unnamed_addr

declare i32 @setgid(i32) local_unnamed_addr

declare i32 @atoi(i8*) local_unnamed_addr

declare i32 @sprintf(i8*, i8*, ...) local_unnamed_addr

declare void @exit(i32) local_unnamed_addr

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
!33 = !{i64 4674}
!34 = !{i64 4676}
!35 = !{i64 4683}
!36 = !{i64 4693}
!37 = !{i64 4702}
!38 = !{i64 4707}
!39 = !{i64 4734}
!40 = !{i64 4761}
!41 = !{i64 4773}
!42 = !{i64 4780}
!43 = !{i64 4793}
!44 = !{i64 4801}
!45 = !{i64 4806}
!46 = !{i64 4808}
!47 = !{i64 4815}
!48 = !{i64 4825}
!49 = !{i64 4834}
!50 = !{i64 4839}
!51 = !{i64 4866}
!52 = !{i64 4893}
!53 = !{i64 4905}
!54 = !{i64 4910}
!55 = !{i64 4917}
!56 = !{i64 4922}
!57 = !{i64 4924}
!58 = !{i64 4931}
!59 = !{i64 4938}
!60 = !{i64 4939}
!61 = !{i64 4951}
!62 = !{i64 4958}
!63 = !{i64 4962}
!64 = !{i64 4971}
!65 = !{i64 4975}
!66 = !{i64 4979}
!67 = !{i64 4985}
!68 = !{i64 4996}
!69 = !{i64 4998}
!70 = !{i64 5008}
!71 = !{i64 5013}
!72 = !{i64 5019}
!73 = !{i64 5032}
