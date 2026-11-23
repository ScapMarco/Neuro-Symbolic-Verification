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

define i8* @function_10b0(i8* %dest, i8* %src) local_unnamed_addr {
dec_label_pc_10b0:
  %0 = call i8* @strcpy(i8* %dest, i8* %src), !insn.addr !8
  ret i8* %0, !insn.addr !8
}

define i32 @function_10c0(i8* %s) local_unnamed_addr {
dec_label_pc_10c0:
  %0 = call i32 @strlen(i8* %s), !insn.addr !9
  ret i32 %0, !insn.addr !9
}

define void @function_10d0() local_unnamed_addr {
dec_label_pc_10d0:
  call void @__stack_chk_fail(), !insn.addr !10
  ret void, !insn.addr !10
}

define i64* @function_10e0(i64* %dest, i64* %src, i32 %len, i32 %dstlen) local_unnamed_addr {
dec_label_pc_10e0:
  %0 = call i64* @__memcpy_chk(i64* %dest, i64* %src, i32 %len, i32 %dstlen), !insn.addr !11
  ret i64* %0, !insn.addr !11
}

define i64* @function_10f0(i32 %size) local_unnamed_addr {
dec_label_pc_10f0:
  %0 = call i64* @malloc(i32 %size), !insn.addr !12
  ret i64* %0, !insn.addr !12
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_1100:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !13
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !13
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !13
  %3 = call i32 @__libc_start_main(i64 4914, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !13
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
  br i1 %2, label %dec_label_pc_1270, label %dec_label_pc_1223, !insn.addr !32

dec_label_pc_1223:                                ; preds = %dec_label_pc_11e9
  %3 = bitcast i64* %1 to i8*
  %4 = inttoptr i64 %arg1 to i8*, !insn.addr !33
  %5 = call i8* @strcpy(i8* %3, i8* %4), !insn.addr !33
  %6 = call i32 @strlen(i8* %4), !insn.addr !34
  %7 = add i32 %6, 1, !insn.addr !35
  %8 = call i64* @__memcpy_chk(i64* nonnull %stack_var_-120, i64* nonnull %1, i32 %7, i32 100), !insn.addr !36
  call void @free(i64* nonnull %1), !insn.addr !37
  br label %dec_label_pc_1270, !insn.addr !38

dec_label_pc_1270:                                ; preds = %dec_label_pc_11e9, %dec_label_pc_1223
  %9 = call i64 @__readfsqword(i64 40), !insn.addr !39
  %10 = icmp eq i64 %0, %9, !insn.addr !39
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !40
  br i1 %10, label %dec_label_pc_1284, label %dec_label_pc_127f, !insn.addr !40

dec_label_pc_127f:                                ; preds = %dec_label_pc_1270
  call void @__stack_chk_fail(), !insn.addr !41
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !41
  br label %dec_label_pc_1284, !insn.addr !41

dec_label_pc_1284:                                ; preds = %dec_label_pc_127f, %dec_label_pc_1270
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !42

; uselistorder directives
  uselistorder i64* %1, { 0, 1, 3, 2 }
  uselistorder label %dec_label_pc_1270, { 1, 0 }
}

define i64 @function_good(i64 %arg1) local_unnamed_addr {
dec_label_pc_1286:
  %rax.0.reg2mem = alloca i64, !insn.addr !43
  %stack_var_-120 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !44
  %1 = call i64* @malloc(i32 200), !insn.addr !45
  %2 = icmp eq i64* %1, null, !insn.addr !46
  br i1 %2, label %dec_label_pc_131c, label %dec_label_pc_12c0, !insn.addr !47

dec_label_pc_12c0:                                ; preds = %dec_label_pc_1286
  %3 = bitcast i64* %1 to i8*
  %4 = inttoptr i64 %arg1 to i8*, !insn.addr !48
  %5 = call i8* @strcpy(i8* %3, i8* %4), !insn.addr !48
  %6 = call i32 @strlen(i8* %4), !insn.addr !49
  %7 = sext i32 %6 to i64, !insn.addr !49
  %8 = add nsw i64 %7, 1, !insn.addr !50
  %9 = icmp ult i64 %8, 100, !insn.addr !51
  %10 = icmp eq i32 %6, 99, !insn.addr !51
  %11 = or i1 %10, %9, !insn.addr !52
  br i1 %11, label %dec_label_pc_12f4, label %dec_label_pc_130d, !insn.addr !52

dec_label_pc_12f4:                                ; preds = %dec_label_pc_12c0
  %12 = trunc i64 %8 to i32, !insn.addr !53
  %13 = call i64* @__memcpy_chk(i64* nonnull %stack_var_-120, i64* nonnull %1, i32 %12, i32 100), !insn.addr !54
  br label %dec_label_pc_130d, !insn.addr !54

dec_label_pc_130d:                                ; preds = %dec_label_pc_12c0, %dec_label_pc_12f4
  call void @free(i64* nonnull %1), !insn.addr !55
  br label %dec_label_pc_131c, !insn.addr !56

dec_label_pc_131c:                                ; preds = %dec_label_pc_1286, %dec_label_pc_130d
  %14 = call i64 @__readfsqword(i64 40), !insn.addr !57
  %15 = icmp eq i64 %0, %14, !insn.addr !57
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !58
  br i1 %15, label %dec_label_pc_1330, label %dec_label_pc_132b, !insn.addr !58

dec_label_pc_132b:                                ; preds = %dec_label_pc_131c
  call void @__stack_chk_fail(), !insn.addr !59
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !59
  br label %dec_label_pc_1330, !insn.addr !59

dec_label_pc_1330:                                ; preds = %dec_label_pc_132b, %dec_label_pc_131c
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !60

; uselistorder directives
  uselistorder i64* %1, { 1, 0, 3, 2 }
  uselistorder void ()* @__stack_chk_fail, { 1, 0, 2 }
  uselistorder void (i64*)* @free, { 1, 0, 2 }
  uselistorder i64* (i64*, i64*, i32, i32)* @__memcpy_chk, { 1, 0, 2 }
  uselistorder i32 (i8*)* @strlen, { 1, 0, 2 }
  uselistorder i64* (i32)* @malloc, { 1, 0, 2 }
  uselistorder label %dec_label_pc_131c, { 1, 0 }
  uselistorder label %dec_label_pc_130d, { 1, 0 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_1332:
  %storemerge.reg2mem = alloca i64, !insn.addr !61
  %0 = trunc i64 %argc to i32, !insn.addr !62
  %1 = icmp sgt i32 %0, 1, !insn.addr !63
  store i64 1, i64* %storemerge.reg2mem, !insn.addr !63
  br i1 %1, label %dec_label_pc_1352, label %dec_label_pc_137d, !insn.addr !63

dec_label_pc_1352:                                ; preds = %dec_label_pc_1332
  %2 = ptrtoint i8** %argv to i64, !insn.addr !64
  %3 = add i64 %2, 8, !insn.addr !65
  %4 = inttoptr i64 %3 to i64*, !insn.addr !66
  %5 = load i64, i64* %4, align 8, !insn.addr !66
  %6 = call i64 @function_bad(i64 %5), !insn.addr !67
  %7 = load i64, i64* %4, align 8, !insn.addr !68
  %8 = call i64 @function_good(i64 %7), !insn.addr !69
  store i64 0, i64* %storemerge.reg2mem, !insn.addr !70
  br label %dec_label_pc_137d, !insn.addr !70

dec_label_pc_137d:                                ; preds = %dec_label_pc_1332, %dec_label_pc_1352
  %storemerge.reload = load i64, i64* %storemerge.reg2mem
  ret i64 %storemerge.reload, !insn.addr !71

; uselistorder directives
  uselistorder i64* %storemerge.reg2mem, { 0, 2, 1 }
  uselistorder i64 0, { 0, 1, 2, 6, 4, 3, 7, 5 }
  uselistorder label %dec_label_pc_137d, { 1, 0 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_1380:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !72

; uselistorder directives
  uselistorder i32 1, { 1, 7, 2, 8, 3, 6, 9, 4, 0, 10, 5 }
}

declare void @free(i64*) local_unnamed_addr

declare i8* @strcpy(i8*, i8*) local_unnamed_addr

declare i32 @strlen(i8*) local_unnamed_addr

declare void @__stack_chk_fail() local_unnamed_addr

declare i64* @__memcpy_chk(i64*, i64*, i32, i32) local_unnamed_addr

declare i64* @malloc(i32) local_unnamed_addr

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
!33 = !{i64 4660}
!34 = !{i64 4675}
!35 = !{i64 4680}
!36 = !{i64 4700}
!37 = !{i64 4712}
!38 = !{i64 4717}
!39 = !{i64 4724}
!40 = !{i64 4733}
!41 = !{i64 4735}
!42 = !{i64 4741}
!43 = !{i64 4742}
!44 = !{i64 4764}
!45 = !{i64 4784}
!46 = !{i64 4793}
!47 = !{i64 4798}
!48 = !{i64 4817}
!49 = !{i64 4832}
!50 = !{i64 4837}
!51 = !{i64 4845}
!52 = !{i64 4850}
!53 = !{i64 4841}
!54 = !{i64 4872}
!55 = !{i64 4884}
!56 = !{i64 4889}
!57 = !{i64 4896}
!58 = !{i64 4905}
!59 = !{i64 4907}
!60 = !{i64 4913}
!61 = !{i64 4914}
!62 = !{i64 4926}
!63 = !{i64 4937}
!64 = !{i64 4946}
!65 = !{i64 4950}
!66 = !{i64 4954}
!67 = !{i64 4960}
!68 = !{i64 4973}
!69 = !{i64 4979}
!70 = !{i64 4984}
!71 = !{i64 4990}
!72 = !{i64 5004}
