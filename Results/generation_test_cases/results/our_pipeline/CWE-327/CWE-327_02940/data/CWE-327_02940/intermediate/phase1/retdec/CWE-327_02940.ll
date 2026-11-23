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
  %3 = call i32 @__libc_start_main(i64 4913, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !10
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

define i64 @sha1_init(i64* %arg1) local_unnamed_addr {
dec_label_pc_1189:
  %0 = call i64* @memset(i64* %arg1, i32 0, i32 20), !insn.addr !25
  %1 = ptrtoint i64* %0 to i64, !insn.addr !25
  ret i64 %1, !insn.addr !26
}

define i64 @sha256_init(i64* %arg1) local_unnamed_addr {
dec_label_pc_11b2:
  %0 = call i64* @memset(i64* %arg1, i32 0, i32 32), !insn.addr !27
  %1 = ptrtoint i64* %0 to i64, !insn.addr !27
  ret i64 %1, !insn.addr !28
}

define i64 @function_bad() local_unnamed_addr {
dec_label_pc_11db:
  %rax.0.reg2mem = alloca i64, !insn.addr !29
  %storemerge.off07.reg2mem = alloca i8, !insn.addr !29
  %storemerge.off038.reg2mem = alloca i32, !insn.addr !29
  %indvars.iv.reg2mem = alloca i64, !insn.addr !29
  %stack_var_-56 = alloca i64, align 8
  %stack_var_-71 = alloca i64, align 8
  %stack_var_-8 = alloca i64, align 8
  %0 = ptrtoint i64* %stack_var_-8 to i64, !insn.addr !30
  %1 = call i64 @__readfsqword(i64 40), !insn.addr !31
  store i64 8532478965287118195, i64* %stack_var_-71, align 8, !insn.addr !32
  %2 = call i64 @sha1_init(i64* nonnull %stack_var_-56), !insn.addr !33
  %3 = bitcast i64* %stack_var_-71 to i8*, !insn.addr !34
  %4 = add i64 %0, -63
  %5 = add i64 %0, -48
  store i64 0, i64* %indvars.iv.reg2mem
  store i32 0, i32* %storemerge.off038.reg2mem
  store i8 0, i8* %storemerge.off07.reg2mem
  br label %dec_label_pc_1228

dec_label_pc_1228:                                ; preds = %dec_label_pc_1228, %dec_label_pc_11db
  %storemerge.off07.reload = load i8, i8* %storemerge.off07.reg2mem
  %storemerge.off038.reload = load i32, i32* %storemerge.off038.reg2mem
  %indvars.iv.reload = load i64, i64* %indvars.iv.reg2mem
  %6 = call i32 @strlen(i8* nonnull %3), !insn.addr !34
  %7 = sext i32 %6 to i64, !insn.addr !34
  %8 = urem i64 %indvars.iv.reload, %7
  %9 = add i64 %4, %8, !insn.addr !35
  %10 = inttoptr i64 %9 to i8*, !insn.addr !35
  %11 = load i8, i8* %10, align 1, !insn.addr !35
  %12 = xor i8 %11, %storemerge.off07.reload, !insn.addr !36
  %13 = add i64 %5, %indvars.iv.reload, !insn.addr !37
  %14 = inttoptr i64 %13 to i8*, !insn.addr !37
  store i8 %12, i8* %14, align 1, !insn.addr !37
  %indvars.iv.next = add nuw nsw i64 %indvars.iv.reload, 1
  %15 = add nuw nsw i32 %storemerge.off038.reload, 1, !insn.addr !38
  %extract.t = trunc i32 %15 to i8
  %exitcond = icmp eq i64 %indvars.iv.next, 20
  store i64 %indvars.iv.next, i64* %indvars.iv.reg2mem, !insn.addr !39
  store i32 %15, i32* %storemerge.off038.reg2mem, !insn.addr !39
  store i8 %extract.t, i8* %storemerge.off07.reg2mem, !insn.addr !39
  br i1 %exitcond, label %dec_label_pc_126b, label %dec_label_pc_1228, !insn.addr !39

dec_label_pc_126b:                                ; preds = %dec_label_pc_1228
  %16 = call i64 @__readfsqword(i64 40), !insn.addr !40
  %17 = icmp eq i64 %1, %16, !insn.addr !40
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !41
  br i1 %17, label %dec_label_pc_1280, label %dec_label_pc_127b, !insn.addr !41

dec_label_pc_127b:                                ; preds = %dec_label_pc_126b
  call void @__stack_chk_fail(), !insn.addr !42
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !42
  br label %dec_label_pc_1280, !insn.addr !42

dec_label_pc_1280:                                ; preds = %dec_label_pc_127b, %dec_label_pc_126b
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !43

; uselistorder directives
  uselistorder i64 %indvars.iv.reload, { 0, 2, 1 }
  uselistorder i64 %0, { 1, 0 }
  uselistorder i64* %indvars.iv.reg2mem, { 1, 0, 2 }
  uselistorder i32* %storemerge.off038.reg2mem, { 1, 0, 2 }
  uselistorder i8* %storemerge.off07.reg2mem, { 1, 0, 2 }
}

define i64 @function_good() local_unnamed_addr {
dec_label_pc_1286:
  %rax.0.reg2mem = alloca i64, !insn.addr !44
  %storemerge.off07.reg2mem = alloca i8, !insn.addr !44
  %storemerge.off038.reg2mem = alloca i32, !insn.addr !44
  %indvars.iv.reg2mem = alloca i64, !insn.addr !44
  %stack_var_-72 = alloca i64, align 8
  %stack_var_-87 = alloca i64, align 8
  %stack_var_-8 = alloca i64, align 8
  %0 = ptrtoint i64* %stack_var_-8 to i64, !insn.addr !45
  %1 = call i64 @__readfsqword(i64 40), !insn.addr !46
  store i64 8532478965287118195, i64* %stack_var_-87, align 8, !insn.addr !47
  %2 = call i64 @sha256_init(i64* nonnull %stack_var_-72), !insn.addr !48
  %3 = bitcast i64* %stack_var_-87 to i8*, !insn.addr !49
  %4 = add i64 %0, -79
  %5 = add i64 %0, -64
  store i64 0, i64* %indvars.iv.reg2mem
  store i32 0, i32* %storemerge.off038.reg2mem
  store i8 0, i8* %storemerge.off07.reg2mem
  br label %dec_label_pc_12d3

dec_label_pc_12d3:                                ; preds = %dec_label_pc_12d3, %dec_label_pc_1286
  %storemerge.off07.reload = load i8, i8* %storemerge.off07.reg2mem
  %storemerge.off038.reload = load i32, i32* %storemerge.off038.reg2mem
  %indvars.iv.reload = load i64, i64* %indvars.iv.reg2mem
  %6 = call i32 @strlen(i8* nonnull %3), !insn.addr !49
  %7 = sext i32 %6 to i64, !insn.addr !49
  %8 = urem i64 %indvars.iv.reload, %7
  %9 = add i64 %4, %8, !insn.addr !50
  %10 = inttoptr i64 %9 to i8*, !insn.addr !50
  %11 = load i8, i8* %10, align 1, !insn.addr !50
  %12 = xor i8 %11, %storemerge.off07.reload, !insn.addr !51
  %13 = add i64 %5, %indvars.iv.reload, !insn.addr !52
  %14 = inttoptr i64 %13 to i8*, !insn.addr !52
  store i8 %12, i8* %14, align 1, !insn.addr !52
  %indvars.iv.next = add nuw nsw i64 %indvars.iv.reload, 1
  %15 = add nuw nsw i32 %storemerge.off038.reload, 1, !insn.addr !53
  %extract.t = trunc i32 %15 to i8
  %exitcond = icmp eq i64 %indvars.iv.next, 32
  store i64 %indvars.iv.next, i64* %indvars.iv.reg2mem, !insn.addr !54
  store i32 %15, i32* %storemerge.off038.reg2mem, !insn.addr !54
  store i8 %extract.t, i8* %storemerge.off07.reg2mem, !insn.addr !54
  br i1 %exitcond, label %dec_label_pc_1316, label %dec_label_pc_12d3, !insn.addr !54

dec_label_pc_1316:                                ; preds = %dec_label_pc_12d3
  %16 = call i64 @__readfsqword(i64 40), !insn.addr !55
  %17 = icmp eq i64 %1, %16, !insn.addr !55
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !56
  br i1 %17, label %dec_label_pc_132b, label %dec_label_pc_1326, !insn.addr !56

dec_label_pc_1326:                                ; preds = %dec_label_pc_1316
  call void @__stack_chk_fail(), !insn.addr !57
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !57
  br label %dec_label_pc_132b, !insn.addr !57

dec_label_pc_132b:                                ; preds = %dec_label_pc_1326, %dec_label_pc_1316
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !58

; uselistorder directives
  uselistorder i64 %indvars.iv.reload, { 0, 2, 1 }
  uselistorder i64 %0, { 1, 0 }
  uselistorder i64* %indvars.iv.reg2mem, { 1, 0, 2 }
  uselistorder i32* %storemerge.off038.reg2mem, { 1, 0, 2 }
  uselistorder i8* %storemerge.off07.reg2mem, { 1, 0, 2 }
  uselistorder void ()* @__stack_chk_fail, { 1, 0, 2 }
  uselistorder i32 (i8*)* @strlen, { 1, 0, 2 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_1331:
  %0 = call i64 @function_bad(), !insn.addr !59
  %1 = call i64 @function_good(), !insn.addr !60
  ret i64 0, !insn.addr !61

; uselistorder directives
  uselistorder i64 0, { 5, 0, 1, 2, 3, 8, 6, 4, 9, 7 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_1354:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !62

; uselistorder directives
  uselistorder i32 1, { 1, 18, 13, 12, 11, 5, 4, 3, 2, 19, 16, 15, 14, 9, 8, 7, 6, 0, 17, 10 }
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
!25 = !{i64 4522}
!26 = !{i64 4529}
!27 = !{i64 4563}
!28 = !{i64 4570}
!29 = !{i64 4571}
!30 = !{i64 4576}
!31 = !{i64 4584}
!32 = !{i64 4609}
!33 = !{i64 4634}
!34 = !{i64 4661}
!35 = !{i64 4686}
!36 = !{i64 4694}
!37 = !{i64 4701}
!38 = !{i64 4705}
!39 = !{i64 4713}
!40 = !{i64 4720}
!41 = !{i64 4729}
!42 = !{i64 4731}
!43 = !{i64 4741}
!44 = !{i64 4742}
!45 = !{i64 4747}
!46 = !{i64 4755}
!47 = !{i64 4780}
!48 = !{i64 4805}
!49 = !{i64 4832}
!50 = !{i64 4857}
!51 = !{i64 4865}
!52 = !{i64 4872}
!53 = !{i64 4876}
!54 = !{i64 4884}
!55 = !{i64 4891}
!56 = !{i64 4900}
!57 = !{i64 4902}
!58 = !{i64 4912}
!59 = !{i64 4926}
!60 = !{i64 4936}
!61 = !{i64 4947}
!62 = !{i64 4960}
