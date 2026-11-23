source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

@global_var_4010 = global i64 0
@global_var_2004 = constant [8 x i8] c"default\00"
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

define void @function_1070(i64* %ptr) local_unnamed_addr {
dec_label_pc_1070:
  call void @free(i64* %ptr), !insn.addr !7
  ret void, !insn.addr !7
}

define i64* @function_1080(i64* %dest, i64* %src, i32 %n) local_unnamed_addr {
dec_label_pc_1080:
  %0 = call i64* @memcpy(i64* %dest, i64* %src, i32 %n), !insn.addr !8
  ret i64* %0, !insn.addr !8
}

define i64* @function_1090(i32 %size) local_unnamed_addr {
dec_label_pc_1090:
  %0 = call i64* @malloc(i32 %size), !insn.addr !9
  ret i64* %0, !insn.addr !9
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_10a0:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !10
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !10
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !10
  %3 = call i32 @__libc_start_main(i64 4681, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !10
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

define i64 @function_bad(i64 %arg1) local_unnamed_addr {
dec_label_pc_1189:
  %rax.0.reg2mem = alloca i64, !insn.addr !25
  %0 = call i64* @malloc(i32 100), !insn.addr !26
  %1 = ptrtoint i64* %0 to i64, !insn.addr !26
  %2 = icmp eq i64* %0, null, !insn.addr !27
  store i64 %1, i64* %rax.0.reg2mem, !insn.addr !28
  br i1 %2, label %dec_label_pc_11e2, label %dec_label_pc_11ae, !insn.addr !28

dec_label_pc_11ae:                                ; preds = %dec_label_pc_1189
  store i64 8386094071696024948, i64* %0, align 8, !insn.addr !29
  %3 = add i64 %1, 8, !insn.addr !30
  %4 = inttoptr i64 %3 to i16*, !insn.addr !30
  store i16 97, i16* %4, align 2, !insn.addr !30
  %5 = load i64, i64* %0, align 8, !insn.addr !31
  %6 = inttoptr i64 %arg1 to i64*, !insn.addr !32
  store i64 %5, i64* %6, align 8, !insn.addr !32
  call void @free(i64* nonnull %0), !insn.addr !33
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !34
  br label %dec_label_pc_11e2, !insn.addr !34

dec_label_pc_11e2:                                ; preds = %dec_label_pc_1189, %dec_label_pc_11ae
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !35

; uselistorder directives
  uselistorder i64 %1, { 1, 0 }
  uselistorder label %dec_label_pc_11e2, { 1, 0 }
}

define i64 @function_good(i64 %arg1) local_unnamed_addr {
dec_label_pc_11e4:
  %rax.0.reg2mem = alloca i64, !insn.addr !36
  %0 = call i64* @malloc(i32 100), !insn.addr !37
  %1 = ptrtoint i64* %0 to i64, !insn.addr !37
  %2 = icmp eq i64* %0, null, !insn.addr !38
  store i64 %1, i64* %rax.0.reg2mem, !insn.addr !39
  br i1 %2, label %dec_label_pc_1247, label %dec_label_pc_1209, !insn.addr !39

dec_label_pc_1209:                                ; preds = %dec_label_pc_11e4
  store i64 8386094071696024948, i64* %0, align 8, !insn.addr !40
  %3 = add i64 %1, 8, !insn.addr !41
  %4 = inttoptr i64 %3 to i16*, !insn.addr !41
  store i16 97, i16* %4, align 2, !insn.addr !41
  %5 = inttoptr i64 %arg1 to i64*, !insn.addr !42
  %6 = call i64* @memcpy(i64* %5, i64* nonnull %0, i32 100), !insn.addr !42
  call void @free(i64* nonnull %0), !insn.addr !43
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !44
  br label %dec_label_pc_1247, !insn.addr !44

dec_label_pc_1247:                                ; preds = %dec_label_pc_11e4, %dec_label_pc_1209
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !45

; uselistorder directives
  uselistorder i64 %1, { 1, 0 }
  uselistorder label %dec_label_pc_1247, { 1, 0 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_1249:
  %storemerge.reg2mem = alloca i64, !insn.addr !46
  %0 = call i64* @malloc(i32 150), !insn.addr !47
  %1 = icmp eq i64* %0, null, !insn.addr !48
  %2 = icmp eq i1 %1, false, !insn.addr !49
  store i64 1, i64* %storemerge.reg2mem, !insn.addr !49
  br i1 %2, label %dec_label_pc_1278, label %dec_label_pc_12bf, !insn.addr !49

dec_label_pc_1278:                                ; preds = %dec_label_pc_1249
  %3 = trunc i64 %argc to i32, !insn.addr !50
  %4 = icmp slt i32 %3, 2, !insn.addr !51
  br i1 %4, label %dec_label_pc_1293, label %dec_label_pc_127e, !insn.addr !51

dec_label_pc_127e:                                ; preds = %dec_label_pc_1278
  %5 = ptrtoint i8** %argv to i64, !insn.addr !52
  %6 = add i64 %5, 8, !insn.addr !53
  %7 = inttoptr i64 %6 to i64*, !insn.addr !54
  %8 = load i64, i64* %7, align 8, !insn.addr !54
  %9 = call i64 @function_bad(i64 %8), !insn.addr !55
  br label %dec_label_pc_12a2, !insn.addr !56

dec_label_pc_1293:                                ; preds = %dec_label_pc_1278
  %10 = call i64 @function_bad(i64 ptrtoint ([8 x i8]* @global_var_2004 to i64)), !insn.addr !57
  br label %dec_label_pc_12a2, !insn.addr !57

dec_label_pc_12a2:                                ; preds = %dec_label_pc_1293, %dec_label_pc_127e
  %11 = ptrtoint i64* %0 to i64, !insn.addr !47
  %12 = call i64 @function_good(i64 %11), !insn.addr !58
  call void @free(i64* %0), !insn.addr !59
  store i64 0, i64* %storemerge.reg2mem, !insn.addr !60
  br label %dec_label_pc_12bf, !insn.addr !60

dec_label_pc_12bf:                                ; preds = %dec_label_pc_1249, %dec_label_pc_12a2
  %storemerge.reload = load i64, i64* %storemerge.reg2mem
  ret i64 %storemerge.reload, !insn.addr !61

; uselistorder directives
  uselistorder i64* %0, { 0, 2, 1 }
  uselistorder i64* %storemerge.reg2mem, { 0, 2, 1 }
  uselistorder i64 0, { 0, 4, 2, 1, 5, 3 }
  uselistorder void (i64*)* @free, { 2, 1, 0, 3 }
  uselistorder i64 (i64)* @function_bad, { 1, 0 }
  uselistorder i64* (i32)* @malloc, { 2, 1, 0, 3 }
  uselistorder label %dec_label_pc_12bf, { 1, 0 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_12c4:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !62

; uselistorder directives
  uselistorder i32 1, { 1, 2, 3, 4, 0, 6, 5 }
}

declare void @free(i64*) local_unnamed_addr

declare i64* @memcpy(i64*, i64*, i32) local_unnamed_addr

declare i64* @malloc(i32) local_unnamed_addr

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
!26 = !{i64 4510}
!27 = !{i64 4519}
!28 = !{i64 4524}
!29 = !{i64 4540}
!30 = !{i64 4543}
!31 = !{i64 4553}
!32 = !{i64 4560}
!33 = !{i64 4570}
!34 = !{i64 4575}
!35 = !{i64 4579}
!36 = !{i64 4580}
!37 = !{i64 4601}
!38 = !{i64 4610}
!39 = !{i64 4615}
!40 = !{i64 4631}
!41 = !{i64 4634}
!42 = !{i64 4659}
!43 = !{i64 4671}
!44 = !{i64 4676}
!45 = !{i64 4680}
!46 = !{i64 4681}
!47 = !{i64 4705}
!48 = !{i64 4714}
!49 = !{i64 4719}
!50 = !{i64 4728}
!51 = !{i64 4732}
!52 = !{i64 4734}
!53 = !{i64 4738}
!54 = !{i64 4742}
!55 = !{i64 4748}
!56 = !{i64 4753}
!57 = !{i64 4765}
!58 = !{i64 4777}
!59 = !{i64 4789}
!60 = !{i64 4794}
!61 = !{i64 4800}
!62 = !{i64 4816}
