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
  %3 = call i32 @__libc_start_main(i64 4955, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !10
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

define i64 @md4(i64* %arg1, i64 %arg2, i64* %arg3) local_unnamed_addr {
dec_label_pc_1189:
  %0 = alloca i64
  %rax.0.reg2mem = alloca i64, !insn.addr !25
  %1 = load i64, i64* %0
  %2 = trunc i64 %arg2 to i32, !insn.addr !26
  %3 = call i64* @memset(i64* %arg3, i32 0, i32 16), !insn.addr !27
  %4 = ptrtoint i64* %3 to i64, !insn.addr !27
  %5 = icmp eq i32 %2, 0, !insn.addr !28
  store i64 %4, i64* %rax.0.reg2mem, !insn.addr !29
  br i1 %5, label %dec_label_pc_1208, label %dec_label_pc_11bc, !insn.addr !29

dec_label_pc_11bc:                                ; preds = %dec_label_pc_1189
  %6 = ptrtoint i64* %arg3 to i64
  %7 = ptrtoint i64* %arg1 to i64
  %8 = trunc i64 %1 to i8
  %9 = bitcast i64* %arg3 to i8*, !insn.addr !30
  store i8 %8, i8* %9, align 1, !insn.addr !30
  %10 = add i64 %7, 1, !insn.addr !31
  %11 = add i64 %6, 1, !insn.addr !32
  %12 = inttoptr i64 %10 to i8*, !insn.addr !33
  %13 = load i8, i8* %12, align 1, !insn.addr !33
  %14 = inttoptr i64 %11 to i8*, !insn.addr !34
  store i8 %13, i8* %14, align 1, !insn.addr !34
  %15 = add i64 %7, 2, !insn.addr !35
  %16 = add i64 %6, 2, !insn.addr !36
  %17 = inttoptr i64 %15 to i8*, !insn.addr !37
  %18 = load i8, i8* %17, align 1, !insn.addr !37
  %19 = inttoptr i64 %16 to i8*, !insn.addr !38
  store i8 %18, i8* %19, align 1, !insn.addr !38
  %20 = add i64 %7, 3, !insn.addr !39
  %21 = add i64 %6, 3, !insn.addr !40
  %22 = inttoptr i64 %20 to i8*, !insn.addr !41
  %23 = load i8, i8* %22, align 1, !insn.addr !41
  %24 = zext i8 %23 to i64, !insn.addr !41
  %25 = inttoptr i64 %21 to i8*, !insn.addr !42
  store i8 %23, i8* %25, align 1, !insn.addr !42
  store i64 %24, i64* %rax.0.reg2mem, !insn.addr !42
  br label %dec_label_pc_1208, !insn.addr !42

dec_label_pc_1208:                                ; preds = %dec_label_pc_11bc, %dec_label_pc_1189
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !43

; uselistorder directives
  uselistorder i64* %arg3, { 0, 2, 1 }
}

define i64 @sha256(i64* %arg1, i64 %arg2, i64* %arg3) local_unnamed_addr {
dec_label_pc_120b:
  %0 = alloca i64
  %rax.0.reg2mem = alloca i64, !insn.addr !44
  %1 = load i64, i64* %0
  %2 = trunc i64 %arg2 to i32, !insn.addr !45
  %3 = call i64* @memset(i64* %arg3, i32 0, i32 32), !insn.addr !46
  %4 = ptrtoint i64* %3 to i64, !insn.addr !46
  %5 = icmp eq i32 %2, 0, !insn.addr !47
  store i64 %4, i64* %rax.0.reg2mem, !insn.addr !48
  br i1 %5, label %dec_label_pc_128a, label %dec_label_pc_123e, !insn.addr !48

dec_label_pc_123e:                                ; preds = %dec_label_pc_120b
  %6 = ptrtoint i64* %arg3 to i64
  %7 = ptrtoint i64* %arg1 to i64
  %8 = trunc i64 %1 to i8
  %9 = bitcast i64* %arg3 to i8*, !insn.addr !49
  store i8 %8, i8* %9, align 1, !insn.addr !49
  %10 = add i64 %7, 1, !insn.addr !50
  %11 = add i64 %6, 1, !insn.addr !51
  %12 = inttoptr i64 %10 to i8*, !insn.addr !52
  %13 = load i8, i8* %12, align 1, !insn.addr !52
  %14 = inttoptr i64 %11 to i8*, !insn.addr !53
  store i8 %13, i8* %14, align 1, !insn.addr !53
  %15 = add i64 %7, 2, !insn.addr !54
  %16 = add i64 %6, 2, !insn.addr !55
  %17 = inttoptr i64 %15 to i8*, !insn.addr !56
  %18 = load i8, i8* %17, align 1, !insn.addr !56
  %19 = inttoptr i64 %16 to i8*, !insn.addr !57
  store i8 %18, i8* %19, align 1, !insn.addr !57
  %20 = add i64 %7, 3, !insn.addr !58
  %21 = add i64 %6, 3, !insn.addr !59
  %22 = inttoptr i64 %20 to i8*, !insn.addr !60
  %23 = load i8, i8* %22, align 1, !insn.addr !60
  %24 = zext i8 %23 to i64, !insn.addr !60
  %25 = inttoptr i64 %21 to i8*, !insn.addr !61
  store i8 %23, i8* %25, align 1, !insn.addr !61
  store i64 %24, i64* %rax.0.reg2mem, !insn.addr !61
  br label %dec_label_pc_128a, !insn.addr !61

dec_label_pc_128a:                                ; preds = %dec_label_pc_123e, %dec_label_pc_120b
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !62

; uselistorder directives
  uselistorder i32 0, { 2, 0, 3, 1 }
  uselistorder i64* %arg3, { 0, 2, 1 }
}

define i64 @function_bad() local_unnamed_addr {
dec_label_pc_128d:
  %rax.0.reg2mem = alloca i64, !insn.addr !63
  %stack_var_-40 = alloca i64, align 8
  %stack_var_-52 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !64
  store i64 8031924123371070824, i64* %stack_var_-52, align 8, !insn.addr !65
  %1 = bitcast i64* %stack_var_-52 to i8*, !insn.addr !66
  %2 = call i32 @strlen(i8* nonnull %1), !insn.addr !66
  %3 = zext i32 %2 to i64, !insn.addr !67
  %4 = call i64 @md4(i64* nonnull %stack_var_-52, i64 %3, i64* nonnull %stack_var_-40), !insn.addr !68
  %5 = call i64 @__readfsqword(i64 40), !insn.addr !69
  %6 = icmp eq i64 %0, %5, !insn.addr !69
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !70
  br i1 %6, label %dec_label_pc_12f2, label %dec_label_pc_12ed, !insn.addr !70

dec_label_pc_12ed:                                ; preds = %dec_label_pc_128d
  call void @__stack_chk_fail(), !insn.addr !71
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !71
  br label %dec_label_pc_12f2, !insn.addr !71

dec_label_pc_12f2:                                ; preds = %dec_label_pc_12ed, %dec_label_pc_128d
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !72
}

define i64 @function_good() local_unnamed_addr {
dec_label_pc_12f4:
  %rax.0.reg2mem = alloca i64, !insn.addr !73
  %stack_var_-56 = alloca i64, align 8
  %stack_var_-68 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !74
  store i64 8031924123371070824, i64* %stack_var_-68, align 8, !insn.addr !75
  %1 = bitcast i64* %stack_var_-68 to i8*, !insn.addr !76
  %2 = call i32 @strlen(i8* nonnull %1), !insn.addr !76
  %3 = zext i32 %2 to i64, !insn.addr !77
  %4 = call i64 @sha256(i64* nonnull %stack_var_-68, i64 %3, i64* nonnull %stack_var_-56), !insn.addr !78
  %5 = call i64 @__readfsqword(i64 40), !insn.addr !79
  %6 = icmp eq i64 %0, %5, !insn.addr !79
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !80
  br i1 %6, label %dec_label_pc_1359, label %dec_label_pc_1354, !insn.addr !80

dec_label_pc_1354:                                ; preds = %dec_label_pc_12f4
  call void @__stack_chk_fail(), !insn.addr !81
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !81
  br label %dec_label_pc_1359, !insn.addr !81

dec_label_pc_1359:                                ; preds = %dec_label_pc_1354, %dec_label_pc_12f4
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !82

; uselistorder directives
  uselistorder i32 (i8*)* @strlen, { 1, 0, 2 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_135b:
  %0 = call i64 @function_bad(), !insn.addr !83
  %1 = call i64 @function_good(), !insn.addr !84
  ret i64 0, !insn.addr !85

; uselistorder directives
  uselistorder i64 0, { 3, 0, 1, 6, 4, 2, 7, 5 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_1380:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !86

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
!26 = !{i64 4505}
!27 = !{i64 4529}
!28 = !{i64 4534}
!29 = !{i64 4538}
!30 = !{i64 4551}
!31 = !{i64 4557}
!32 = !{i64 4565}
!33 = !{i64 4569}
!34 = !{i64 4572}
!35 = !{i64 4578}
!36 = !{i64 4586}
!37 = !{i64 4590}
!38 = !{i64 4593}
!39 = !{i64 4599}
!40 = !{i64 4607}
!41 = !{i64 4611}
!42 = !{i64 4614}
!43 = !{i64 4618}
!44 = !{i64 4619}
!45 = !{i64 4635}
!46 = !{i64 4659}
!47 = !{i64 4664}
!48 = !{i64 4668}
!49 = !{i64 4681}
!50 = !{i64 4687}
!51 = !{i64 4695}
!52 = !{i64 4699}
!53 = !{i64 4702}
!54 = !{i64 4708}
!55 = !{i64 4716}
!56 = !{i64 4720}
!57 = !{i64 4723}
!58 = !{i64 4729}
!59 = !{i64 4737}
!60 = !{i64 4741}
!61 = !{i64 4744}
!62 = !{i64 4748}
!63 = !{i64 4749}
!64 = !{i64 4761}
!65 = !{i64 4786}
!66 = !{i64 4804}
!67 = !{i64 4819}
!68 = !{i64 4824}
!69 = !{i64 4834}
!70 = !{i64 4843}
!71 = !{i64 4845}
!72 = !{i64 4851}
!73 = !{i64 4852}
!74 = !{i64 4864}
!75 = !{i64 4889}
!76 = !{i64 4907}
!77 = !{i64 4922}
!78 = !{i64 4927}
!79 = !{i64 4937}
!80 = !{i64 4946}
!81 = !{i64 4948}
!82 = !{i64 4954}
!83 = !{i64 4968}
!84 = !{i64 4978}
!85 = !{i64 4989}
!86 = !{i64 5004}
