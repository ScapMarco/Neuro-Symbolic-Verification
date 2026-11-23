source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

%_IO_FILE = type { i32 }
%_TYPEDEF___mbstate_t = type { i32, i64 }

@global_var_2004 = constant [18 x i8] c"Conversion error\0A\00"
@global_var_2016 = constant [22 x i8] c"Converted string: %s\0A\00"
@0 = external global i32
@global_var_4028 = local_unnamed_addr global i8 0
@global_var_4020 = local_unnamed_addr global %_IO_FILE* null
@global_var_3e8 = global i32 0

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

define void @function_10a0(i64* %d) local_unnamed_addr {
dec_label_pc_10a0:
  call void @__cxa_finalize(i64* %d), !insn.addr !6
  ret void, !insn.addr !6
}

define void @function_10b0(i64* %ptr) local_unnamed_addr {
dec_label_pc_10b0:
  call void @free(i64* %ptr), !insn.addr !7
  ret void, !insn.addr !7
}

define i32 @function_10c0(i32* %pwcs, i8* %s, i32 %n) local_unnamed_addr {
dec_label_pc_10c0:
  %0 = call i32 @mbstowcs(i32* %pwcs, i8* %s, i32 %n), !insn.addr !8
  ret i32 %0, !insn.addr !8
}

define i32 @function_10d0(i8* %dst, i32** %src, i32 %len, %_TYPEDEF___mbstate_t* %ps) local_unnamed_addr {
dec_label_pc_10d0:
  %0 = call i32 @wcsrtombs(i8* %dst, i32** %src, i32 %len, %_TYPEDEF___mbstate_t* %ps), !insn.addr !9
  ret i32 %0, !insn.addr !9
}

define void @function_10e0() local_unnamed_addr {
dec_label_pc_10e0:
  call void @__stack_chk_fail(), !insn.addr !10
  ret void, !insn.addr !10
}

define i32 @function_10f0(i8* %format, ...) local_unnamed_addr {
dec_label_pc_10f0:
  %0 = call i32 (i8*, ...) @printf(i8* %format), !insn.addr !11
  ret i32 %0, !insn.addr !11
}

define i64* @function_1100(i32 %size) local_unnamed_addr {
dec_label_pc_1100:
  %0 = call i64* @malloc(i32 %size), !insn.addr !12
  ret i64* %0, !insn.addr !12
}

