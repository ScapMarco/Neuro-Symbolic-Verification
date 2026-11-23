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
  %3 = call i32 @__libc_start_main(i64 4958, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !10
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

define i64 @ripemd160_init(i64* %arg1) local_unnamed_addr {
dec_label_pc_1189:
  %0 = call i64* @memset(i64* %arg1, i32 0, i32 20), !insn.addr !25
  %1 = ptrtoint i64* %0 to i64, !insn.addr !25
  ret i64 %1, !insn.addr !26
}

define i64 @sha256(i64* %arg1, i64 %arg2, i64* %arg3) local_unnamed_addr {
dec_label_pc_11b2:
  %storemerge.lcssa.reg2mem = alloca i64, !insn.addr !27
  %storemerge2.reg2mem = alloca i64, !insn.addr !27
  %0 = ptrtoint i64* %arg3 to i64
  %1 = ptrtoint i64* %arg1 to i64
  %2 = call i64* @memset(i64* %arg3, i32 0, i32 32), !insn.addr !28
  %3 = icmp eq i64 %arg2, 0, !insn.addr !29
  store i64 0, i64* %storemerge2.reg2mem, !insn.addr !30
  store i64 0, i64* %storemerge.lcssa.reg2mem, !insn.addr !30
  br i1 %3, label %dec_label_pc_121b, label %dec_label_pc_11ea, !insn.addr !30

dec_label_pc_11ea:                                ; preds = %dec_label_pc_11b2, %dec_label_pc_11ea
  %storemerge2.reload = load i64, i64* %storemerge2.reg2mem
  %4 = add i64 %storemerge2.reload, %1, !insn.addr !31
  %5 = add i64 %storemerge2.reload, %0, !insn.addr !32
  %6 = inttoptr i64 %4 to i8*, !insn.addr !33
  %7 = load i8, i8* %6, align 1, !insn.addr !33
  %8 = inttoptr i64 %5 to i8*, !insn.addr !34
  store i8 %7, i8* %8, align 1, !insn.addr !34
  %9 = add nuw nsw i64 %storemerge2.reload, 1, !insn.addr !35
  %10 = icmp ult i64 %9, %arg2, !insn.addr !29
  %11 = icmp ult i64 %9, 32
  %or.cond = icmp eq i1 %10, %11
  store i64 %9, i64* %storemerge2.reg2mem, !insn.addr !30
  store i64 %9, i64* %storemerge.lcssa.reg2mem, !insn.addr !30
  br i1 %or.cond, label %dec_label_pc_11ea, label %dec_label_pc_121b, !insn.addr !30

dec_label_pc_121b:                                ; preds = %dec_label_pc_11ea, %dec_label_pc_11b2
  %storemerge.lcssa.reload = load i64, i64* %storemerge.lcssa.reg2mem
  ret i64 %storemerge.lcssa.reload, !insn.addr !36

; uselistorder directives
  uselistorder i64 %9, { 0, 1, 3, 2 }
  uselistorder i64 %storemerge2.reload, { 0, 2, 1 }
  uselistorder i64* %storemerge2.reg2mem, { 2, 0, 1 }
  uselistorder i64* (i64*, i32, i32)* @memset, { 1, 0, 2 }
  uselistorder i64 %arg2, { 1, 0 }
  uselistorder label %dec_label_pc_11ea, { 1, 0 }
}

define i64 @function_bad() local_unnamed_addr {
dec_label_pc_121e:
  %rax.0.reg2mem = alloca i64, !insn.addr !37
  %indvars.iv.reg2mem = alloca i64, !insn.addr !37
  %stack_var_-88 = alloca i64, align 8
  %stack_var_-56 = alloca i64, align 8
  %stack_var_-8 = alloca i64, align 8
  %0 = ptrtoint i64* %stack_var_-8 to i64, !insn.addr !38
  %1 = call i64 @__readfsqword(i64 40), !insn.addr !39
  store i64 8386094071696024948, i64* %stack_var_-56, align 8, !insn.addr !40
  %2 = call i64 @ripemd160_init(i64* nonnull %stack_var_-88), !insn.addr !41
  %3 = bitcast i64* %stack_var_-56 to i8*, !insn.addr !42
  %4 = add i64 %0, -48
  %5 = add i64 %0, -80
  store i64 0, i64* %indvars.iv.reg2mem
  br label %dec_label_pc_1279

dec_label_pc_1279:                                ; preds = %dec_label_pc_1279, %dec_label_pc_121e
  %indvars.iv.reload = load i64, i64* %indvars.iv.reg2mem
  %6 = call i32 @strlen(i8* nonnull %3), !insn.addr !42
  %7 = sext i32 %6 to i64, !insn.addr !42
  %8 = urem i64 %indvars.iv.reload, %7
  %9 = add i64 %4, %8, !insn.addr !43
  %10 = inttoptr i64 %9 to i8*, !insn.addr !43
  %11 = load i8, i8* %10, align 1, !insn.addr !43
  %12 = add i64 %5, %indvars.iv.reload, !insn.addr !44
  %13 = inttoptr i64 %12 to i8*, !insn.addr !44
  store i8 %11, i8* %13, align 1, !insn.addr !44
  %indvars.iv.next = add nuw nsw i64 %indvars.iv.reload, 1
  %exitcond = icmp eq i64 %indvars.iv.next, 20
  store i64 %indvars.iv.next, i64* %indvars.iv.reg2mem, !insn.addr !45
  br i1 %exitcond, label %dec_label_pc_12b7, label %dec_label_pc_1279, !insn.addr !45

dec_label_pc_12b7:                                ; preds = %dec_label_pc_1279
  %14 = call i64 @__readfsqword(i64 40), !insn.addr !46
  %15 = icmp eq i64 %1, %14, !insn.addr !46
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !47
  br i1 %15, label %dec_label_pc_12cc, label %dec_label_pc_12c7, !insn.addr !47

dec_label_pc_12c7:                                ; preds = %dec_label_pc_12b7
  call void @__stack_chk_fail(), !insn.addr !48
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !48
  br label %dec_label_pc_12cc, !insn.addr !48

dec_label_pc_12cc:                                ; preds = %dec_label_pc_12c7, %dec_label_pc_12b7
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !49

; uselistorder directives
  uselistorder i64 %indvars.iv.reload, { 0, 2, 1 }
  uselistorder i64 %0, { 1, 0 }
  uselistorder i64* %indvars.iv.reg2mem, { 1, 0, 2 }
}

define i64 @function_good() local_unnamed_addr {
dec_label_pc_12d2:
  %rax.0.reg2mem = alloca i64, !insn.addr !50
  %stack_var_-56 = alloca i64, align 8
  %stack_var_-88 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !51
  store i64 8386094071696024948, i64* %stack_var_-88, align 8, !insn.addr !52
  %1 = bitcast i64* %stack_var_-88 to i8*, !insn.addr !53
  %2 = call i32 @strlen(i8* nonnull %1), !insn.addr !53
  %3 = sext i32 %2 to i64, !insn.addr !53
  %4 = call i64 @sha256(i64* nonnull %stack_var_-88, i64 %3, i64* nonnull %stack_var_-56), !insn.addr !54
  %5 = call i64 @__readfsqword(i64 40), !insn.addr !55
  %6 = icmp eq i64 %0, %5, !insn.addr !55
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !56
  br i1 %6, label %dec_label_pc_135c, label %dec_label_pc_1357, !insn.addr !56

dec_label_pc_1357:                                ; preds = %dec_label_pc_12d2
  call void @__stack_chk_fail(), !insn.addr !57
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !57
  br label %dec_label_pc_135c, !insn.addr !57

dec_label_pc_135c:                                ; preds = %dec_label_pc_1357, %dec_label_pc_12d2
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !58

; uselistorder directives
  uselistorder i32 (i8*)* @strlen, { 1, 0, 2 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_135e:
  %0 = call i64 @function_bad(), !insn.addr !59
  %1 = call i64 @function_good(), !insn.addr !60
  ret i64 0, !insn.addr !61

; uselistorder directives
  uselistorder i64 0, { 6, 0, 1, 2, 3, 4, 8, 10, 7, 5, 11, 9 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_1384:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !62

; uselistorder directives
  uselistorder i32 1, { 1, 9, 8, 2, 12, 11, 10, 4, 3, 6, 5, 0, 13, 7 }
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
!27 = !{i64 4530}
!28 = !{i64 4571}
!29 = !{i64 4622}
!30 = !{i64 4626}
!31 = !{i64 4594}
!32 = !{i64 4605}
!33 = !{i64 4608}
!34 = !{i64 4611}
!35 = !{i64 4613}
!36 = !{i64 4637}
!37 = !{i64 4638}
!38 = !{i64 4643}
!39 = !{i64 4651}
!40 = !{i64 4686}
!41 = !{i64 4715}
!42 = !{i64 4742}
!43 = !{i64 4767}
!44 = !{i64 4777}
!45 = !{i64 4789}
!46 = !{i64 4796}
!47 = !{i64 4805}
!48 = !{i64 4807}
!49 = !{i64 4817}
!50 = !{i64 4818}
!51 = !{i64 4830}
!52 = !{i64 4865}
!53 = !{i64 4908}
!54 = !{i64 4930}
!55 = !{i64 4940}
!56 = !{i64 4949}
!57 = !{i64 4951}
!58 = !{i64 4957}
!59 = !{i64 4971}
!60 = !{i64 4981}
!61 = !{i64 4992}
!62 = !{i64 5008}
