source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

@global_var_4010 = global i64 0
@global_var_2004 = constant [17 x i8] c"Weak crypto used\00"
@global_var_2015 = constant [19 x i8] c"Strong crypto used\00"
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
  %0 = call i32 @puts(i8* %s), !insn.addr !7
  ret i32 %0, !insn.addr !7
}

define i32 @function_1080(i8* %s) local_unnamed_addr {
dec_label_pc_1080:
  %0 = call i32 @strlen(i8* %s), !insn.addr !8
  ret i32 %0, !insn.addr !8
}

define void @function_1090() local_unnamed_addr {
dec_label_pc_1090:
  call void @__stack_chk_fail(), !insn.addr !9
  ret void, !insn.addr !9
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_10a0:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !10
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !10
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !10
  %3 = call i32 @__libc_start_main(i64 4855, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !10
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

define i64 @des_set_odd_parity(i64* %arg1) local_unnamed_addr {
dec_label_pc_1189:
  %0 = ptrtoint i64* %arg1 to i64
  %1 = bitcast i64* %arg1 to i8*, !insn.addr !25
  store i8 1, i8* %1, align 1, !insn.addr !25
  %2 = add i64 %0, 1, !insn.addr !26
  %3 = inttoptr i64 %2 to i8*, !insn.addr !27
  store i8 2, i8* %3, align 1, !insn.addr !27
  %4 = add i64 %0, 2, !insn.addr !28
  %5 = inttoptr i64 %4 to i8*, !insn.addr !29
  store i8 3, i8* %5, align 1, !insn.addr !29
  %6 = add i64 %0, 3, !insn.addr !30
  %7 = inttoptr i64 %6 to i8*, !insn.addr !31
  store i8 4, i8* %7, align 1, !insn.addr !31
  %8 = add i64 %0, 4, !insn.addr !32
  %9 = inttoptr i64 %8 to i8*, !insn.addr !33
  store i8 5, i8* %9, align 1, !insn.addr !33
  %10 = add i64 %0, 5, !insn.addr !34
  %11 = inttoptr i64 %10 to i8*, !insn.addr !35
  store i8 6, i8* %11, align 1, !insn.addr !35
  %12 = add i64 %0, 6, !insn.addr !36
  %13 = inttoptr i64 %12 to i8*, !insn.addr !37
  store i8 7, i8* %13, align 1, !insn.addr !37
  %14 = add i64 %0, 7, !insn.addr !38
  %15 = inttoptr i64 %14 to i8*, !insn.addr !39
  store i8 8, i8* %15, align 1, !insn.addr !39
  ret i64 %14, !insn.addr !40

; uselistorder directives
  uselistorder i64 %14, { 1, 0 }
}

define i64 @sha256(i64* %arg1, i64 %arg2, i64* %arg3) local_unnamed_addr {
dec_label_pc_11ec:
  %storemerge1.reg2mem = alloca i32, !insn.addr !41
  %indvars.iv.reg2mem = alloca i64, !insn.addr !41
  %0 = ptrtoint i64* %arg3 to i64
  store i64 0, i64* %indvars.iv.reg2mem
  store i32 0, i32* %storemerge1.reg2mem
  br label %dec_label_pc_1208

dec_label_pc_1208:                                ; preds = %dec_label_pc_1208, %dec_label_pc_11ec
  %storemerge1.reload = load i32, i32* %storemerge1.reg2mem
  %indvars.iv.reload = load i64, i64* %indvars.iv.reg2mem
  %1 = add i64 %indvars.iv.reload, %0, !insn.addr !42
  %2 = trunc i32 %storemerge1.reload to i8
  %3 = add i8 %2, 1, !insn.addr !43
  %4 = inttoptr i64 %1 to i8*, !insn.addr !43
  store i8 %3, i8* %4, align 1, !insn.addr !43
  %indvars.iv.next = add nuw nsw i64 %indvars.iv.reload, 1
  %5 = add nuw nsw i32 %storemerge1.reload, 1, !insn.addr !44
  %exitcond = icmp eq i64 %indvars.iv.next, 32
  store i64 %indvars.iv.next, i64* %indvars.iv.reg2mem, !insn.addr !45
  store i32 %5, i32* %storemerge1.reg2mem, !insn.addr !45
  br i1 %exitcond, label %dec_label_pc_1229, label %dec_label_pc_1208, !insn.addr !45

dec_label_pc_1229:                                ; preds = %dec_label_pc_1208
  ret i64 %1, !insn.addr !46

; uselistorder directives
  uselistorder i64* %indvars.iv.reg2mem, { 1, 0, 2 }
  uselistorder i32* %storemerge1.reg2mem, { 1, 0, 2 }
}

define i64 @function_bad() local_unnamed_addr {
dec_label_pc_122d:
  %rax.0.reg2mem = alloca i64, !insn.addr !47
  %stack_var_-24 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !48
  store i64 0, i64* %stack_var_-24, align 8, !insn.addr !49
  %1 = call i64 @des_set_odd_parity(i64* nonnull %stack_var_-24), !insn.addr !50
  %2 = call i32 @puts(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @global_var_2004, i64 0, i64 0)), !insn.addr !51
  %3 = call i64 @__readfsqword(i64 40), !insn.addr !52
  %4 = icmp eq i64 %0, %3, !insn.addr !52
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !53
  br i1 %4, label %dec_label_pc_1280, label %dec_label_pc_127b, !insn.addr !53

dec_label_pc_127b:                                ; preds = %dec_label_pc_122d
  call void @__stack_chk_fail(), !insn.addr !54
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !54
  br label %dec_label_pc_1280, !insn.addr !54

dec_label_pc_1280:                                ; preds = %dec_label_pc_127b, %dec_label_pc_122d
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !55
}

define i64 @function_good() local_unnamed_addr {
dec_label_pc_1282:
  %rax.0.reg2mem = alloca i64, !insn.addr !56
  %stack_var_-56 = alloca i64, align 8
  %stack_var_-66 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !57
  store i64 8386094071696024948, i64* %stack_var_-66, align 8, !insn.addr !58
  %1 = bitcast i64* %stack_var_-66 to i8*, !insn.addr !59
  %2 = call i32 @strlen(i8* nonnull %1), !insn.addr !59
  %3 = zext i32 %2 to i64, !insn.addr !60
  %4 = call i64 @sha256(i64* nonnull %stack_var_-66, i64 %3, i64* nonnull %stack_var_-56), !insn.addr !61
  %5 = call i32 @puts(i8* getelementptr inbounds ([19 x i8], [19 x i8]* @global_var_2015, i64 0, i64 0)), !insn.addr !62
  %6 = call i64 @__readfsqword(i64 40), !insn.addr !63
  %7 = icmp eq i64 %0, %6, !insn.addr !63
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !64
  br i1 %7, label %dec_label_pc_12f5, label %dec_label_pc_12f0, !insn.addr !64

dec_label_pc_12f0:                                ; preds = %dec_label_pc_1282
  call void @__stack_chk_fail(), !insn.addr !65
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !65
  br label %dec_label_pc_12f5, !insn.addr !65

dec_label_pc_12f5:                                ; preds = %dec_label_pc_12f0, %dec_label_pc_1282
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !66

; uselistorder directives
  uselistorder void ()* @__stack_chk_fail, { 1, 0, 2 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_12f7:
  %0 = call i64 @function_bad(), !insn.addr !67
  %1 = call i64 @function_good(), !insn.addr !68
  ret i64 0, !insn.addr !69

; uselistorder directives
  uselistorder i64 0, { 4, 0, 6, 7, 1, 8, 9, 11, 2, 12, 5, 3, 13, 10 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_131c:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !70

; uselistorder directives
  uselistorder i32 1, { 1, 8, 7, 2, 9, 3, 11, 5, 4, 0, 10, 6 }
}

declare i32 @puts(i8*) local_unnamed_addr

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
!25 = !{i64 4505}
!26 = !{i64 4512}
!27 = !{i64 4516}
!28 = !{i64 4523}
!29 = !{i64 4527}
!30 = !{i64 4534}
!31 = !{i64 4538}
!32 = !{i64 4545}
!33 = !{i64 4549}
!34 = !{i64 4556}
!35 = !{i64 4560}
!36 = !{i64 4567}
!37 = !{i64 4571}
!38 = !{i64 4578}
!39 = !{i64 4582}
!40 = !{i64 4587}
!41 = !{i64 4588}
!42 = !{i64 4631}
!43 = !{i64 4637}
!44 = !{i64 4639}
!45 = !{i64 4647}
!46 = !{i64 4652}
!47 = !{i64 4653}
!48 = !{i64 4665}
!49 = !{i64 4680}
!50 = !{i64 4695}
!51 = !{i64 4710}
!52 = !{i64 4720}
!53 = !{i64 4729}
!54 = !{i64 4731}
!55 = !{i64 4737}
!56 = !{i64 4738}
!57 = !{i64 4750}
!58 = !{i64 4775}
!59 = !{i64 4792}
!60 = !{i64 4807}
!61 = !{i64 4812}
!62 = !{i64 4827}
!63 = !{i64 4837}
!64 = !{i64 4846}
!65 = !{i64 4848}
!66 = !{i64 4854}
!67 = !{i64 4868}
!68 = !{i64 4878}
!69 = !{i64 4889}
!70 = !{i64 4904}