define i32 @function_1110(i64* %ptr, i32 %size, i32 %n, %_IO_FILE* %s) local_unnamed_addr {
dec_label_pc_1110:
  %0 = call i32 @fwrite(i64* %ptr, i32 %size, i32 %n, %_IO_FILE* %s), !insn.addr !13
  ret i32 %0, !insn.addr !13
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_1120:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !14
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !14
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !14
  %3 = call i32 @__libc_start_main(i64 4975, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !14
  %4 = call i64 @__asm_hlt(), !insn.addr !15
  unreachable, !insn.addr !15
}

define i64 @deregister_tm_clones() local_unnamed_addr {
dec_label_pc_1150:
  ret i64 16400, !insn.addr !16
}

define i64 @register_tm_clones() local_unnamed_addr {
dec_label_pc_1180:
  ret i64 0, !insn.addr !17
}

define i64 @__do_global_dtors_aux() local_unnamed_addr {
dec_label_pc_11c0:
  %0 = alloca i64
  %1 = load i64, i64* %0
  %2 = load i8, i8* @global_var_4028, align 1, !insn.addr !18
  %3 = icmp eq i8 %2, 0, !insn.addr !18
  %4 = icmp eq i1 %3, false, !insn.addr !19
  br i1 %4, label %dec_label_pc_11f8, label %dec_label_pc_11cd, !insn.addr !19

dec_label_pc_11cd:                                ; preds = %dec_label_pc_11c0
  %5 = load i64, i64* inttoptr (i64 16376 to i64*), align 8, !insn.addr !20
  %6 = icmp eq i64 %5, 0, !insn.addr !20
  br i1 %6, label %dec_label_pc_11e7, label %dec_label_pc_11db, !insn.addr !21

dec_label_pc_11db:                                ; preds = %dec_label_pc_11cd
  %7 = load i64, i64* inttoptr (i64 16392 to i64*), align 8, !insn.addr !22
  %8 = inttoptr i64 %7 to i64*, !insn.addr !23
  call void @__cxa_finalize(i64* %8), !insn.addr !23
  br label %dec_label_pc_11e7, !insn.addr !23

dec_label_pc_11e7:                                ; preds = %dec_label_pc_11db, %dec_label_pc_11cd
  %9 = call i64 @deregister_tm_clones(), !insn.addr !24
  store i8 1, i8* @global_var_4028, align 1, !insn.addr !25
  ret i64 %9, !insn.addr !26

dec_label_pc_11f8:                                ; preds = %dec_label_pc_11c0
  ret i64 %1, !insn.addr !27

; uselistorder directives
  uselistorder i8* @global_var_4028, { 1, 0 }
}

define i64 @frame_dummy() local_unnamed_addr {
dec_label_pc_1200:
  %0 = call i64 @register_tm_clones(), !insn.addr !28
  ret i64 %0, !insn.addr !28
}

define i64 @function_bad(i64 %arg1) local_unnamed_addr {
dec_label_pc_1209:
  %rax.0.reg2mem = alloca i64, !insn.addr !29
  %stack_var_-120 = alloca i64, align 8
  %stack_var_-136 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !30
  store i64 %arg1, i64* %stack_var_-136, align 8, !insn.addr !31
  %1 = bitcast i64* %stack_var_-120 to i8*, !insn.addr !32
  %2 = bitcast i64* %stack_var_-136 to i32**, !insn.addr !32
  %3 = call i32 @wcsrtombs(i8* nonnull %1, i32** nonnull %2, i32 100, %_TYPEDEF___mbstate_t* null), !insn.addr !32
  %4 = icmp eq i32 %3, -1, !insn.addr !33
  %5 = icmp eq i1 %4, false, !insn.addr !34
  br i1 %5, label %dec_label_pc_1283, label %dec_label_pc_125e, !insn.addr !34

dec_label_pc_125e:                                ; preds = %dec_label_pc_1209
  %6 = load %_IO_FILE*, %_IO_FILE** @global_var_4020, align 8, !insn.addr !35
  %7 = call i32 @fwrite(i64* bitcast ([18 x i8]* @global_var_2004 to i64*), i32 1, i32 17, %_IO_FILE* %6), !insn.addr !36
  br label %dec_label_pc_129e, !insn.addr !37

dec_label_pc_1283:                                ; preds = %dec_label_pc_1209
  %8 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([22 x i8], [22 x i8]* @global_var_2016, i64 0, i64 0), i64* nonnull %stack_var_-120), !insn.addr !38
  br label %dec_label_pc_129e, !insn.addr !38

dec_label_pc_129e:                                ; preds = %dec_label_pc_1283, %dec_label_pc_125e
  %9 = call i64 @__readfsqword(i64 40), !insn.addr !39
  %10 = icmp eq i64 %0, %9, !insn.addr !39
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !40
  br i1 %10, label %dec_label_pc_12b3, label %dec_label_pc_12ae, !insn.addr !40

dec_label_pc_12ae:                                ; preds = %dec_label_pc_129e
  call void @__stack_chk_fail(), !insn.addr !41
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !41
  br label %dec_label_pc_12b3, !insn.addr !41

dec_label_pc_12b3:                                ; preds = %dec_label_pc_12ae, %dec_label_pc_129e
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !42
}

