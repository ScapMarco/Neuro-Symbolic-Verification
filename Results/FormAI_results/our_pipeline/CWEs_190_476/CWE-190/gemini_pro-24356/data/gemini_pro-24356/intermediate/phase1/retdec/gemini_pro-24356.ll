source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

@global_var_4069 = external local_unnamed_addr global i64
@global_var_2008 = constant [36 x i8] c"Enter the desired password length: \00"
@global_var_202c = constant [3 x i8] c"%d\00"
@global_var_4020 = constant [73 x i8] c"abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789!@#$%^&*()\00"
@global_var_2030 = constant [32 x i8] c"Your generated password is: %s\0A\00"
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
  %3 = call i32 @__libc_start_main(i64 4985, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !15
  %4 = call i64 @__asm_hlt(), !insn.addr !16
  unreachable, !insn.addr !16
}

define i64 @deregister_tm_clones() local_unnamed_addr {
dec_label_pc_1170:
  ret i64 16496, !insn.addr !17
}

define i64 @register_tm_clones() local_unnamed_addr {
dec_label_pc_11a0:
  ret i64 0, !insn.addr !18
}

define i64 @__do_global_dtors_aux() local_unnamed_addr {
dec_label_pc_11e0:
  %0 = alloca i64
  %1 = load i64, i64* %0
  %2 = load i8, i8* inttoptr (i64 16489 to i8*), align 1, !insn.addr !19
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
  store i8 1, i8* bitcast (i64* @global_var_4069 to i8*), align 8, !insn.addr !26
  ret i64 %9, !insn.addr !27

dec_label_pc_1218:                                ; preds = %dec_label_pc_11e0
  ret i64 %1, !insn.addr !28
}

define i64 @frame_dummy() local_unnamed_addr {
dec_label_pc_1220:
  %0 = call i64 @register_tm_clones(), !insn.addr !29
  ret i64 %0, !insn.addr !29
}

define i64 @get_password_length() local_unnamed_addr {
dec_label_pc_1229:
  %rax.0.reg2mem = alloca i64, !insn.addr !30
  %stack_var_-20 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !31
  %1 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([36 x i8], [36 x i8]* @global_var_2008, i64 0, i64 0)), !insn.addr !32
  %2 = call i32 (i8*, ...) @scanf(i8* getelementptr inbounds ([3 x i8], [3 x i8]* @global_var_202c, i64 0, i64 0), i64* nonnull %stack_var_-20), !insn.addr !33
  %3 = load i64, i64* %stack_var_-20, align 8, !insn.addr !34
  %4 = and i64 %3, 4294967295, !insn.addr !34
  %5 = call i64 @__readfsqword(i64 40), !insn.addr !35
  %6 = icmp eq i64 %0, %5, !insn.addr !35
  store i64 %4, i64* %rax.0.reg2mem, !insn.addr !36
  br i1 %6, label %dec_label_pc_128a, label %dec_label_pc_1285, !insn.addr !36

dec_label_pc_1285:                                ; preds = %dec_label_pc_1229
  call void @__stack_chk_fail(), !insn.addr !37
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !37
  br label %dec_label_pc_128a, !insn.addr !37

dec_label_pc_128a:                                ; preds = %dec_label_pc_1285, %dec_label_pc_1229
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !38

; uselistorder directives
  uselistorder i64* %stack_var_-20, { 1, 0 }
}

