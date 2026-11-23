source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

@global_var_4010 = global i64 0
@global_var_2008 = constant [35 x i8] c"Enter the length of the password: \00"
@global_var_202b = constant [3 x i8] c"%d\00"
@global_var_202e = constant [22 x i8] c"Your password is: %s\0A\00"
@0 = external global i32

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

define void @function_10d0() local_unnamed_addr {
dec_label_pc_10d0:
  call void @__stack_chk_fail(), !insn.addr !8
  ret void, !insn.addr !8
}

define i32 @function_10e0(i8* %format, ...) local_unnamed_addr {
dec_label_pc_10e0:
  %0 = call i32 (i8*, ...) @printf(i8* %format), !insn.addr !9
  ret i32 %0, !insn.addr !9
}

define void @function_10f0(i32 %seed) local_unnamed_addr {
dec_label_pc_10f0:
  call void @srand(i32 %seed), !insn.addr !10
  ret void, !insn.addr !10
}

define i32 @function_1100(i32* %timer) local_unnamed_addr {
dec_label_pc_1100:
  %0 = call i32 @time(i32* %timer), !insn.addr !11
  ret i32 %0, !insn.addr !11
}

define i64* @function_1110(i32 %size) local_unnamed_addr {
dec_label_pc_1110:
  %0 = call i64* @malloc(i32 %size), !insn.addr !12
  ret i64* %0, !insn.addr !12
}

define i32 @function_1120(i8* %format, ...) local_unnamed_addr {
dec_label_pc_1120:
  %0 = call i32 (i8*, ...) @scanf(i8* %format), !insn.addr !13
  ret i32 %0, !insn.addr !13
}