define i64 @function_good(i64 %arg1) local_unnamed_addr {
dec_label_pc_12b5:
  %rax.0.reg2mem = alloca i64, !insn.addr !43
  %stack_var_-120 = alloca i64, align 8
  %stack_var_-136 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !44
  store i64 %arg1, i64* %stack_var_-136, align 8, !insn.addr !45
  %1 = bitcast i64* %stack_var_-120 to i8*, !insn.addr !46
  %2 = bitcast i64* %stack_var_-136 to i32**, !insn.addr !46
  %3 = call i32 @wcsrtombs(i8* nonnull %1, i32** nonnull %2, i32 100, %_TYPEDEF___mbstate_t* null), !insn.addr !46
  %4 = icmp eq i32 %3, -1, !insn.addr !47
  %5 = icmp eq i1 %4, false, !insn.addr !48
  br i1 %5, label %dec_label_pc_132f, label %dec_label_pc_130a, !insn.addr !48

dec_label_pc_130a:                                ; preds = %dec_label_pc_12b5
  %6 = load %_IO_FILE*, %_IO_FILE** @global_var_4020, align 8, !insn.addr !49
  %7 = call i32 @fwrite(i64* bitcast ([18 x i8]* @global_var_2004 to i64*), i32 1, i32 17, %_IO_FILE* %6), !insn.addr !50
  br label %dec_label_pc_1358, !insn.addr !51

dec_label_pc_132f:                                ; preds = %dec_label_pc_12b5
  %8 = sext i32 %3 to i64, !insn.addr !46
  %9 = ptrtoint i64* %stack_var_-120 to i64, !insn.addr !52
  %10 = add i64 %8, %9, !insn.addr !53
  %11 = inttoptr i64 %10 to i8*, !insn.addr !54
  store i8 0, i8* %11, align 1, !insn.addr !54
  %12 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([22 x i8], [22 x i8]* @global_var_2016, i64 0, i64 0), i64* nonnull %stack_var_-120), !insn.addr !55
  br label %dec_label_pc_1358, !insn.addr !55

dec_label_pc_1358:                                ; preds = %dec_label_pc_132f, %dec_label_pc_130a
  %13 = call i64 @__readfsqword(i64 40), !insn.addr !56
  %14 = icmp eq i64 %0, %13, !insn.addr !56
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !57
  br i1 %14, label %dec_label_pc_136d, label %dec_label_pc_1368, !insn.addr !57

dec_label_pc_1368:                                ; preds = %dec_label_pc_1358
  call void @__stack_chk_fail(), !insn.addr !58
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !58
  br label %dec_label_pc_136d, !insn.addr !58

dec_label_pc_136d:                                ; preds = %dec_label_pc_1368, %dec_label_pc_1358
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !59

