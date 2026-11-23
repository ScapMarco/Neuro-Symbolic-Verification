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
  %3 = call i32 @__libc_start_main(i64 4833, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !9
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

define i64 @rc2_decrypt(i64* %arg1, i64 %arg2) local_unnamed_addr {
dec_label_pc_1169:
  %storemerge.lcssa.reg2mem = alloca i64, !insn.addr !24
  %indvars.iv.reg2mem = alloca i64, !insn.addr !24
  %0 = trunc i64 %arg2 to i32, !insn.addr !25
  %1 = icmp sgt i32 %0, 0, !insn.addr !26
  store i64 0, i64* %storemerge.lcssa.reg2mem, !insn.addr !26
  br i1 %1, label %dec_label_pc_1181.preheader, label %dec_label_pc_11af, !insn.addr !26

dec_label_pc_1181.preheader:                      ; preds = %dec_label_pc_1169
  %2 = ptrtoint i64* %arg1 to i64
  %wide.trip.count = and i64 %arg2, 4294967295
  store i64 0, i64* %indvars.iv.reg2mem
  br label %dec_label_pc_1181

dec_label_pc_1181:                                ; preds = %dec_label_pc_1181.preheader, %dec_label_pc_1181
  %indvars.iv.reload = load i64, i64* %indvars.iv.reg2mem
  %3 = add i64 %indvars.iv.reload, %2, !insn.addr !27
  %4 = inttoptr i64 %3 to i8*, !insn.addr !28
  %5 = load i8, i8* %4, align 1, !insn.addr !28
  %6 = xor i8 %5, 85
  store i8 %6, i8* %4, align 1, !insn.addr !29
  %indvars.iv.next = add nuw nsw i64 %indvars.iv.reload, 1
  %exitcond = icmp eq i64 %indvars.iv.next, %wide.trip.count
  store i64 %indvars.iv.next, i64* %indvars.iv.reg2mem, !insn.addr !26
  store i64 %wide.trip.count, i64* %storemerge.lcssa.reg2mem, !insn.addr !26
  br i1 %exitcond, label %dec_label_pc_11af, label %dec_label_pc_1181, !insn.addr !26

dec_label_pc_11af:                                ; preds = %dec_label_pc_1181, %dec_label_pc_1169
  %storemerge.lcssa.reload = load i64, i64* %storemerge.lcssa.reg2mem
  ret i64 %storemerge.lcssa.reload, !insn.addr !30

; uselistorder directives
  uselistorder i64* %indvars.iv.reg2mem, { 2, 0, 1 }
  uselistorder label %dec_label_pc_1181, { 1, 0 }
}

define i64 @sha256(i64* %arg1, i64 %arg2) local_unnamed_addr {
dec_label_pc_11b3:
  %storemerge.lcssa.reg2mem = alloca i64, !insn.addr !31
  %indvars.iv.reg2mem = alloca i64, !insn.addr !31
  %0 = trunc i64 %arg2 to i32, !insn.addr !32
  %1 = icmp sgt i32 %0, 0, !insn.addr !33
  store i64 0, i64* %storemerge.lcssa.reg2mem, !insn.addr !33
  br i1 %1, label %dec_label_pc_11cb.preheader, label %dec_label_pc_11fb, !insn.addr !33

dec_label_pc_11cb.preheader:                      ; preds = %dec_label_pc_11b3
  %2 = ptrtoint i64* %arg1 to i64
  %wide.trip.count = and i64 %arg2, 4294967295
  store i64 0, i64* %indvars.iv.reg2mem
  br label %dec_label_pc_11cb

dec_label_pc_11cb:                                ; preds = %dec_label_pc_11cb.preheader, %dec_label_pc_11cb
  %indvars.iv.reload = load i64, i64* %indvars.iv.reg2mem
  %3 = add i64 %indvars.iv.reload, %2, !insn.addr !34
  %4 = inttoptr i64 %3 to i8*, !insn.addr !35
  %5 = load i8, i8* %4, align 1, !insn.addr !35
  %6 = add i8 %5, 16, !insn.addr !36
  store i8 %6, i8* %4, align 1, !insn.addr !37
  %indvars.iv.next = add nuw nsw i64 %indvars.iv.reload, 1
  %exitcond = icmp eq i64 %indvars.iv.next, %wide.trip.count
  store i64 %indvars.iv.next, i64* %indvars.iv.reg2mem, !insn.addr !33
  store i64 %wide.trip.count, i64* %storemerge.lcssa.reg2mem, !insn.addr !33
  br i1 %exitcond, label %dec_label_pc_11fb, label %dec_label_pc_11cb, !insn.addr !33

dec_label_pc_11fb:                                ; preds = %dec_label_pc_11cb, %dec_label_pc_11b3
  %storemerge.lcssa.reload = load i64, i64* %storemerge.lcssa.reg2mem
  ret i64 %storemerge.lcssa.reload, !insn.addr !38

; uselistorder directives
  uselistorder i64* %indvars.iv.reg2mem, { 2, 0, 1 }
  uselistorder label %dec_label_pc_11cb, { 1, 0 }
}

define i64 @function_bad() local_unnamed_addr {
dec_label_pc_11ff:
  %rax.0.reg2mem = alloca i64, !insn.addr !39
  %stack_var_-40 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !40
  store i64 6278066737626506568, i64* %stack_var_-40, align 8, !insn.addr !41
  %1 = bitcast i64* %stack_var_-40 to i8*, !insn.addr !42
  %2 = call i32 @strlen(i8* nonnull %1), !insn.addr !42
  %3 = zext i32 %2 to i64, !insn.addr !43
  %4 = call i64 @rc2_decrypt(i64* nonnull %stack_var_-40, i64 %3), !insn.addr !44
  %5 = call i64 @__readfsqword(i64 40), !insn.addr !45
  %6 = icmp eq i64 %0, %5, !insn.addr !45
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !46
  br i1 %6, label %dec_label_pc_126e, label %dec_label_pc_1269, !insn.addr !46

dec_label_pc_1269:                                ; preds = %dec_label_pc_11ff
  call void @__stack_chk_fail(), !insn.addr !47
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !47
  br label %dec_label_pc_126e, !insn.addr !47

dec_label_pc_126e:                                ; preds = %dec_label_pc_1269, %dec_label_pc_11ff
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !48
}

define i64 @function_good() local_unnamed_addr {
dec_label_pc_1270:
  %rax.0.reg2mem = alloca i64, !insn.addr !49
  %stack_var_-40 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !50
  store i64 6278066737626506568, i64* %stack_var_-40, align 8, !insn.addr !51
  %1 = bitcast i64* %stack_var_-40 to i8*, !insn.addr !52
  %2 = call i32 @strlen(i8* nonnull %1), !insn.addr !52
  %3 = zext i32 %2 to i64, !insn.addr !53
  %4 = call i64 @sha256(i64* nonnull %stack_var_-40, i64 %3), !insn.addr !54
  %5 = call i64 @__readfsqword(i64 40), !insn.addr !55
  %6 = icmp eq i64 %0, %5, !insn.addr !55
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !56
  br i1 %6, label %dec_label_pc_12df, label %dec_label_pc_12da, !insn.addr !56

dec_label_pc_12da:                                ; preds = %dec_label_pc_1270
  call void @__stack_chk_fail(), !insn.addr !57
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !57
  br label %dec_label_pc_12df, !insn.addr !57

dec_label_pc_12df:                                ; preds = %dec_label_pc_12da, %dec_label_pc_1270
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !58

; uselistorder directives
  uselistorder void ()* @__stack_chk_fail, { 1, 0, 2 }
  uselistorder i32 (i8*)* @strlen, { 1, 0, 2 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_12e1:
  %0 = call i64 @function_bad(), !insn.addr !59
  %1 = call i64 @function_good(), !insn.addr !60
  ret i64 0, !insn.addr !61

; uselistorder directives
  uselistorder i64 0, { 7, 0, 1, 3, 2, 5, 4, 10, 8, 6, 11, 9 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_1304:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !62

; uselistorder directives
  uselistorder i32 1, { 1, 9, 2, 10, 3, 5, 4, 7, 6, 0, 11, 8 }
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
!25 = !{i64 4522}
!26 = !{i64 4525}
!27 = !{i64 4491}
!28 = !{i64 4494}
!29 = !{i64 4513}
!30 = !{i64 4530}
!31 = !{i64 4531}
!32 = !{i64 4598}
!33 = !{i64 4601}
!34 = !{i64 4565}
!35 = !{i64 4568}
!36 = !{i64 4571}
!37 = !{i64 4589}
!38 = !{i64 4606}
!39 = !{i64 4607}
!40 = !{i64 4619}
!41 = !{i64 4654}
!42 = !{i64 4676}
!43 = !{i64 4687}
!44 = !{i64 4692}
!45 = !{i64 4702}
!46 = !{i64 4711}
!47 = !{i64 4713}
!48 = !{i64 4719}
!49 = !{i64 4720}
!50 = !{i64 4732}
!51 = !{i64 4767}
!52 = !{i64 4789}
!53 = !{i64 4800}
!54 = !{i64 4805}
!55 = !{i64 4815}
!56 = !{i64 4824}
!57 = !{i64 4826}
!58 = !{i64 4832}
!59 = !{i64 4846}
!60 = !{i64 4856}
!61 = !{i64 4867}
!62 = !{i64 4880}
