source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

@global_var_4010 = global i64 0
@global_var_2008 = constant [73 x i8] c"abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789!@#$%^&*()\00"
@global_var_2058 = constant [35 x i8] c"Enter the length of the password: \00"
@global_var_207b = constant [3 x i8] c"%d\00"
@global_var_207e = constant [22 x i8] c"Your password is: %s\0A\00"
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

define void @function_10c0(i64* %d) local_unnamed_addr {
dec_label_pc_10c0:
  call void @__cxa_finalize(i64* %d), !insn.addr !6
  ret void, !insn.addr !6
}

define void @function_10d0(i64* %ptr) local_unnamed_addr {
dec_label_pc_10d0:
  call void @free(i64* %ptr), !insn.addr !7
  ret void, !insn.addr !7
}

define i32 @function_10e0(i8* %s) local_unnamed_addr {
dec_label_pc_10e0:
  %0 = call i32 @strlen(i8* %s), !insn.addr !8
  ret i32 %0, !insn.addr !8
}

define void @function_10f0() local_unnamed_addr {
dec_label_pc_10f0:
  call void @__stack_chk_fail(), !insn.addr !9
  ret void, !insn.addr !9
}

define i32 @function_1100(i8* %format, ...) local_unnamed_addr {
dec_label_pc_1100:
  %0 = call i32 (i8*, ...) @printf(i8* %format), !insn.addr !10
  ret i32 %0, !insn.addr !10
}

define void @function_1110(i32 %seed) local_unnamed_addr {
dec_label_pc_1110:
  call void @srand(i32 %seed), !insn.addr !11
  ret void, !insn.addr !11
}

define i32 @function_1120(i32* %timer) local_unnamed_addr {
dec_label_pc_1120:
  %0 = call i32 @time(i32* %timer), !insn.addr !12
  ret i32 %0, !insn.addr !12
}

define i64* @function_1130(i32 %size) local_unnamed_addr {
dec_label_pc_1130:
  %0 = call i64* @malloc(i32 %size), !insn.addr !13
  ret i64* %0, !insn.addr !13
}

define i32 @function_1140(i8* %format, ...) local_unnamed_addr {
dec_label_pc_1140:
  %0 = call i32 (i8*, ...) @scanf(i8* %format), !insn.addr !14
  ret i32 %0, !insn.addr !14
}

