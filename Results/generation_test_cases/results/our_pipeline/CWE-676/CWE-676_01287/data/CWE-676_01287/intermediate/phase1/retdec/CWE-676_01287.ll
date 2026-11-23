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

define void @function_1090(i64* %d) local_unnamed_addr {
dec_label_pc_1090:
  call void @__cxa_finalize(i64* %d), !insn.addr !6
  ret void, !insn.addr !6
}

define void @function_10a0(i64* %ptr) local_unnamed_addr {
dec_label_pc_10a0:
  call void @free(i64* %ptr), !insn.addr !7
  ret void, !insn.addr !7
}

define i32 @function_10b0(i8* %s) local_unnamed_addr {
dec_label_pc_10b0:
  %0 = call i32 @strlen(i8* %s), !insn.addr !8
  ret i32 %0, !insn.addr !8
}

define void @function_10c0() local_unnamed_addr {
dec_label_pc_10c0:
  call void @__stack_chk_fail(), !insn.addr !9
  ret void, !insn.addr !9
}

define i64* @function_10d0(i64* %dest, i64* %src, i32 %len, i32 %dstlen) local_unnamed_addr {
dec_label_pc_10d0:
  %0 = call i64* @__memmove_chk(i64* %dest, i64* %src, i32 %len, i32 %dstlen), !insn.addr !10
  ret i64* %0, !insn.addr !10
}

define i64* @function_10e0(i32 %size) local_unnamed_addr {
dec_label_pc_10e0:
  %0 = call i64* @malloc(i32 %size), !insn.addr !11
  ret i64* %0, !insn.addr !11
}