define i64 @generate_password(i64 %arg1) local_unnamed_addr {
dec_label_pc_128c:
  %indvars.iv.reg2mem = alloca i64, !insn.addr !39
  %0 = trunc i64 %arg1 to i32, !insn.addr !40
  %1 = add i32 %0, 1, !insn.addr !41
  %2 = call i64* @malloc(i32 %1), !insn.addr !42
  %3 = ptrtoint i64* %2 to i64, !insn.addr !42
  %4 = icmp sgt i32 %0, 0, !insn.addr !43
  br i1 %4, label %dec_label_pc_12b8.preheader, label %dec_label_pc_1316, !insn.addr !43

dec_label_pc_12b8.preheader:                      ; preds = %dec_label_pc_128c
  %wide.trip.count = and i64 %arg1, 4294967295
  store i64 0, i64* %indvars.iv.reg2mem
  br label %dec_label_pc_12b8

dec_label_pc_12b8:                                ; preds = %dec_label_pc_12b8.preheader, %dec_label_pc_12b8
  %indvars.iv.reload = load i64, i64* %indvars.iv.reg2mem
  %5 = call i32 @rand(), !insn.addr !44
  %6 = add i64 %indvars.iv.reload, %3, !insn.addr !45
  %7 = sext i32 %5 to i64, !insn.addr !46
  %8 = add i64 %7, ptrtoint ([73 x i8]* @global_var_4020 to i64), !insn.addr !47
  %9 = inttoptr i64 %8 to i8*, !insn.addr !47
  %10 = load i8, i8* %9, align 1, !insn.addr !47
  %11 = inttoptr i64 %6 to i8*, !insn.addr !48
  store i8 %10, i8* %11, align 1, !insn.addr !48
  %indvars.iv.next = add nuw nsw i64 %indvars.iv.reload, 1
  %exitcond = icmp eq i64 %indvars.iv.next, %wide.trip.count
  store i64 %indvars.iv.next, i64* %indvars.iv.reg2mem, !insn.addr !43
  br i1 %exitcond, label %dec_label_pc_1316, label %dec_label_pc_12b8, !insn.addr !43

dec_label_pc_1316:                                ; preds = %dec_label_pc_12b8, %dec_label_pc_128c
  %sext = mul i64 %arg1, 4294967296
  %12 = ashr exact i64 %sext, 32, !insn.addr !49
  %13 = add i64 %12, %3, !insn.addr !50
  %14 = inttoptr i64 %13 to i8*, !insn.addr !51
  store i8 0, i8* %14, align 1, !insn.addr !51
  ret i64 %3, !insn.addr !52

; uselistorder directives
  uselistorder i64 %3, { 2, 0, 1 }
  uselistorder i64* %indvars.iv.reg2mem, { 2, 0, 1 }
  uselistorder label %dec_label_pc_12b8, { 1, 0 }
}

define i64 @print_password(i64 %arg1) local_unnamed_addr {
dec_label_pc_132c:
  %0 = inttoptr i64 %arg1 to i8*, !insn.addr !53
  %1 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([32 x i8], [32 x i8]* @global_var_2030, i64 0, i64 0), i8* %0), !insn.addr !53
  %2 = sext i32 %1 to i64, !insn.addr !53
  ret i64 %2, !insn.addr !54

; uselistorder directives
  uselistorder i32 (i8*, ...)* @printf, { 1, 0, 2 }
}

define i64 @free_password(i64 %arg1) local_unnamed_addr {
dec_label_pc_135a:
  %0 = inttoptr i64 %arg1 to i64*, !insn.addr !55
  call void @free(i64* %0), !insn.addr !55
  ret i64 ptrtoint (i32* @0 to i64), !insn.addr !56

; uselistorder directives
  uselistorder i64 ptrtoint (i32* @0 to i64), { 2, 0, 1 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_1379:
  %0 = call i32 @time(i32* null), !insn.addr !57
  call void @srand(i32 %0), !insn.addr !58
  %1 = call i64 @get_password_length(), !insn.addr !59
  %2 = and i64 %1, 4294967295, !insn.addr !60
  %3 = call i64 @generate_password(i64 %2), !insn.addr !61
  %4 = call i64 @print_password(i64 %3), !insn.addr !62
  %5 = call i64 @free_password(i64 %3), !insn.addr !63
  ret i64 0, !insn.addr !64

; uselistorder directives
  uselistorder i64 0, { 2, 4, 5, 0, 6, 7, 8, 9, 10, 3, 1, 11 }
  uselistorder i64 4294967295, { 1, 0, 2 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_13d0:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !65

; uselistorder directives
  uselistorder i32 1, { 1, 7, 2, 5, 3, 0, 6, 4 }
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
!32 = !{i64 4691}
!33 = !{i64 4718}
!34 = !{i64 4723}
!35 = !{i64 4730}
!36 = !{i64 4739}
!37 = !{i64 4741}
!38 = !{i64 4747}
!39 = !{i64 4748}
!40 = !{i64 4760}
!41 = !{i64 4766}
!42 = !{i64 4774}
!43 = !{i64 4884}
!44 = !{i64 4792}
!45 = !{i64 4853}
!46 = !{i64 4859}
!47 = !{i64 4868}
!48 = !{i64 4872}
!49 = !{i64 4889}
!50 = !{i64 4896}
!51 = !{i64 4899}
!52 = !{i64 4907}
!53 = !{i64 4946}
!54 = !{i64 4953}
!55 = !{i64 4977}
!56 = !{i64 4984}
!57 = !{i64 5002}
!58 = !{i64 5009}
!59 = !{i64 5019}
!60 = !{i64 5030}
!61 = !{i64 5032}
!62 = !{i64 5048}
!63 = !{i64 5060}
!64 = !{i64 5071}
!65 = !{i64 5084}