define i32 @function_1130() local_unnamed_addr {
dec_label_pc_1130:
  %0 = call i32 @rand(), !insn.addr !14
  ret i32 %0, !insn.addr !14
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_1140:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !15
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !15
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !15
  %3 = call i32 @__libc_start_main(i64 4851, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !15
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

define i64 @randomChar() local_unnamed_addr {
dec_label_pc_1229:
  %rax.0.in.reg2mem = alloca i32, !insn.addr !30
  %0 = call i32 @rand(), !insn.addr !31
  %1 = sext i32 %0 to i64, !insn.addr !32
  %2 = mul nsw i64 %1, -2078209981, !insn.addr !32
  %3 = udiv i64 %2, 4294967296, !insn.addr !33
  %4 = trunc i64 %3 to i32, !insn.addr !34
  %5 = add i32 %0, %4, !insn.addr !34
  %6 = ashr i32 %5, 5, !insn.addr !35
  %7 = ashr i32 %0, 31, !insn.addr !36
  %8 = sub nsw i32 %6, %7, !insn.addr !37
  %9 = mul i32 %8, -62
  %10 = add i32 %9, %0, !insn.addr !38
  %11 = icmp sgt i32 %10, 9, !insn.addr !39
  br i1 %11, label %dec_label_pc_1270, label %dec_label_pc_1268, !insn.addr !39

dec_label_pc_1268:                                ; preds = %dec_label_pc_1229
  %12 = add i32 %10, 48, !insn.addr !40
  store i32 %12, i32* %rax.0.in.reg2mem, !insn.addr !41
  br label %dec_label_pc_1284, !insn.addr !41

dec_label_pc_1270:                                ; preds = %dec_label_pc_1229
  %13 = icmp sgt i32 %10, 35, !insn.addr !42
  br i1 %13, label %dec_label_pc_127e, label %dec_label_pc_1276, !insn.addr !42

dec_label_pc_1276:                                ; preds = %dec_label_pc_1270
  %14 = add i32 %10, 87, !insn.addr !43
  store i32 %14, i32* %rax.0.in.reg2mem, !insn.addr !44
  br label %dec_label_pc_1284, !insn.addr !44

dec_label_pc_127e:                                ; preds = %dec_label_pc_1270
  %15 = add i32 %10, 29, !insn.addr !45
  store i32 %15, i32* %rax.0.in.reg2mem, !insn.addr !45
  br label %dec_label_pc_1284, !insn.addr !45

dec_label_pc_1284:                                ; preds = %dec_label_pc_127e, %dec_label_pc_1276, %dec_label_pc_1268
  %rax.0.in.reload = load i32, i32* %rax.0.in.reg2mem
  %rax.0 = zext i32 %rax.0.in.reload to i64
  ret i64 %rax.0, !insn.addr !46

; uselistorder directives
  uselistorder i32 %0, { 1, 2, 0, 3 }
  uselistorder i32* %rax.0.in.reg2mem, { 0, 3, 2, 1 }
}

define i64 @randomPassword(i64 %arg1) local_unnamed_addr {
dec_label_pc_1286:
  %indvars.iv.reg2mem = alloca i64, !insn.addr !47
  %0 = trunc i64 %arg1 to i32, !insn.addr !48
  %1 = add i32 %0, 1, !insn.addr !49
  %2 = call i64* @malloc(i32 %1), !insn.addr !50
  %3 = ptrtoint i64* %2 to i64, !insn.addr !50
  %4 = icmp sgt i32 %0, 0, !insn.addr !51
  br i1 %4, label %dec_label_pc_12b3.preheader, label %dec_label_pc_12d9, !insn.addr !51

dec_label_pc_12b3.preheader:                      ; preds = %dec_label_pc_1286
  %wide.trip.count = and i64 %arg1, 4294967295
  store i64 0, i64* %indvars.iv.reg2mem
  br label %dec_label_pc_12b3

dec_label_pc_12b3:                                ; preds = %dec_label_pc_12b3.preheader, %dec_label_pc_12b3
  %indvars.iv.reload = load i64, i64* %indvars.iv.reg2mem
  %5 = add i64 %indvars.iv.reload, %3, !insn.addr !52
  %6 = call i64 @randomChar(), !insn.addr !53
  %7 = trunc i64 %6 to i8, !insn.addr !54
  %8 = inttoptr i64 %5 to i8*, !insn.addr !54
  store i8 %7, i8* %8, align 1, !insn.addr !54
  %indvars.iv.next = add nuw nsw i64 %indvars.iv.reload, 1
  %exitcond = icmp eq i64 %indvars.iv.next, %wide.trip.count
  store i64 %indvars.iv.next, i64* %indvars.iv.reg2mem, !insn.addr !51
  br i1 %exitcond, label %dec_label_pc_12d9, label %dec_label_pc_12b3, !insn.addr !51

dec_label_pc_12d9:                                ; preds = %dec_label_pc_12b3, %dec_label_pc_1286
  %sext = mul i64 %arg1, 4294967296
  %9 = ashr exact i64 %sext, 32, !insn.addr !55
  %10 = add i64 %9, %3, !insn.addr !56
  %11 = inttoptr i64 %10 to i8*, !insn.addr !57
  store i8 0, i8* %11, align 1, !insn.addr !57
  ret i64 %3, !insn.addr !58

; uselistorder directives
  uselistorder i64 %3, { 2, 0, 1 }
  uselistorder i64* %indvars.iv.reg2mem, { 2, 0, 1 }
  uselistorder label %dec_label_pc_12b3, { 1, 0 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_12f3:
  %rax.0.reg2mem = alloca i64, !insn.addr !59
  %stack_var_-28 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !60
  %1 = call i32 @time(i32* null), !insn.addr !61
  call void @srand(i32 %1), !insn.addr !62
  %2 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([35 x i8], [35 x i8]* @global_var_2008, i64 0, i64 0)), !insn.addr !63
  %3 = call i32 (i8*, ...) @scanf(i8* getelementptr inbounds ([3 x i8], [3 x i8]* @global_var_202b, i64 0, i64 0), i64* nonnull %stack_var_-28), !insn.addr !64
  %4 = load i64, i64* %stack_var_-28, align 8, !insn.addr !65
  %5 = and i64 %4, 4294967295, !insn.addr !66
  %6 = call i64 @randomPassword(i64 %5), !insn.addr !67
  %7 = inttoptr i64 %6 to i8*, !insn.addr !68
  %8 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([22 x i8], [22 x i8]* @global_var_202e, i64 0, i64 0), i8* %7), !insn.addr !68
  %9 = inttoptr i64 %6 to i64*, !insn.addr !69
  call void @free(i64* %9), !insn.addr !69
  %10 = call i64 @__readfsqword(i64 40), !insn.addr !70
  %11 = icmp eq i64 %0, %10, !insn.addr !70
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !71
  br i1 %11, label %dec_label_pc_139c, label %dec_label_pc_1397, !insn.addr !71

dec_label_pc_1397:                                ; preds = %dec_label_pc_12f3
  call void @__stack_chk_fail(), !insn.addr !72
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !72
  br label %dec_label_pc_139c, !insn.addr !72

dec_label_pc_139c:                                ; preds = %dec_label_pc_1397, %dec_label_pc_12f3
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !73

; uselistorder directives
  uselistorder i64* %stack_var_-28, { 1, 0 }
  uselistorder i64 4294967295, { 1, 0 }
  uselistorder i32 (i8*, ...)* @printf, { 1, 0, 2 }
  uselistorder i64 0, { 0, 4, 5, 6, 7, 8, 9, 1, 11, 3, 2, 12, 10 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_13a0:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !74

; uselistorder directives
  uselistorder i32 1, { 1, 6, 2, 8, 3, 4, 0, 7, 5 }
}

declare void @free(i64*) local_unnamed_addr

declare void @__stack_chk_fail() local_unnamed_addr

declare i32 @printf(i8*, ...) local_unnamed_addr

declare void @srand(i32) local_unnamed_addr

declare i32 @time(i32*) local_unnamed_addr

declare i64* @malloc(i32) local_unnamed_addr

declare i32 @scanf(i8*, ...) local_unnamed_addr

declare i32 @rand() local_unnamed_addr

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
!33 = !{i64 4676}
!34 = !{i64 4680}
!35 = !{i64 4682}
!36 = !{i64 4687}
!37 = !{i64 4690}
!38 = !{i64 4701}
!39 = !{i64 4710}
!40 = !{i64 4715}
!41 = !{i64 4718}
!42 = !{i64 4724}
!43 = !{i64 4729}
!44 = !{i64 4732}
!45 = !{i64 4737}
!46 = !{i64 4741}
!47 = !{i64 4742}
!48 = !{i64 4755}
!49 = !{i64 4761}
!50 = !{i64 4769}
!51 = !{i64 4823}
!52 = !{i64 4797}
!53 = !{i64 4806}
!54 = !{i64 4811}
!55 = !{i64 4828}
!56 = !{i64 4835}
!57 = !{i64 4838}
!58 = !{i64 4850}
!59 = !{i64 4851}
!60 = !{i64 4863}
!61 = !{i64 4883}
!62 = !{i64 4890}
!63 = !{i64 4910}
!64 = !{i64 4937}
!65 = !{i64 4942}
!66 = !{i64 4945}
!67 = !{i64 4947}
!68 = !{i64 4978}
!69 = !{i64 4990}
!70 = !{i64 5004}
!71 = !{i64 5013}
!72 = !{i64 5015}
!73 = !{i64 5021}
!74 = !{i64 5036}