define i32 @function_1150() local_unnamed_addr {
dec_label_pc_1150:
  %0 = call i32 @rand(), !insn.addr !15
  ret i32 %0, !insn.addr !15
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_1160:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !16
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !16
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !16
  %3 = call i32 @__libc_start_main(i64 4900, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !16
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

define i64 @rand_int(i64 %arg1, i64 %arg2) local_unnamed_addr {
dec_label_pc_1249:
  %0 = call i32 @rand(), !insn.addr !31
  %1 = sub i64 1, %arg1, !insn.addr !32
  %2 = add i64 %1, %arg2, !insn.addr !33
  %3 = ashr i32 %0, 31, !insn.addr !34
  %4 = zext i32 %0 to i64, !insn.addr !35
  %5 = zext i32 %3 to i64, !insn.addr !35
  %6 = mul i64 %5, 4294967296, !insn.addr !35
  %7 = or i64 %6, %4, !insn.addr !35
  %8 = and i64 %2, 4294967295, !insn.addr !35
  %9 = srem i64 %7, %8, !insn.addr !35
  %10 = add i64 %9, %arg1, !insn.addr !36
  %11 = and i64 %10, 4294967295, !insn.addr !36
  ret i64 %11, !insn.addr !37

; uselistorder directives
  uselistorder i64 %arg1, { 1, 0 }
}

define i64 @rand_char(i64 %arg1) local_unnamed_addr {
dec_label_pc_1277:
  %0 = inttoptr i64 %arg1 to i8*, !insn.addr !38
  %1 = call i32 @strlen(i8* %0), !insn.addr !38
  %2 = add i32 %1, -1, !insn.addr !39
  %3 = zext i32 %2 to i64, !insn.addr !40
  %4 = call i64 @rand_int(i64 0, i64 %3), !insn.addr !41
  %sext = mul i64 %4, 4294967296
  %5 = ashr exact i64 %sext, 32, !insn.addr !42
  %6 = add i64 %5, %arg1, !insn.addr !43
  %7 = inttoptr i64 %6 to i8*, !insn.addr !44
  %8 = load i8, i8* %7, align 1, !insn.addr !44
  %9 = zext i8 %8 to i64, !insn.addr !44
  ret i64 %9, !insn.addr !45
}

define i64 @generate_password(i64 %arg1) local_unnamed_addr {
dec_label_pc_12b1:
  %indvars.iv.reg2mem = alloca i64, !insn.addr !46
  %0 = trunc i64 %arg1 to i32, !insn.addr !47
  %1 = add i32 %0, 1, !insn.addr !48
  %2 = call i64* @malloc(i32 %1), !insn.addr !49
  %3 = ptrtoint i64* %2 to i64, !insn.addr !49
  %4 = icmp sgt i32 %0, 0, !insn.addr !50
  br i1 %4, label %dec_label_pc_12dd.preheader, label %dec_label_pc_130e, !insn.addr !50

dec_label_pc_12dd.preheader:                      ; preds = %dec_label_pc_12b1
  %wide.trip.count = and i64 %arg1, 4294967295
  store i64 0, i64* %indvars.iv.reg2mem
  br label %dec_label_pc_12dd

dec_label_pc_12dd:                                ; preds = %dec_label_pc_12dd.preheader, %dec_label_pc_12dd
  %indvars.iv.reload = load i64, i64* %indvars.iv.reg2mem
  %5 = call i64 @rand_char(i64 ptrtoint ([73 x i8]* @global_var_2008 to i64)), !insn.addr !51
  %6 = trunc i64 %5 to i8, !insn.addr !52
  %7 = add i64 %indvars.iv.reload, %3, !insn.addr !53
  %8 = inttoptr i64 %7 to i8*, !insn.addr !54
  store i8 %6, i8* %8, align 1, !insn.addr !54
  %indvars.iv.next = add nuw nsw i64 %indvars.iv.reload, 1
  %exitcond = icmp eq i64 %indvars.iv.next, %wide.trip.count
  store i64 %indvars.iv.next, i64* %indvars.iv.reg2mem, !insn.addr !50
  br i1 %exitcond, label %dec_label_pc_130e, label %dec_label_pc_12dd, !insn.addr !50

dec_label_pc_130e:                                ; preds = %dec_label_pc_12dd, %dec_label_pc_12b1
  %sext = mul i64 %arg1, 4294967296
  %9 = ashr exact i64 %sext, 32, !insn.addr !55
  %10 = add i64 %9, %3, !insn.addr !56
  %11 = inttoptr i64 %10 to i8*, !insn.addr !57
  store i8 0, i8* %11, align 1, !insn.addr !57
  ret i64 %3, !insn.addr !58

; uselistorder directives
  uselistorder i64 %3, { 2, 0, 1 }
  uselistorder i64* %indvars.iv.reg2mem, { 2, 0, 1 }
  uselistorder i64 1, { 1, 0 }
  uselistorder label %dec_label_pc_12dd, { 1, 0 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_1324:
  %rax.0.reg2mem = alloca i64, !insn.addr !59
  %stack_var_-28 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !60
  %1 = call i32 @time(i32* null), !insn.addr !61
  call void @srand(i32 %1), !insn.addr !62
  %2 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([35 x i8], [35 x i8]* @global_var_2058, i64 0, i64 0)), !insn.addr !63
  %3 = call i32 (i8*, ...) @scanf(i8* getelementptr inbounds ([3 x i8], [3 x i8]* @global_var_207b, i64 0, i64 0), i64* nonnull %stack_var_-28), !insn.addr !64
  %4 = load i64, i64* %stack_var_-28, align 8, !insn.addr !65
  %5 = and i64 %4, 4294967295, !insn.addr !66
  %6 = call i64 @generate_password(i64 %5), !insn.addr !67
  %7 = inttoptr i64 %6 to i8*, !insn.addr !68
  %8 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([22 x i8], [22 x i8]* @global_var_207e, i64 0, i64 0), i8* %7), !insn.addr !68
  %9 = inttoptr i64 %6 to i64*, !insn.addr !69
  call void @free(i64* %9), !insn.addr !69
  %10 = call i64 @__readfsqword(i64 40), !insn.addr !70
  %11 = icmp eq i64 %0, %10, !insn.addr !70
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !71
  br i1 %11, label %dec_label_pc_13cd, label %dec_label_pc_13c8, !insn.addr !71

dec_label_pc_13c8:                                ; preds = %dec_label_pc_1324
  call void @__stack_chk_fail(), !insn.addr !72
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !72
  br label %dec_label_pc_13cd, !insn.addr !72

dec_label_pc_13cd:                                ; preds = %dec_label_pc_13c8, %dec_label_pc_1324
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !73

; uselistorder directives
  uselistorder i64* %stack_var_-28, { 1, 0 }
  uselistorder i64 4294967295, { 1, 0, 2, 3 }
  uselistorder i32 (i8*, ...)* @printf, { 1, 0, 2 }
  uselistorder i64 0, { 0, 4, 5, 6, 7, 8, 9, 1, 10, 12, 3, 2, 13, 11 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_13d0:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !74

; uselistorder directives
  uselistorder i32 1, { 1, 5, 2, 7, 3, 0, 6, 4 }
}

declare void @free(i64*) local_unnamed_addr

declare i32 @strlen(i8*) local_unnamed_addr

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
!31 = !{i64 4699}
!32 = !{i64 4707}
!33 = !{i64 4710}
!34 = !{i64 4713}
!35 = !{i64 4714}
!36 = !{i64 4723}
!37 = !{i64 4726}
!38 = !{i64 4750}
!39 = !{i64 4755}
!40 = !{i64 4758}
!41 = !{i64 4765}
!42 = !{i64 4770}
!43 = !{i64 4777}
!44 = !{i64 4780}
!45 = !{i64 4784}
!46 = !{i64 4785}
!47 = !{i64 4797}
!48 = !{i64 4803}
!49 = !{i64 4811}
!50 = !{i64 4876}
!51 = !{i64 4839}
!52 = !{i64 4844}
!53 = !{i64 4857}
!54 = !{i64 4864}
!55 = !{i64 4881}
!56 = !{i64 4888}
!57 = !{i64 4891}
!58 = !{i64 4899}
!59 = !{i64 4900}
!60 = !{i64 4912}
!61 = !{i64 4932}
!62 = !{i64 4939}
!63 = !{i64 4959}
!64 = !{i64 4986}
!65 = !{i64 4991}
!66 = !{i64 4994}
!67 = !{i64 4996}
!68 = !{i64 5027}
!69 = !{i64 5039}
!70 = !{i64 5053}
!71 = !{i64 5062}
!72 = !{i64 5064}
!73 = !{i64 5070}
!74 = !{i64 5084}
