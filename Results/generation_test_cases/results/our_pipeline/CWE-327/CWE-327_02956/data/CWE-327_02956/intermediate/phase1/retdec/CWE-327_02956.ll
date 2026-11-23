source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

@global_var_4010 = global i64 0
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

define void @function_1050(i64* %d) local_unnamed_addr {
dec_label_pc_1050:
  call void @__cxa_finalize(i64* %d), !insn.addr !6
  ret void, !insn.addr !6
}

define i32 @function_1060(i8* %s) local_unnamed_addr {
dec_label_pc_1060:
  %0 = call i32 @strlen(i8* %s), !insn.addr !7
  ret i32 %0, !insn.addr !7
}

define void @function_1070() local_unnamed_addr {
dec_label_pc_1070:
  call void @__stack_chk_fail(), !insn.addr !8
  ret void, !insn.addr !8
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_1080:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !9
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !9
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !9
  %3 = call i32 @__libc_start_main(i64 4832, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !9
  %4 = call i64 @__asm_hlt(), !insn.addr !10
  unreachable, !insn.addr !10
}

define i64 @deregister_tm_clones() local_unnamed_addr {
dec_label_pc_10b0:
  ret i64 ptrtoint (i64* @global_var_4010 to i64), !insn.addr !11
}

define i64 @register_tm_clones() local_unnamed_addr {
dec_label_pc_10e0:
  ret i64 0, !insn.addr !12
}

define i64 @__do_global_dtors_aux() local_unnamed_addr {
dec_label_pc_1120:
  %0 = alloca i64
  %1 = load i64, i64* %0
  %2 = load i8, i8* bitcast (i64* @global_var_4010 to i8*), align 8, !insn.addr !13
  %3 = icmp eq i8 %2, 0, !insn.addr !13
  %4 = icmp eq i1 %3, false, !insn.addr !14
  br i1 %4, label %dec_label_pc_1158, label %dec_label_pc_112d, !insn.addr !14

dec_label_pc_112d:                                ; preds = %dec_label_pc_1120
  %5 = load i64, i64* inttoptr (i64 16376 to i64*), align 8, !insn.addr !15
  %6 = icmp eq i64 %5, 0, !insn.addr !15
  br i1 %6, label %dec_label_pc_1147, label %dec_label_pc_113b, !insn.addr !16

dec_label_pc_113b:                                ; preds = %dec_label_pc_112d
  %7 = load i64, i64* inttoptr (i64 16392 to i64*), align 8, !insn.addr !17
  %8 = inttoptr i64 %7 to i64*, !insn.addr !18
  call void @__cxa_finalize(i64* %8), !insn.addr !18
  br label %dec_label_pc_1147, !insn.addr !18

dec_label_pc_1147:                                ; preds = %dec_label_pc_113b, %dec_label_pc_112d
  %9 = call i64 @deregister_tm_clones(), !insn.addr !19
  store i8 1, i8* bitcast (i64* @global_var_4010 to i8*), align 8, !insn.addr !20
  ret i64 %9, !insn.addr !21

dec_label_pc_1158:                                ; preds = %dec_label_pc_1120
  ret i64 %1, !insn.addr !22
}

define i64 @frame_dummy() local_unnamed_addr {
dec_label_pc_1160:
  %0 = call i64 @register_tm_clones(), !insn.addr !23
  ret i64 %0, !insn.addr !23
}

define i64 @rc2_decrypt(i64* %arg1, i64* %arg2, i64 %arg3) local_unnamed_addr {
dec_label_pc_1169:
  %storemerge.lcssa.reg2mem = alloca i64, !insn.addr !24
  %indvars.iv.reg2mem = alloca i64, !insn.addr !24
  %0 = trunc i64 %arg3 to i32, !insn.addr !25
  %1 = icmp sgt i32 %0, 0, !insn.addr !26
  store i64 0, i64* %storemerge.lcssa.reg2mem, !insn.addr !26
  br i1 %1, label %dec_label_pc_1185.preheader, label %dec_label_pc_11b3, !insn.addr !26

dec_label_pc_1185.preheader:                      ; preds = %dec_label_pc_1169
  %2 = ptrtoint i64* %arg2 to i64
  %3 = ptrtoint i64* %arg1 to i64
  %wide.trip.count = and i64 %arg3, 4294967295
  store i64 0, i64* %indvars.iv.reg2mem
  br label %dec_label_pc_1185

dec_label_pc_1185:                                ; preds = %dec_label_pc_1185.preheader, %dec_label_pc_1185
  %indvars.iv.reload = load i64, i64* %indvars.iv.reg2mem
  %4 = add i64 %indvars.iv.reload, %3, !insn.addr !27
  %5 = inttoptr i64 %4 to i8*, !insn.addr !28
  %6 = load i8, i8* %5, align 1, !insn.addr !28
  %7 = add i64 %indvars.iv.reload, %2, !insn.addr !29
  %8 = xor i8 %6, 85
  %9 = inttoptr i64 %7 to i8*, !insn.addr !30
  store i8 %8, i8* %9, align 1, !insn.addr !30
  %indvars.iv.next = add nuw nsw i64 %indvars.iv.reload, 1
  %exitcond = icmp eq i64 %indvars.iv.next, %wide.trip.count
  store i64 %indvars.iv.next, i64* %indvars.iv.reg2mem, !insn.addr !26
  store i64 %wide.trip.count, i64* %storemerge.lcssa.reg2mem, !insn.addr !26
  br i1 %exitcond, label %dec_label_pc_11b3, label %dec_label_pc_1185, !insn.addr !26

dec_label_pc_11b3:                                ; preds = %dec_label_pc_1185, %dec_label_pc_1169
  %storemerge.lcssa.reload = load i64, i64* %storemerge.lcssa.reg2mem
  ret i64 %storemerge.lcssa.reload, !insn.addr !31

; uselistorder directives
  uselistorder i64 %indvars.iv.reload, { 0, 2, 1 }
  uselistorder i64* %indvars.iv.reg2mem, { 2, 0, 1 }
  uselistorder label %dec_label_pc_1185, { 1, 0 }
}

define i64 @sha256(i64* %arg1, i64* %arg2, i64 %arg3) local_unnamed_addr {
dec_label_pc_11b7:
  %storemerge3.reg2mem = alloca i32, !insn.addr !32
  %indvars.iv.reg2mem = alloca i64, !insn.addr !32
  %0 = ptrtoint i64* %arg2 to i64
  %1 = ptrtoint i64* %arg1 to i64
  %2 = and i64 %arg3, 4294967295
  store i64 0, i64* %indvars.iv.reg2mem
  store i32 0, i32* %storemerge3.reg2mem
  br label %dec_label_pc_11d3

dec_label_pc_11d3:                                ; preds = %dec_label_pc_11d3, %dec_label_pc_11b7
  %storemerge3.reload = load i32, i32* %storemerge3.reg2mem
  %indvars.iv.reload = load i64, i64* %indvars.iv.reg2mem
  %3 = trunc i64 %indvars.iv.reload to i32
  %4 = ashr i32 %3, 31, !insn.addr !33
  %5 = zext i32 %4 to i64, !insn.addr !34
  %6 = mul i64 %5, 4294967296, !insn.addr !34
  %7 = or i64 %6, %indvars.iv.reload, !insn.addr !34
  %8 = srem i64 %7, %2, !insn.addr !34
  %sext2 = mul i64 %8, 4294967296
  %9 = ashr exact i64 %sext2, 32, !insn.addr !35
  %10 = add i64 %9, %1, !insn.addr !36
  %11 = inttoptr i64 %10 to i8*, !insn.addr !37
  %12 = load i8, i8* %11, align 1, !insn.addr !37
  %13 = add i64 %indvars.iv.reload, %0, !insn.addr !38
  %14 = trunc i32 %storemerge3.reload to i8
  %15 = add i8 %12, %14, !insn.addr !39
  %16 = inttoptr i64 %13 to i8*, !insn.addr !39
  store i8 %15, i8* %16, align 1, !insn.addr !39
  %indvars.iv.next = add nuw nsw i64 %indvars.iv.reload, 1
  %17 = add nuw nsw i32 %storemerge3.reload, 1, !insn.addr !40
  %exitcond = icmp eq i64 %indvars.iv.next, 32
  store i64 %indvars.iv.next, i64* %indvars.iv.reg2mem, !insn.addr !41
  store i32 %17, i32* %storemerge3.reg2mem, !insn.addr !41
  br i1 %exitcond, label %dec_label_pc_120c, label %dec_label_pc_11d3, !insn.addr !41

dec_label_pc_120c:                                ; preds = %dec_label_pc_11d3
  ret i64 %13, !insn.addr !42

; uselistorder directives
  uselistorder i64 %indvars.iv.reload, { 0, 3, 2, 1 }
  uselistorder i64* %indvars.iv.reg2mem, { 1, 0, 2 }
  uselistorder i32* %storemerge3.reg2mem, { 1, 0, 2 }
  uselistorder i64 4294967295, { 1, 0 }
}

define i64 @function_bad() local_unnamed_addr {
dec_label_pc_1210:
  %rax.0.reg2mem = alloca i64, !insn.addr !43
  %stack_var_-40 = alloca i64, align 8
  %stack_var_-52 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !44
  store i64 7232627505639941491, i64* %stack_var_-52, align 8, !insn.addr !45
  %1 = bitcast i64* %stack_var_-52 to i8*, !insn.addr !46
  %2 = call i32 @strlen(i8* nonnull %1), !insn.addr !46
  %3 = zext i32 %2 to i64, !insn.addr !47
  %4 = call i64 @rc2_decrypt(i64* nonnull %stack_var_-52, i64* nonnull %stack_var_-40, i64 %3), !insn.addr !48
  %5 = call i64 @__readfsqword(i64 40), !insn.addr !49
  %6 = icmp eq i64 %0, %5, !insn.addr !49
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !50
  br i1 %6, label %dec_label_pc_1276, label %dec_label_pc_1271, !insn.addr !50

dec_label_pc_1271:                                ; preds = %dec_label_pc_1210
  call void @__stack_chk_fail(), !insn.addr !51
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !51
  br label %dec_label_pc_1276, !insn.addr !51

dec_label_pc_1276:                                ; preds = %dec_label_pc_1271, %dec_label_pc_1210
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !52
}

define i64 @function_good() local_unnamed_addr {
dec_label_pc_1278:
  %rax.0.reg2mem = alloca i64, !insn.addr !53
  %stack_var_-56 = alloca i64, align 8
  %stack_var_-68 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !54
  store i64 7232627505639941491, i64* %stack_var_-68, align 8, !insn.addr !55
  %1 = bitcast i64* %stack_var_-68 to i8*, !insn.addr !56
  %2 = call i32 @strlen(i8* nonnull %1), !insn.addr !56
  %3 = zext i32 %2 to i64, !insn.addr !57
  %4 = call i64 @sha256(i64* nonnull %stack_var_-68, i64* nonnull %stack_var_-56, i64 %3), !insn.addr !58
  %5 = call i64 @__readfsqword(i64 40), !insn.addr !59
  %6 = icmp eq i64 %0, %5, !insn.addr !59
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !60
  br i1 %6, label %dec_label_pc_12de, label %dec_label_pc_12d9, !insn.addr !60

dec_label_pc_12d9:                                ; preds = %dec_label_pc_1278
  call void @__stack_chk_fail(), !insn.addr !61
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !61
  br label %dec_label_pc_12de, !insn.addr !61

dec_label_pc_12de:                                ; preds = %dec_label_pc_12d9, %dec_label_pc_1278
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !62

; uselistorder directives
  uselistorder i32 (i8*)* @strlen, { 1, 0, 2 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_12e0:
  %0 = call i64 @function_bad(), !insn.addr !63
  %1 = call i64 @function_good(), !insn.addr !64
  ret i64 0, !insn.addr !65

; uselistorder directives
  uselistorder i64 0, { 6, 0, 1, 2, 4, 3, 9, 7, 5, 10, 8 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_1304:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !66

; uselistorder directives
  uselistorder i32 1, { 1, 10, 9, 2, 12, 11, 3, 14, 5, 4, 7, 6, 0, 13, 8 }
}

declare i32 @strlen(i8*) local_unnamed_addr

declare void @__stack_chk_fail() local_unnamed_addr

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
!6 = !{i64 4180}
!7 = !{i64 4196}
!8 = !{i64 4212}
!9 = !{i64 4255}
!10 = !{i64 4261}
!11 = !{i64 4312}
!12 = !{i64 4376}
!13 = !{i64 4388}
!14 = !{i64 4395}
!15 = !{i64 4398}
!16 = !{i64 4409}
!17 = !{i64 4411}
!18 = !{i64 4418}
!19 = !{i64 4423}
!20 = !{i64 4428}
!21 = !{i64 4436}
!22 = !{i64 4440}
!23 = !{i64 4452}
!24 = !{i64 4457}
!25 = !{i64 4526}
!26 = !{i64 4529}
!27 = !{i64 4495}
!28 = !{i64 4498}
!29 = !{i64 4511}
!30 = !{i64 4517}
!31 = !{i64 4534}
!32 = !{i64 4535}
!33 = !{i64 4566}
!34 = !{i64 4567}
!35 = !{i64 4572}
!36 = !{i64 4579}
!37 = !{i64 4582}
!38 = !{i64 4603}
!39 = !{i64 4608}
!40 = !{i64 4610}
!41 = !{i64 4618}
!42 = !{i64 4623}
!43 = !{i64 4624}
!44 = !{i64 4636}
!45 = !{i64 4661}
!46 = !{i64 4679}
!47 = !{i64 4684}
!48 = !{i64 4700}
!49 = !{i64 4710}
!50 = !{i64 4719}
!51 = !{i64 4721}
!52 = !{i64 4727}
!53 = !{i64 4728}
!54 = !{i64 4740}
!55 = !{i64 4765}
!56 = !{i64 4783}
!57 = !{i64 4788}
!58 = !{i64 4804}
!59 = !{i64 4814}
!60 = !{i64 4823}
!61 = !{i64 4825}
!62 = !{i64 4831}
!63 = !{i64 4845}
!64 = !{i64 4855}
!65 = !{i64 4866}
!66 = !{i64 4880}