define i8* @function_10f0(i8* %dest, i8* %src) local_unnamed_addr {
dec_label_pc_10f0:
  %0 = call i8* @strcat(i8* %dest, i8* %src), !insn.addr !12
  ret i8* %0, !insn.addr !12
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_1100:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !13
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !13
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !13
  %3 = call i32 @__libc_start_main(i64 4973, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !13
  %4 = call i64 @__asm_hlt(), !insn.addr !14
  unreachable, !insn.addr !14
}

define i64 @deregister_tm_clones() local_unnamed_addr {
dec_label_pc_1130:
  ret i64 ptrtoint (i64* @global_var_4010 to i64), !insn.addr !15
}

define i64 @register_tm_clones() local_unnamed_addr {
dec_label_pc_1160:
  ret i64 0, !insn.addr !16
}

define i64 @__do_global_dtors_aux() local_unnamed_addr {
dec_label_pc_11a0:
  %0 = alloca i64
  %1 = load i64, i64* %0
  %2 = load i8, i8* bitcast (i64* @global_var_4010 to i8*), align 8, !insn.addr !17
  %3 = icmp eq i8 %2, 0, !insn.addr !17
  %4 = icmp eq i1 %3, false, !insn.addr !18
  br i1 %4, label %dec_label_pc_11d8, label %dec_label_pc_11ad, !insn.addr !18

dec_label_pc_11ad:                                ; preds = %dec_label_pc_11a0
  %5 = load i64, i64* inttoptr (i64 16376 to i64*), align 8, !insn.addr !19
  %6 = icmp eq i64 %5, 0, !insn.addr !19
  br i1 %6, label %dec_label_pc_11c7, label %dec_label_pc_11bb, !insn.addr !20

dec_label_pc_11bb:                                ; preds = %dec_label_pc_11ad
  %7 = load i64, i64* inttoptr (i64 16392 to i64*), align 8, !insn.addr !21
  %8 = inttoptr i64 %7 to i64*, !insn.addr !22
  call void @__cxa_finalize(i64* %8), !insn.addr !22
  br label %dec_label_pc_11c7, !insn.addr !22

dec_label_pc_11c7:                                ; preds = %dec_label_pc_11bb, %dec_label_pc_11ad
  %9 = call i64 @deregister_tm_clones(), !insn.addr !23
  store i8 1, i8* bitcast (i64* @global_var_4010 to i8*), align 8, !insn.addr !24
  ret i64 %9, !insn.addr !25

dec_label_pc_11d8:                                ; preds = %dec_label_pc_11a0
  ret i64 %1, !insn.addr !26
}

define i64 @frame_dummy() local_unnamed_addr {
dec_label_pc_11e0:
  %0 = call i64 @register_tm_clones(), !insn.addr !27
  ret i64 %0, !insn.addr !27
}

define i64 @function_bad(i64 %arg1) local_unnamed_addr {
dec_label_pc_11e9:
  %rax.0.reg2mem = alloca i64, !insn.addr !28
  %stack_var_-120 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !29
  %1 = call i64* @malloc(i32 200), !insn.addr !30
  %2 = icmp eq i64* %1, null, !insn.addr !31
  br i1 %2, label %dec_label_pc_128c, label %dec_label_pc_1223, !insn.addr !32

dec_label_pc_1223:                                ; preds = %dec_label_pc_11e9
  store i64 2336349412250971721, i64* %stack_var_-120, align 8, !insn.addr !33
  %3 = bitcast i64* %stack_var_-120 to i8*, !insn.addr !34
  %4 = inttoptr i64 %arg1 to i8*, !insn.addr !34
  %5 = call i8* @strcat(i8* nonnull %3, i8* %4), !insn.addr !34
  %6 = call i32 @strlen(i8* nonnull %3), !insn.addr !35
  %7 = add i32 %6, 1, !insn.addr !36
  %8 = call i64* @__memmove_chk(i64* nonnull %1, i64* nonnull %stack_var_-120, i32 %7, i32 200), !insn.addr !37
  call void @free(i64* nonnull %1), !insn.addr !38
  br label %dec_label_pc_128c, !insn.addr !39

dec_label_pc_128c:                                ; preds = %dec_label_pc_11e9, %dec_label_pc_1223
  %9 = call i64 @__readfsqword(i64 40), !insn.addr !40
  %10 = icmp eq i64 %0, %9, !insn.addr !40
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !41
  br i1 %10, label %dec_label_pc_12a0, label %dec_label_pc_129b, !insn.addr !41

dec_label_pc_129b:                                ; preds = %dec_label_pc_128c
  call void @__stack_chk_fail(), !insn.addr !42
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !42
  br label %dec_label_pc_12a0, !insn.addr !42

dec_label_pc_12a0:                                ; preds = %dec_label_pc_129b, %dec_label_pc_128c
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !43

; uselistorder directives
  uselistorder label %dec_label_pc_128c, { 1, 0 }
}

define i64 @function_good(i64 %arg1) local_unnamed_addr {
dec_label_pc_12a2:
  %rax.0.reg2mem = alloca i64, !insn.addr !44
  %stack_var_-120 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !45
  %1 = call i64* @malloc(i32 200), !insn.addr !46
  %2 = icmp eq i64* %1, null, !insn.addr !47
  br i1 %2, label %dec_label_pc_1357, label %dec_label_pc_12dc, !insn.addr !48

dec_label_pc_12dc:                                ; preds = %dec_label_pc_12a2
  store i64 2336349412250971721, i64* %stack_var_-120, align 8, !insn.addr !49
  %3 = bitcast i64* %stack_var_-120 to i8*, !insn.addr !50
  %4 = inttoptr i64 %arg1 to i8*, !insn.addr !50
  %5 = call i8* @strcat(i8* nonnull %3, i8* %4), !insn.addr !50
  %6 = call i32 @strlen(i8* nonnull %3), !insn.addr !51
  %7 = sext i32 %6 to i64, !insn.addr !51
  %8 = add nsw i64 %7, 1, !insn.addr !52
  %9 = icmp ult i64 %8, 200, !insn.addr !53
  %10 = icmp eq i32 %6, 199, !insn.addr !53
  %11 = or i1 %10, %9, !insn.addr !54
  br i1 %11, label %dec_label_pc_132f, label %dec_label_pc_1348, !insn.addr !54

dec_label_pc_132f:                                ; preds = %dec_label_pc_12dc
  %12 = trunc i64 %8 to i32, !insn.addr !55
  %13 = call i64* @__memmove_chk(i64* nonnull %1, i64* nonnull %stack_var_-120, i32 %12, i32 200), !insn.addr !56
  br label %dec_label_pc_1348, !insn.addr !56

dec_label_pc_1348:                                ; preds = %dec_label_pc_12dc, %dec_label_pc_132f
  call void @free(i64* nonnull %1), !insn.addr !57
  br label %dec_label_pc_1357, !insn.addr !58

dec_label_pc_1357:                                ; preds = %dec_label_pc_12a2, %dec_label_pc_1348
  %14 = call i64 @__readfsqword(i64 40), !insn.addr !59
  %15 = icmp eq i64 %0, %14, !insn.addr !59
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !60
  br i1 %15, label %dec_label_pc_136b, label %dec_label_pc_1366, !insn.addr !60

dec_label_pc_1366:                                ; preds = %dec_label_pc_1357
  call void @__stack_chk_fail(), !insn.addr !61
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !61
  br label %dec_label_pc_136b, !insn.addr !61

dec_label_pc_136b:                                ; preds = %dec_label_pc_1366, %dec_label_pc_1357
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !62

; uselistorder directives
  uselistorder i64* %1, { 1, 0, 2 }
  uselistorder void ()* @__stack_chk_fail, { 1, 0, 2 }
  uselistorder void (i64*)* @free, { 1, 0, 2 }
  uselistorder i64* (i64*, i64*, i32, i32)* @__memmove_chk, { 1, 0, 2 }
  uselistorder i32 (i8*)* @strlen, { 1, 0, 2 }
  uselistorder i64* (i32)* @malloc, { 1, 0, 2 }
  uselistorder label %dec_label_pc_1357, { 1, 0 }
  uselistorder label %dec_label_pc_1348, { 1, 0 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_136d:
  %storemerge.reg2mem = alloca i64, !insn.addr !63
  %0 = trunc i64 %argc to i32, !insn.addr !64
  %1 = icmp sgt i32 %0, 1, !insn.addr !65
  store i64 1, i64* %storemerge.reg2mem, !insn.addr !65
  br i1 %1, label %dec_label_pc_138d, label %dec_label_pc_13b8, !insn.addr !65

dec_label_pc_138d:                                ; preds = %dec_label_pc_136d
  %2 = ptrtoint i8** %argv to i64, !insn.addr !66
  %3 = add i64 %2, 8, !insn.addr !67
  %4 = inttoptr i64 %3 to i64*, !insn.addr !68
  %5 = load i64, i64* %4, align 8, !insn.addr !68
  %6 = call i64 @function_bad(i64 %5), !insn.addr !69
  %7 = load i64, i64* %4, align 8, !insn.addr !70
  %8 = call i64 @function_good(i64 %7), !insn.addr !71
  store i64 0, i64* %storemerge.reg2mem, !insn.addr !72
  br label %dec_label_pc_13b8, !insn.addr !72

dec_label_pc_13b8:                                ; preds = %dec_label_pc_136d, %dec_label_pc_138d
  %storemerge.reload = load i64, i64* %storemerge.reg2mem
  ret i64 %storemerge.reload, !insn.addr !73

; uselistorder directives
  uselistorder i64* %storemerge.reg2mem, { 0, 2, 1 }
  uselistorder i64 0, { 0, 1, 2, 6, 4, 3, 7, 5 }
  uselistorder label %dec_label_pc_13b8, { 1, 0 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_13bc:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !74

; uselistorder directives
  uselistorder i32 1, { 1, 7, 2, 8, 3, 6, 9, 4, 0, 10, 5 }
}

declare void @free(i64*) local_unnamed_addr

declare i32 @strlen(i8*) local_unnamed_addr

declare void @__stack_chk_fail() local_unnamed_addr

declare i64* @__memmove_chk(i64*, i64*, i32, i32) local_unnamed_addr

declare i64* @malloc(i32) local_unnamed_addr

declare i8* @strcat(i8*, i8*) local_unnamed_addr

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
!6 = !{i64 4244}
!7 = !{i64 4260}
!8 = !{i64 4276}
!9 = !{i64 4292}
!10 = !{i64 4308}
!11 = !{i64 4324}
!12 = !{i64 4340}
!13 = !{i64 4383}
!14 = !{i64 4389}
!15 = !{i64 4440}
!16 = !{i64 4504}
!17 = !{i64 4516}
!18 = !{i64 4523}
!19 = !{i64 4526}
!20 = !{i64 4537}
!21 = !{i64 4539}
!22 = !{i64 4546}
!23 = !{i64 4551}
!24 = !{i64 4556}
!25 = !{i64 4564}
!26 = !{i64 4568}
!27 = !{i64 4580}
!28 = !{i64 4585}
!29 = !{i64 4607}
!30 = !{i64 4627}
!31 = !{i64 4636}
!32 = !{i64 4641}
!33 = !{i64 4657}
!34 = !{i64 4691}
!35 = !{i64 4703}
!36 = !{i64 4708}
!37 = !{i64 4728}
!38 = !{i64 4740}
!39 = !{i64 4745}
!40 = !{i64 4752}
!41 = !{i64 4761}
!42 = !{i64 4763}
!43 = !{i64 4769}
!44 = !{i64 4770}
!45 = !{i64 4792}
!46 = !{i64 4812}
!47 = !{i64 4821}
!48 = !{i64 4826}
!49 = !{i64 4842}
!50 = !{i64 4876}
!51 = !{i64 4888}
!52 = !{i64 4893}
!53 = !{i64 4901}
!54 = !{i64 4909}
!55 = !{i64 4897}
!56 = !{i64 4931}
!57 = !{i64 4943}
!58 = !{i64 4948}
!59 = !{i64 4955}
!60 = !{i64 4964}
!61 = !{i64 4966}
!62 = !{i64 4972}
!63 = !{i64 4973}
!64 = !{i64 4985}
!65 = !{i64 4996}
!66 = !{i64 5005}
!67 = !{i64 5009}
!68 = !{i64 5013}
!69 = !{i64 5019}
!70 = !{i64 5032}
!71 = !{i64 5038}
!72 = !{i64 5043}
!73 = !{i64 5049}
!74 = !{i64 5064}
