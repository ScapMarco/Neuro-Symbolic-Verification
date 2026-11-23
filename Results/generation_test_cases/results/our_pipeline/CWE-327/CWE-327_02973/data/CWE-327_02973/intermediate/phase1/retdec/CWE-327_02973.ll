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
  %3 = call i32 @__libc_start_main(i64 4921, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !10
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

define i64 @ripemd160_final(i64* %arg1, i64* %arg2, i64 %arg3) local_unnamed_addr {
dec_label_pc_1189:
  %0 = alloca i64
  %rax.0.reg2mem = alloca i64, !insn.addr !25
  %1 = load i64, i64* %0
  %2 = call i64* @memset(i64* %arg1, i32 0, i32 20), !insn.addr !26
  %3 = ptrtoint i64* %2 to i64, !insn.addr !26
  %4 = icmp eq i64 %arg3, 0, !insn.addr !27
  store i64 %3, i64* %rax.0.reg2mem, !insn.addr !28
  br i1 %4, label %dec_label_pc_11e0, label %dec_label_pc_11be, !insn.addr !28

dec_label_pc_11be:                                ; preds = %dec_label_pc_1189
  %5 = trunc i64 %1 to i8
  %6 = ptrtoint i64* %arg1 to i64
  %7 = ptrtoint i64* %arg2 to i64
  %8 = bitcast i64* %arg1 to i8*, !insn.addr !29
  store i8 %5, i8* %8, align 1, !insn.addr !29
  %9 = add i64 %7, 1, !insn.addr !30
  %10 = add i64 %6, 1, !insn.addr !31
  %11 = inttoptr i64 %9 to i8*, !insn.addr !32
  %12 = load i8, i8* %11, align 1, !insn.addr !32
  %13 = zext i8 %12 to i64, !insn.addr !32
  %14 = inttoptr i64 %10 to i8*, !insn.addr !33
  store i8 %12, i8* %14, align 1, !insn.addr !33
  store i64 %13, i64* %rax.0.reg2mem, !insn.addr !33
  br label %dec_label_pc_11e0, !insn.addr !33

dec_label_pc_11e0:                                ; preds = %dec_label_pc_11be, %dec_label_pc_1189
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !34

; uselistorder directives
  uselistorder i64* %arg1, { 0, 2, 1 }
}

define i64 @sha256_final(i64* %arg1, i64* %arg2, i64 %arg3) local_unnamed_addr {
dec_label_pc_11e3:
  %0 = alloca i64
  %rax.0.reg2mem = alloca i64, !insn.addr !35
  %1 = load i64, i64* %0
  %2 = call i64* @memset(i64* %arg1, i32 0, i32 32), !insn.addr !36
  %3 = ptrtoint i64* %2 to i64, !insn.addr !36
  %4 = icmp eq i64 %arg3, 0, !insn.addr !37
  store i64 %3, i64* %rax.0.reg2mem, !insn.addr !38
  br i1 %4, label %dec_label_pc_1264, label %dec_label_pc_1218, !insn.addr !38

dec_label_pc_1218:                                ; preds = %dec_label_pc_11e3
  %5 = ptrtoint i64* %arg2 to i64
  %6 = ptrtoint i64* %arg1 to i64
  %7 = trunc i64 %1 to i8
  %8 = bitcast i64* %arg1 to i8*, !insn.addr !39
  store i8 %7, i8* %8, align 1, !insn.addr !39
  %9 = add i64 %5, 1, !insn.addr !40
  %10 = add i64 %6, 1, !insn.addr !41
  %11 = inttoptr i64 %9 to i8*, !insn.addr !42
  %12 = load i8, i8* %11, align 1, !insn.addr !42
  %13 = inttoptr i64 %10 to i8*, !insn.addr !43
  store i8 %12, i8* %13, align 1, !insn.addr !43
  %14 = add i64 %5, 2, !insn.addr !44
  %15 = add i64 %6, 2, !insn.addr !45
  %16 = inttoptr i64 %14 to i8*, !insn.addr !46
  %17 = load i8, i8* %16, align 1, !insn.addr !46
  %18 = inttoptr i64 %15 to i8*, !insn.addr !47
  store i8 %17, i8* %18, align 1, !insn.addr !47
  %19 = add i64 %5, 3, !insn.addr !48
  %20 = add i64 %6, 3, !insn.addr !49
  %21 = inttoptr i64 %19 to i8*, !insn.addr !50
  %22 = load i8, i8* %21, align 1, !insn.addr !50
  %23 = zext i8 %22 to i64, !insn.addr !50
  %24 = inttoptr i64 %20 to i8*, !insn.addr !51
  store i8 %22, i8* %24, align 1, !insn.addr !51
  store i64 %23, i64* %rax.0.reg2mem, !insn.addr !51
  br label %dec_label_pc_1264, !insn.addr !51

dec_label_pc_1264:                                ; preds = %dec_label_pc_1218, %dec_label_pc_11e3
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !52

; uselistorder directives
  uselistorder i64* %arg1, { 0, 2, 1 }
}

define i64 @function_bad() local_unnamed_addr {
dec_label_pc_1267:
  %rax.0.reg2mem = alloca i64, !insn.addr !53
  %stack_var_-40 = alloca i64, align 8
  %stack_var_-52 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !54
  store i64 8031924123371070824, i64* %stack_var_-52, align 8, !insn.addr !55
  %1 = bitcast i64* %stack_var_-52 to i8*, !insn.addr !56
  %2 = call i32 @strlen(i8* nonnull %1), !insn.addr !56
  %3 = sext i32 %2 to i64, !insn.addr !56
  %4 = call i64 @ripemd160_final(i64* nonnull %stack_var_-40, i64* nonnull %stack_var_-52, i64 %3), !insn.addr !57
  %5 = call i64 @__readfsqword(i64 40), !insn.addr !58
  %6 = icmp eq i64 %0, %5, !insn.addr !58
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !59
  br i1 %6, label %dec_label_pc_12ce, label %dec_label_pc_12c9, !insn.addr !59

dec_label_pc_12c9:                                ; preds = %dec_label_pc_1267
  call void @__stack_chk_fail(), !insn.addr !60
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !60
  br label %dec_label_pc_12ce, !insn.addr !60

dec_label_pc_12ce:                                ; preds = %dec_label_pc_12c9, %dec_label_pc_1267
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !61
}

define i64 @function_good() local_unnamed_addr {
dec_label_pc_12d0:
  %rax.0.reg2mem = alloca i64, !insn.addr !62
  %stack_var_-56 = alloca i64, align 8
  %stack_var_-68 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !63
  store i64 8031924123371070824, i64* %stack_var_-68, align 8, !insn.addr !64
  %1 = bitcast i64* %stack_var_-68 to i8*, !insn.addr !65
  %2 = call i32 @strlen(i8* nonnull %1), !insn.addr !65
  %3 = sext i32 %2 to i64, !insn.addr !65
  %4 = call i64 @sha256_final(i64* nonnull %stack_var_-56, i64* nonnull %stack_var_-68, i64 %3), !insn.addr !66
  %5 = call i64 @__readfsqword(i64 40), !insn.addr !67
  %6 = icmp eq i64 %0, %5, !insn.addr !67
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !68
  br i1 %6, label %dec_label_pc_1337, label %dec_label_pc_1332, !insn.addr !68

dec_label_pc_1332:                                ; preds = %dec_label_pc_12d0
  call void @__stack_chk_fail(), !insn.addr !69
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !69
  br label %dec_label_pc_1337, !insn.addr !69

dec_label_pc_1337:                                ; preds = %dec_label_pc_1332, %dec_label_pc_12d0
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !70

; uselistorder directives
  uselistorder void ()* @__stack_chk_fail, { 1, 0, 2 }
  uselistorder i32 (i8*)* @strlen, { 1, 0, 2 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_1339:
  %0 = call i64 @function_bad(), !insn.addr !71
  %1 = call i64 @function_good(), !insn.addr !72
  ret i64 0, !insn.addr !73

; uselistorder directives
  uselistorder i64 0, { 3, 0, 1, 6, 7, 8, 4, 2, 9, 5 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_135c:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !74

; uselistorder directives
  uselistorder i32 1, { 3, 10, 9, 4, 12, 11, 5, 6, 2, 7, 1, 0, 13, 8 }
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
!27 = !{i64 4535}
!28 = !{i64 4540}
!29 = !{i64 4553}
!30 = !{i64 4559}
!31 = !{i64 4567}
!32 = !{i64 4571}
!33 = !{i64 4574}
!34 = !{i64 4578}
!35 = !{i64 4579}
!36 = !{i64 4620}
!37 = !{i64 4625}
!38 = !{i64 4630}
!39 = !{i64 4643}
!40 = !{i64 4649}
!41 = !{i64 4657}
!42 = !{i64 4661}
!43 = !{i64 4664}
!44 = !{i64 4670}
!45 = !{i64 4678}
!46 = !{i64 4682}
!47 = !{i64 4685}
!48 = !{i64 4691}
!49 = !{i64 4699}
!50 = !{i64 4703}
!51 = !{i64 4706}
!52 = !{i64 4710}
!53 = !{i64 4711}
!54 = !{i64 4723}
!55 = !{i64 4748}
!56 = !{i64 4766}
!57 = !{i64 4788}
!58 = !{i64 4798}
!59 = !{i64 4807}
!60 = !{i64 4809}
!61 = !{i64 4815}
!62 = !{i64 4816}
!63 = !{i64 4828}
!64 = !{i64 4853}
!65 = !{i64 4871}
!66 = !{i64 4893}
!67 = !{i64 4903}
!68 = !{i64 4912}
!69 = !{i64 4914}
!70 = !{i64 4920}
!71 = !{i64 4934}
!72 = !{i64 4944}
!73 = !{i64 4955}
!74 = !{i64 4968}
