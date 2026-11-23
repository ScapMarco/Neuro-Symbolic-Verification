source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

@global_var_4010 = global i64 0
@global_var_2004 = constant [12 x i8] c"hello world\00"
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

define void @function_1060(i64* %d) local_unnamed_addr {
dec_label_pc_1060:
  call void @__cxa_finalize(i64* %d), !insn.addr !6
  ret void, !insn.addr !6
}

define i32 @function_1070(i8* %s) local_unnamed_addr {
dec_label_pc_1070:
  %0 = call i32 @strlen(i8* %s), !insn.addr !7
  ret i32 %0, !insn.addr !7
}

define void @function_1080() local_unnamed_addr {
dec_label_pc_1080:
  call void @__stack_chk_fail(), !insn.addr !8
  ret void, !insn.addr !8
}

define i64* @function_1090(i64* %s, i32 %c, i32 %n) local_unnamed_addr {
dec_label_pc_1090:
  %0 = call i64* @memset(i64* %s, i32 %c, i32 %n), !insn.addr !9
  ret i64* %0, !insn.addr !9
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_10a0:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !10
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !10
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !10
  %3 = call i32 @__libc_start_main(i64 4898, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !10
  %4 = call i64 @__asm_hlt(), !insn.addr !11
  unreachable, !insn.addr !11
}

define i64 @deregister_tm_clones() local_unnamed_addr {
dec_label_pc_10d0:
  ret i64 ptrtoint (i64* @global_var_4010 to i64), !insn.addr !12
}

define i64 @register_tm_clones() local_unnamed_addr {
dec_label_pc_1100:
  ret i64 0, !insn.addr !13
}

define i64 @__do_global_dtors_aux() local_unnamed_addr {
dec_label_pc_1140:
  %0 = alloca i64
  %1 = load i64, i64* %0
  %2 = load i8, i8* bitcast (i64* @global_var_4010 to i8*), align 8, !insn.addr !14
  %3 = icmp eq i8 %2, 0, !insn.addr !14
  %4 = icmp eq i1 %3, false, !insn.addr !15
  br i1 %4, label %dec_label_pc_1178, label %dec_label_pc_114d, !insn.addr !15

dec_label_pc_114d:                                ; preds = %dec_label_pc_1140
  %5 = load i64, i64* inttoptr (i64 16376 to i64*), align 8, !insn.addr !16
  %6 = icmp eq i64 %5, 0, !insn.addr !16
  br i1 %6, label %dec_label_pc_1167, label %dec_label_pc_115b, !insn.addr !17

dec_label_pc_115b:                                ; preds = %dec_label_pc_114d
  %7 = load i64, i64* inttoptr (i64 16392 to i64*), align 8, !insn.addr !18
  %8 = inttoptr i64 %7 to i64*, !insn.addr !19
  call void @__cxa_finalize(i64* %8), !insn.addr !19
  br label %dec_label_pc_1167, !insn.addr !19

dec_label_pc_1167:                                ; preds = %dec_label_pc_115b, %dec_label_pc_114d
  %9 = call i64 @deregister_tm_clones(), !insn.addr !20
  store i8 1, i8* bitcast (i64* @global_var_4010 to i8*), align 8, !insn.addr !21
  ret i64 %9, !insn.addr !22

dec_label_pc_1178:                                ; preds = %dec_label_pc_1140
  ret i64 %1, !insn.addr !23
}

define i64 @frame_dummy() local_unnamed_addr {
dec_label_pc_1180:
  %0 = call i64 @register_tm_clones(), !insn.addr !24
  ret i64 %0, !insn.addr !24
}

define i64 @md4(i64 %arg1, i64 %arg2, i64* %arg3) local_unnamed_addr {
dec_label_pc_1189:
  %storemerge.lcssa.reg2mem = alloca i64, !insn.addr !25
  %storemerge2.reg2mem = alloca i64, !insn.addr !25
  %0 = ptrtoint i64* %arg3 to i64
  %1 = call i64* @memset(i64* %arg3, i32 0, i32 16), !insn.addr !26
  %2 = icmp eq i64 %arg2, 0, !insn.addr !27
  store i64 0, i64* %storemerge2.reg2mem, !insn.addr !28
  store i64 0, i64* %storemerge.lcssa.reg2mem, !insn.addr !28
  br i1 %2, label %dec_label_pc_11f2, label %dec_label_pc_11c1, !insn.addr !28

dec_label_pc_11c1:                                ; preds = %dec_label_pc_1189, %dec_label_pc_11c1
  %storemerge2.reload = load i64, i64* %storemerge2.reg2mem
  %3 = add i64 %storemerge2.reload, %arg1, !insn.addr !29
  %4 = add i64 %storemerge2.reload, %0, !insn.addr !30
  %5 = inttoptr i64 %3 to i8*, !insn.addr !31
  %6 = load i8, i8* %5, align 1, !insn.addr !31
  %7 = inttoptr i64 %4 to i8*, !insn.addr !32
  store i8 %6, i8* %7, align 1, !insn.addr !32
  %8 = add nuw nsw i64 %storemerge2.reload, 1, !insn.addr !33
  %9 = icmp ult i64 %8, %arg2, !insn.addr !27
  %10 = icmp ult i64 %8, 16
  %or.cond = icmp eq i1 %9, %10
  store i64 %8, i64* %storemerge2.reg2mem, !insn.addr !28
  store i64 %8, i64* %storemerge.lcssa.reg2mem, !insn.addr !28
  br i1 %or.cond, label %dec_label_pc_11c1, label %dec_label_pc_11f2, !insn.addr !28

dec_label_pc_11f2:                                ; preds = %dec_label_pc_11c1, %dec_label_pc_1189
  %storemerge.lcssa.reload = load i64, i64* %storemerge.lcssa.reg2mem
  ret i64 %storemerge.lcssa.reload, !insn.addr !34

; uselistorder directives
  uselistorder i64 %8, { 0, 1, 3, 2 }
  uselistorder i64 %storemerge2.reload, { 0, 2, 1 }
  uselistorder i64* %storemerge2.reg2mem, { 2, 0, 1 }
  uselistorder i64 %arg2, { 1, 0 }
  uselistorder label %dec_label_pc_11c1, { 1, 0 }
}

define i64 @sha256(i64 %arg1, i64 %arg2, i64* %arg3) local_unnamed_addr {
dec_label_pc_11f5:
  %storemerge.lcssa.reg2mem = alloca i64, !insn.addr !35
  %storemerge2.reg2mem = alloca i64, !insn.addr !35
  %0 = ptrtoint i64* %arg3 to i64
  %1 = call i64* @memset(i64* %arg3, i32 0, i32 32), !insn.addr !36
  %2 = icmp eq i64 %arg2, 0, !insn.addr !37
  store i64 0, i64* %storemerge2.reg2mem, !insn.addr !38
  store i64 0, i64* %storemerge.lcssa.reg2mem, !insn.addr !38
  br i1 %2, label %dec_label_pc_1261, label %dec_label_pc_122d, !insn.addr !38

dec_label_pc_122d:                                ; preds = %dec_label_pc_11f5, %dec_label_pc_122d
  %storemerge2.reload = load i64, i64* %storemerge2.reg2mem
  %3 = add i64 %storemerge2.reload, %arg1, !insn.addr !39
  %4 = inttoptr i64 %3 to i8*, !insn.addr !40
  %5 = load i8, i8* %4, align 1, !insn.addr !40
  %6 = add i64 %storemerge2.reload, %0, !insn.addr !41
  %7 = xor i8 %5, 85
  %8 = inttoptr i64 %6 to i8*, !insn.addr !42
  store i8 %7, i8* %8, align 1, !insn.addr !42
  %9 = add nuw nsw i64 %storemerge2.reload, 1, !insn.addr !43
  %10 = icmp ult i64 %9, %arg2, !insn.addr !37
  %11 = icmp ult i64 %9, 32
  %or.cond = icmp eq i1 %10, %11
  store i64 %9, i64* %storemerge2.reg2mem, !insn.addr !38
  store i64 %9, i64* %storemerge.lcssa.reg2mem, !insn.addr !38
  br i1 %or.cond, label %dec_label_pc_122d, label %dec_label_pc_1261, !insn.addr !38

dec_label_pc_1261:                                ; preds = %dec_label_pc_122d, %dec_label_pc_11f5
  %storemerge.lcssa.reload = load i64, i64* %storemerge.lcssa.reg2mem
  ret i64 %storemerge.lcssa.reload, !insn.addr !44

; uselistorder directives
  uselistorder i64 %9, { 0, 1, 3, 2 }
  uselistorder i64 %storemerge2.reload, { 0, 2, 1 }
  uselistorder i64* %storemerge2.reg2mem, { 2, 0, 1 }
  uselistorder i64* (i64*, i32, i32)* @memset, { 1, 0, 2 }
  uselistorder i64 %arg2, { 1, 0 }
  uselistorder label %dec_label_pc_122d, { 1, 0 }
}

define i64 @function_bad() local_unnamed_addr {
dec_label_pc_1264:
  %rax.0.reg2mem = alloca i64, !insn.addr !45
  %stack_var_-40 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !46
  %1 = call i32 @strlen(i8* getelementptr inbounds ([12 x i8], [12 x i8]* @global_var_2004, i64 0, i64 0)), !insn.addr !47
  %2 = sext i32 %1 to i64, !insn.addr !47
  %3 = call i64 @md4(i64 ptrtoint ([12 x i8]* @global_var_2004 to i64), i64 %2, i64* nonnull %stack_var_-40), !insn.addr !48
  %4 = call i64 @__readfsqword(i64 40), !insn.addr !49
  %5 = icmp eq i64 %0, %4, !insn.addr !49
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !50
  br i1 %5, label %dec_label_pc_12c1, label %dec_label_pc_12bc, !insn.addr !50

dec_label_pc_12bc:                                ; preds = %dec_label_pc_1264
  call void @__stack_chk_fail(), !insn.addr !51
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !51
  br label %dec_label_pc_12c1, !insn.addr !51

dec_label_pc_12c1:                                ; preds = %dec_label_pc_12bc, %dec_label_pc_1264
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !52
}

define i64 @function_good() local_unnamed_addr {
dec_label_pc_12c3:
  %rax.0.reg2mem = alloca i64, !insn.addr !53
  %stack_var_-56 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !54
  %1 = call i32 @strlen(i8* getelementptr inbounds ([12 x i8], [12 x i8]* @global_var_2004, i64 0, i64 0)), !insn.addr !55
  %2 = sext i32 %1 to i64, !insn.addr !55
  %3 = call i64 @sha256(i64 ptrtoint ([12 x i8]* @global_var_2004 to i64), i64 %2, i64* nonnull %stack_var_-56), !insn.addr !56
  %4 = call i64 @__readfsqword(i64 40), !insn.addr !57
  %5 = icmp eq i64 %0, %4, !insn.addr !57
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !58
  br i1 %5, label %dec_label_pc_1320, label %dec_label_pc_131b, !insn.addr !58

dec_label_pc_131b:                                ; preds = %dec_label_pc_12c3
  call void @__stack_chk_fail(), !insn.addr !59
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !59
  br label %dec_label_pc_1320, !insn.addr !59

dec_label_pc_1320:                                ; preds = %dec_label_pc_131b, %dec_label_pc_12c3
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !60

; uselistorder directives
  uselistorder i32 (i8*)* @strlen, { 1, 0, 2 }
  uselistorder [12 x i8]* @global_var_2004, { 1, 0 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_1322:
  %0 = call i64 @function_bad(), !insn.addr !61
  %1 = call i64 @function_good(), !insn.addr !62
  ret i64 0, !insn.addr !63

; uselistorder directives
  uselistorder i64 0, { 7, 0, 1, 11, 12, 2, 3, 9, 4, 5, 10, 14, 8, 6, 15, 13 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_1348:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !64

; uselistorder directives
  uselistorder i32 1, { 1, 9, 2, 10, 3, 5, 4, 7, 6, 0, 11, 8 }
}

declare i32 @strlen(i8*) local_unnamed_addr

declare void @__stack_chk_fail() local_unnamed_addr

declare i64* @memset(i64*, i32, i32) local_unnamed_addr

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
!6 = !{i64 4196}
!7 = !{i64 4212}
!8 = !{i64 4228}
!9 = !{i64 4244}
!10 = !{i64 4287}
!11 = !{i64 4293}
!12 = !{i64 4344}
!13 = !{i64 4408}
!14 = !{i64 4420}
!15 = !{i64 4427}
!16 = !{i64 4430}
!17 = !{i64 4441}
!18 = !{i64 4443}
!19 = !{i64 4450}
!20 = !{i64 4455}
!21 = !{i64 4460}
!22 = !{i64 4468}
!23 = !{i64 4472}
!24 = !{i64 4484}
!25 = !{i64 4489}
!26 = !{i64 4530}
!27 = !{i64 4581}
!28 = !{i64 4585}
!29 = !{i64 4553}
!30 = !{i64 4564}
!31 = !{i64 4567}
!32 = !{i64 4570}
!33 = !{i64 4572}
!34 = !{i64 4596}
!35 = !{i64 4597}
!36 = !{i64 4638}
!37 = !{i64 4692}
!38 = !{i64 4696}
!39 = !{i64 4661}
!40 = !{i64 4664}
!41 = !{i64 4675}
!42 = !{i64 4681}
!43 = !{i64 4683}
!44 = !{i64 4707}
!45 = !{i64 4708}
!46 = !{i64 4720}
!47 = !{i64 4753}
!48 = !{i64 4775}
!49 = !{i64 4785}
!50 = !{i64 4794}
!51 = !{i64 4796}
!52 = !{i64 4802}
!53 = !{i64 4803}
!54 = !{i64 4815}
!55 = !{i64 4848}
!56 = !{i64 4870}
!57 = !{i64 4880}
!58 = !{i64 4889}
!59 = !{i64 4891}
!60 = !{i64 4897}
!61 = !{i64 4911}
!62 = !{i64 4921}
!63 = !{i64 4932}
!64 = !{i64 4948}
