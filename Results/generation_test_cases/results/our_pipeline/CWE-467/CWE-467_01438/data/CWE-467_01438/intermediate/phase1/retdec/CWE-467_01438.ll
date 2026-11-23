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

define i8* @function_1090(i8* %dest, i8* %src, i32 %n) local_unnamed_addr {
dec_label_pc_1090:
  %0 = call i8* @strncat(i8* %dest, i8* %src, i32 %n), !insn.addr !9
  ret i8* %0, !insn.addr !9
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_10a0:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !10
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !10
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !10
  %3 = call i32 @__libc_start_main(i64 4914, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !10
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
  %stack_var_-120 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !26
  store i64 30506403037277769, i64* %stack_var_-120, align 8, !insn.addr !27
  %1 = bitcast i64* %stack_var_-120 to i8*, !insn.addr !28
  %2 = inttoptr i64 %arg1 to i8*, !insn.addr !28
  %3 = call i8* @strncat(i8* nonnull %1, i8* %2, i32 8), !insn.addr !28
  %4 = call i64 @__readfsqword(i64 40), !insn.addr !29
  %5 = icmp eq i64 %0, %4, !insn.addr !29
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !30
  br i1 %5, label %dec_label_pc_1254, label %dec_label_pc_124f, !insn.addr !30

dec_label_pc_124f:                                ; preds = %dec_label_pc_1189
  call void @__stack_chk_fail(), !insn.addr !31
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !31
  br label %dec_label_pc_1254, !insn.addr !31

dec_label_pc_1254:                                ; preds = %dec_label_pc_124f, %dec_label_pc_1189
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !32
}

define i64 @function_good(i64 %arg1) local_unnamed_addr {
dec_label_pc_1256:
  %rax.0.reg2mem = alloca i64, !insn.addr !33
  %stack_var_-120 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !34
  store i64 30506403037277769, i64* %stack_var_-120, align 8, !insn.addr !35
  %1 = bitcast i64* %stack_var_-120 to i8*, !insn.addr !36
  %2 = call i32 @strlen(i8* nonnull %1), !insn.addr !36
  %3 = sub i32 99, %2, !insn.addr !37
  %4 = inttoptr i64 %arg1 to i8*, !insn.addr !38
  %5 = call i8* @strncat(i8* nonnull %1, i8* %4, i32 %3), !insn.addr !38
  %6 = call i64 @__readfsqword(i64 40), !insn.addr !39
  %7 = icmp eq i64 %0, %6, !insn.addr !39
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !40
  br i1 %7, label %dec_label_pc_1330, label %dec_label_pc_132b, !insn.addr !40

dec_label_pc_132b:                                ; preds = %dec_label_pc_1256
  call void @__stack_chk_fail(), !insn.addr !41
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !41
  br label %dec_label_pc_1330, !insn.addr !41

dec_label_pc_1330:                                ; preds = %dec_label_pc_132b, %dec_label_pc_1256
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !42
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_1332:
  %rax.0.reg2mem = alloca i64, !insn.addr !43
  %stack_var_-21 = alloca i32, align 4
  %0 = trunc i64 %argc to i32, !insn.addr !44
  %1 = call i64 @__readfsqword(i64 40), !insn.addr !45
  %2 = icmp slt i32 %0, 2, !insn.addr !46
  br i1 %2, label %dec_label_pc_1382, label %dec_label_pc_135a, !insn.addr !46

dec_label_pc_135a:                                ; preds = %dec_label_pc_1332
  %3 = ptrtoint i8** %argv to i64, !insn.addr !47
  %4 = add i64 %3, 8, !insn.addr !48
  %5 = inttoptr i64 %4 to i64*, !insn.addr !49
  %6 = load i64, i64* %5, align 8, !insn.addr !49
  %7 = call i64 @function_bad(i64 %6), !insn.addr !50
  %8 = load i64, i64* %5, align 8, !insn.addr !51
  %9 = call i64 @function_good(i64 %8), !insn.addr !52
  br label %dec_label_pc_13a5, !insn.addr !53

dec_label_pc_1382:                                ; preds = %dec_label_pc_1332
  store i32 1953719636, i32* %stack_var_-21, align 4, !insn.addr !54
  %10 = ptrtoint i32* %stack_var_-21 to i64, !insn.addr !55
  %11 = call i64 @function_bad(i64 %10), !insn.addr !56
  %12 = call i64 @function_good(i64 %10), !insn.addr !57
  br label %dec_label_pc_13a5, !insn.addr !57

dec_label_pc_13a5:                                ; preds = %dec_label_pc_1382, %dec_label_pc_135a
  %13 = call i64 @__readfsqword(i64 40), !insn.addr !58
  %14 = icmp eq i64 %1, %13, !insn.addr !58
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !59
  br i1 %14, label %dec_label_pc_13be, label %dec_label_pc_13b9, !insn.addr !59

dec_label_pc_13b9:                                ; preds = %dec_label_pc_13a5
  call void @__stack_chk_fail(), !insn.addr !60
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !60
  br label %dec_label_pc_13be, !insn.addr !60

dec_label_pc_13be:                                ; preds = %dec_label_pc_13b9, %dec_label_pc_13a5
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !61

; uselistorder directives
  uselistorder void ()* @__stack_chk_fail, { 1, 0, 2, 3 }
  uselistorder i64 0, { 0, 1, 2, 6, 4, 3, 7, 5 }
  uselistorder i64 (i64)* @function_good, { 1, 0 }
  uselistorder i64 (i64)* @function_bad, { 1, 0 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_13c0:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !62

; uselistorder directives
  uselistorder i32 1, { 1, 6, 2, 7, 3, 8, 4, 0, 9, 5 }
}

declare i32 @strlen(i8*) local_unnamed_addr

declare void @__stack_chk_fail() local_unnamed_addr

declare i8* @strncat(i8*, i8*, i32) local_unnamed_addr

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
!26 = !{i64 4511}
!27 = !{i64 4541}
!28 = !{i64 4666}
!29 = !{i64 4676}
!30 = !{i64 4685}
!31 = !{i64 4687}
!32 = !{i64 4693}
!33 = !{i64 4694}
!34 = !{i64 4716}
!35 = !{i64 4746}
!36 = !{i64 4859}
!37 = !{i64 4869}
!38 = !{i64 4886}
!39 = !{i64 4896}
!40 = !{i64 4905}
!41 = !{i64 4907}
!42 = !{i64 4913}
!43 = !{i64 4914}
!44 = !{i64 4926}
!45 = !{i64 4933}
!46 = !{i64 4952}
!47 = !{i64 4954}
!48 = !{i64 4958}
!49 = !{i64 4962}
!50 = !{i64 4968}
!51 = !{i64 4981}
!52 = !{i64 4987}
!53 = !{i64 4992}
!54 = !{i64 4994}
!55 = !{i64 5009}
!56 = !{i64 5012}
!57 = !{i64 5024}
!58 = !{i64 5038}
!59 = !{i64 5047}
!60 = !{i64 5049}
!61 = !{i64 5055}
!62 = !{i64 5068}