; uselistorder directives
  uselistorder i32 %3, { 1, 0 }
  uselistorder i64* %stack_var_-120, { 0, 2, 1 }
  uselistorder void ()* @__stack_chk_fail, { 1, 0, 2 }
  uselistorder i8 0, { 1, 2, 0 }
  uselistorder i32 (i64*, i32, i32, %_IO_FILE*)* @fwrite, { 1, 0, 2 }
  uselistorder %_IO_FILE** @global_var_4020, { 1, 0 }
  uselistorder i32 (i8*, i32**, i32, %_TYPEDEF___mbstate_t*)* @wcsrtombs, { 1, 0, 2 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_136f:
  %rax.0.reg2mem = alloca i64, !insn.addr !60
  %0 = trunc i64 %argc to i32, !insn.addr !61
  %1 = icmp eq i32 %0, 2, !insn.addr !62
  store i64 1, i64* %rax.0.reg2mem, !insn.addr !63
  br i1 %1, label %dec_label_pc_138f, label %dec_label_pc_13f3, !insn.addr !63

dec_label_pc_138f:                                ; preds = %dec_label_pc_136f
  %2 = call i64* @malloc(i32 4000), !insn.addr !64
  %3 = icmp eq i64* %2, null, !insn.addr !65
  %4 = icmp eq i1 %3, false, !insn.addr !66
  store i64 1, i64* %rax.0.reg2mem, !insn.addr !66
  br i1 %4, label %dec_label_pc_13ab, label %dec_label_pc_13f3, !insn.addr !66

dec_label_pc_13ab:                                ; preds = %dec_label_pc_138f
  %5 = bitcast i64* %2 to i32*
  %6 = ptrtoint i8** %argv to i64, !insn.addr !67
  %7 = add i64 %6, 8, !insn.addr !68
  %8 = inttoptr i64 %7 to i64*, !insn.addr !69
  %9 = load i64, i64* %8, align 8, !insn.addr !69
  %10 = inttoptr i64 %9 to i8*, !insn.addr !70
  %11 = call i32 @mbstowcs(i32* %5, i8* %10, i32 ptrtoint (i32* @global_var_3e8 to i32)), !insn.addr !70
  %12 = ptrtoint i64* %2 to i64, !insn.addr !71
  %13 = call i64 @function_bad(i64 %12), !insn.addr !72
  %14 = call i64 @function_good(i64 %12), !insn.addr !73
  call void @free(i64* %2), !insn.addr !74
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !75
  br label %dec_label_pc_13f3, !insn.addr !75

dec_label_pc_13f3:                                ; preds = %dec_label_pc_138f, %dec_label_pc_136f, %dec_label_pc_13ab
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !76

; uselistorder directives
  uselistorder i64 %12, { 1, 0 }
  uselistorder i64* %2, { 0, 1, 3, 2 }
  uselistorder i64* %rax.0.reg2mem, { 0, 3, 1, 2 }
  uselistorder i64 0, { 0, 1, 2, 5, 6, 7, 4, 3, 8 }
  uselistorder label %dec_label_pc_13f3, { 2, 0, 1 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_13f8:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !77

; uselistorder directives
  uselistorder i32 1, { 1, 2, 6, 9, 8, 3, 7, 11, 10, 4, 0, 12, 5 }
}

declare void @free(i64*) local_unnamed_addr

declare i32 @mbstowcs(i32*, i8*, i32) local_unnamed_addr

declare i32 @wcsrtombs(i8*, i32**, i32, %_TYPEDEF___mbstate_t*) local_unnamed_addr

declare void @__stack_chk_fail() local_unnamed_addr

declare i32 @printf(i8*, ...) local_unnamed_addr

declare i64* @malloc(i32) local_unnamed_addr

declare i32 @fwrite(i64*, i32, i32, %_IO_FILE*) local_unnamed_addr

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
!6 = !{i64 4260}
!7 = !{i64 4276}
!8 = !{i64 4292}
!9 = !{i64 4308}
!10 = !{i64 4324}
!11 = !{i64 4340}
!12 = !{i64 4356}
!13 = !{i64 4372}
!14 = !{i64 4415}
!15 = !{i64 4421}
!16 = !{i64 4472}
!17 = !{i64 4536}
!18 = !{i64 4548}
!19 = !{i64 4555}
!20 = !{i64 4558}
!21 = !{i64 4569}
!22 = !{i64 4571}
!23 = !{i64 4578}
!24 = !{i64 4583}
!25 = !{i64 4588}
!26 = !{i64 4596}
!27 = !{i64 4600}
!28 = !{i64 4612}
!29 = !{i64 4617}
!30 = !{i64 4639}
!31 = !{i64 4661}
!32 = !{i64 4686}
!33 = !{i64 4695}
!34 = !{i64 4700}
!35 = !{i64 4702}
!36 = !{i64 4732}
!37 = !{i64 4737}
!38 = !{i64 4761}
!39 = !{i64 4771}
!40 = !{i64 4780}
!41 = !{i64 4782}
!42 = !{i64 4788}
!43 = !{i64 4789}
!44 = !{i64 4811}
!45 = !{i64 4833}
!46 = !{i64 4858}
!47 = !{i64 4867}
!48 = !{i64 4872}
!49 = !{i64 4874}
!50 = !{i64 4904}
!51 = !{i64 4909}
!52 = !{i64 4911}
!53 = !{i64 4919}
!54 = !{i64 4922}
!55 = !{i64 4947}
!56 = !{i64 4957}
!57 = !{i64 4966}
!58 = !{i64 4968}
!59 = !{i64 4974}
!60 = !{i64 4975}
!61 = !{i64 4987}
!62 = !{i64 4994}
!63 = !{i64 4998}
!64 = !{i64 5012}
!65 = !{i64 5021}
!66 = !{i64 5026}
!67 = !{i64 5035}
!68 = !{i64 5039}
!69 = !{i64 5043}
!70 = !{i64 5061}
!71 = !{i64 5066}
!72 = !{i64 5073}
!73 = !{i64 5085}
!74 = !{i64 5097}
!75 = !{i64 5102}
!76 = !{i64 5108}
!77 = !{i64 5124}
