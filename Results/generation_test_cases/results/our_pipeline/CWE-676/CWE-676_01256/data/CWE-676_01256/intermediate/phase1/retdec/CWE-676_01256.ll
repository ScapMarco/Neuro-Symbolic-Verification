source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

%_IO_FILE = type { i32 }
%_TYPEDEF___mbstate_t = type { i32, i64 }

@global_var_2004 = constant [19 x i8] c"Conversion failed\0A\00"
@global_var_2017 = constant [22 x i8] c"Converted string: %s\0A\00"
@0 = external global i32
@global_var_4028 = local_unnamed_addr global i8 0
@global_var_4020 = local_unnamed_addr global %_IO_FILE* null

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

define void @function_10b0(i64* %d) local_unnamed_addr {
dec_label_pc_10b0:
  call void @__cxa_finalize(i64* %d), !insn.addr !6
  ret void, !insn.addr !6
}

define void @function_10c0(i64* %ptr) local_unnamed_addr {
dec_label_pc_10c0:
  call void @free(i64* %ptr), !insn.addr !7
  ret void, !insn.addr !7
}

define i32 @function_10d0(i32* %pwcs, i8* %s, i32 %n) local_unnamed_addr {
dec_label_pc_10d0:
  %0 = call i32 @mbstowcs(i32* %pwcs, i8* %s, i32 %n), !insn.addr !8
  ret i32 %0, !insn.addr !8
}

define i32 @function_10e0(i8* %dst, i32** %src, i32 %len, %_TYPEDEF___mbstate_t* %ps) local_unnamed_addr {
dec_label_pc_10e0:
  %0 = call i32 @wcsrtombs(i8* %dst, i32** %src, i32 %len, %_TYPEDEF___mbstate_t* %ps), !insn.addr !9
  ret i32 %0, !insn.addr !9
}

define i32 @function_10f0(i8* %s) local_unnamed_addr {
dec_label_pc_10f0:
  %0 = call i32 @strlen(i8* %s), !insn.addr !10
  ret i32 %0, !insn.addr !10
}

define void @function_1100() local_unnamed_addr {
dec_label_pc_1100:
  call void @__stack_chk_fail(), !insn.addr !11
  ret void, !insn.addr !11
}

define i32 @function_1110(i8* %format, ...) local_unnamed_addr {
dec_label_pc_1110:
  %0 = call i32 (i8*, ...) @printf(i8* %format), !insn.addr !12
  ret i32 %0, !insn.addr !12
}

define i64* @function_1120(i32 %size) local_unnamed_addr {
dec_label_pc_1120:
  %0 = call i64* @malloc(i32 %size), !insn.addr !13
  ret i64* %0, !insn.addr !13
}

define i32 @function_1130(i64* %ptr, i32 %size, i32 %n, %_IO_FILE* %s) local_unnamed_addr {
dec_label_pc_1130:
  %0 = call i32 @fwrite(i64* %ptr, i32 %size, i32 %n, %_IO_FILE* %s), !insn.addr !14
  ret i32 %0, !insn.addr !14
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_1140:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !15
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !15
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !15
  %3 = call i32 @__libc_start_main(i64 5004, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !15
  %4 = call i64 @__asm_hlt(), !insn.addr !16
  unreachable, !insn.addr !16
}

define i64 @deregister_tm_clones() local_unnamed_addr {
dec_label_pc_1170:
  ret i64 16400, !insn.addr !17
}

define i64 @register_tm_clones() local_unnamed_addr {
dec_label_pc_11a0:
  ret i64 0, !insn.addr !18
}

define i64 @__do_global_dtors_aux() local_unnamed_addr {
dec_label_pc_11e0:
  %0 = alloca i64
  %1 = load i64, i64* %0
  %2 = load i8, i8* @global_var_4028, align 1, !insn.addr !19
  %3 = icmp eq i8 %2, 0, !insn.addr !19
  %4 = icmp eq i1 %3, false, !insn.addr !20
  br i1 %4, label %dec_label_pc_1218, label %dec_label_pc_11ed, !insn.addr !20

dec_label_pc_11ed:                                ; preds = %dec_label_pc_11e0
  %5 = load i64, i64* inttoptr (i64 16376 to i64*), align 8, !insn.addr !21
  %6 = icmp eq i64 %5, 0, !insn.addr !21
  br i1 %6, label %dec_label_pc_1207, label %dec_label_pc_11fb, !insn.addr !22

dec_label_pc_11fb:                                ; preds = %dec_label_pc_11ed
  %7 = load i64, i64* inttoptr (i64 16392 to i64*), align 8, !insn.addr !23
  %8 = inttoptr i64 %7 to i64*, !insn.addr !24
  call void @__cxa_finalize(i64* %8), !insn.addr !24
  br label %dec_label_pc_1207, !insn.addr !24

dec_label_pc_1207:                                ; preds = %dec_label_pc_11fb, %dec_label_pc_11ed
  %9 = call i64 @deregister_tm_clones(), !insn.addr !25
  store i8 1, i8* @global_var_4028, align 1, !insn.addr !26
  ret i64 %9, !insn.addr !27

dec_label_pc_1218:                                ; preds = %dec_label_pc_11e0
  ret i64 %1, !insn.addr !28

; uselistorder directives
  uselistorder i8 0, { 1, 0 }
  uselistorder i8* @global_var_4028, { 1, 0 }
}

define i64 @frame_dummy() local_unnamed_addr {
dec_label_pc_1220:
  %0 = call i64 @register_tm_clones(), !insn.addr !29
  ret i64 %0, !insn.addr !29
}

define i64 @function_bad(i64 %arg1) local_unnamed_addr {
dec_label_pc_1229:
  %rax.0.reg2mem = alloca i64, !insn.addr !30
  %stack_var_-120 = alloca i64, align 8
  %stack_var_-136 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !31
  store i64 %arg1, i64* %stack_var_-136, align 8, !insn.addr !32
  %1 = bitcast i64* %stack_var_-120 to i8*, !insn.addr !33
  %2 = bitcast i64* %stack_var_-136 to i32**, !insn.addr !33
  %3 = call i32 @wcsrtombs(i8* nonnull %1, i32** nonnull %2, i32 100, %_TYPEDEF___mbstate_t* null), !insn.addr !33
  %4 = icmp eq i32 %3, -1, !insn.addr !34
  %5 = icmp eq i1 %4, false, !insn.addr !35
  br i1 %5, label %dec_label_pc_12a3, label %dec_label_pc_127e, !insn.addr !35

dec_label_pc_127e:                                ; preds = %dec_label_pc_1229
  %6 = load %_IO_FILE*, %_IO_FILE** @global_var_4020, align 8, !insn.addr !36
  %7 = call i32 @fwrite(i64* bitcast ([19 x i8]* @global_var_2004 to i64*), i32 1, i32 18, %_IO_FILE* %6), !insn.addr !37
  br label %dec_label_pc_12be, !insn.addr !38

dec_label_pc_12a3:                                ; preds = %dec_label_pc_1229
  %8 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([22 x i8], [22 x i8]* @global_var_2017, i64 0, i64 0), i64* nonnull %stack_var_-120), !insn.addr !39
  br label %dec_label_pc_12be, !insn.addr !39

dec_label_pc_12be:                                ; preds = %dec_label_pc_12a3, %dec_label_pc_127e
  %9 = call i64 @__readfsqword(i64 40), !insn.addr !40
  %10 = icmp eq i64 %0, %9, !insn.addr !40
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !41
  br i1 %10, label %dec_label_pc_12d2, label %dec_label_pc_12cd, !insn.addr !41

dec_label_pc_12cd:                                ; preds = %dec_label_pc_12be
  call void @__stack_chk_fail(), !insn.addr !42
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !42
  br label %dec_label_pc_12d2, !insn.addr !42

dec_label_pc_12d2:                                ; preds = %dec_label_pc_12cd, %dec_label_pc_12be
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !43
}

define i64 @function_good(i64 %arg1) local_unnamed_addr {
dec_label_pc_12d4:
  %rax.0.reg2mem = alloca i64, !insn.addr !44
  %stack_var_-120 = alloca i64, align 8
  %stack_var_-136 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !45
  store i64 %arg1, i64* %stack_var_-136, align 8, !insn.addr !46
  %1 = icmp eq i64 %arg1, 0, !insn.addr !47
  br i1 %1, label %dec_label_pc_1376, label %dec_label_pc_130e, !insn.addr !48

dec_label_pc_130e:                                ; preds = %dec_label_pc_12d4
  %2 = bitcast i64* %stack_var_-120 to i8*, !insn.addr !49
  %3 = bitcast i64* %stack_var_-136 to i32**, !insn.addr !49
  %4 = call i32 @wcsrtombs(i8* nonnull %2, i32** nonnull %3, i32 100, %_TYPEDEF___mbstate_t* null), !insn.addr !49
  %5 = icmp eq i32 %4, -1, !insn.addr !50
  %6 = icmp eq i1 %5, false, !insn.addr !51
  br i1 %6, label %dec_label_pc_1358, label %dec_label_pc_1333, !insn.addr !51

dec_label_pc_1333:                                ; preds = %dec_label_pc_130e
  %7 = load %_IO_FILE*, %_IO_FILE** @global_var_4020, align 8, !insn.addr !52
  %8 = call i32 @fwrite(i64* bitcast ([19 x i8]* @global_var_2004 to i64*), i32 1, i32 18, %_IO_FILE* %7), !insn.addr !53
  br label %dec_label_pc_1376, !insn.addr !54

dec_label_pc_1358:                                ; preds = %dec_label_pc_130e
  %9 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([22 x i8], [22 x i8]* @global_var_2017, i64 0, i64 0), i64* nonnull %stack_var_-120), !insn.addr !55
  br label %dec_label_pc_1376, !insn.addr !56

dec_label_pc_1376:                                ; preds = %dec_label_pc_12d4, %dec_label_pc_1358, %dec_label_pc_1333
  %10 = call i64 @__readfsqword(i64 40), !insn.addr !57
  %11 = icmp eq i64 %0, %10, !insn.addr !57
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !58
  br i1 %11, label %dec_label_pc_138a, label %dec_label_pc_1385, !insn.addr !58

dec_label_pc_1385:                                ; preds = %dec_label_pc_1376
  call void @__stack_chk_fail(), !insn.addr !59
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !59
  br label %dec_label_pc_138a, !insn.addr !59

dec_label_pc_138a:                                ; preds = %dec_label_pc_1385, %dec_label_pc_1376
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !60

; uselistorder directives
  uselistorder void ()* @__stack_chk_fail, { 1, 0, 2 }
  uselistorder i32 (i64*, i32, i32, %_IO_FILE*)* @fwrite, { 1, 0, 2 }
  uselistorder %_IO_FILE** @global_var_4020, { 1, 0 }
  uselistorder i32 (i8*, i32**, i32, %_TYPEDEF___mbstate_t*)* @wcsrtombs, { 1, 0, 2 }
  uselistorder i64 %arg1, { 1, 0 }
  uselistorder label %dec_label_pc_1376, { 1, 2, 0 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_138c:
  %rax.0.reg2mem = alloca i64, !insn.addr !61
  %0 = trunc i64 %argc to i32, !insn.addr !62
  %1 = icmp sgt i32 %0, 1, !insn.addr !63
  store i64 1, i64* %rax.0.reg2mem, !insn.addr !63
  br i1 %1, label %dec_label_pc_13af, label %dec_label_pc_143e, !insn.addr !63

dec_label_pc_13af:                                ; preds = %dec_label_pc_138c
  %2 = ptrtoint i8** %argv to i64, !insn.addr !64
  %3 = add i64 %2, 8, !insn.addr !65
  %4 = inttoptr i64 %3 to i64*, !insn.addr !66
  %5 = load i64, i64* %4, align 8, !insn.addr !66
  %6 = inttoptr i64 %5 to i8*, !insn.addr !67
  %7 = call i32 @strlen(i8* %6), !insn.addr !67
  %8 = mul i32 %7, 4, !insn.addr !68
  %9 = add i32 %8, 4, !insn.addr !69
  %10 = call i64* @malloc(i32 %9), !insn.addr !70
  %11 = icmp eq i64* %10, null, !insn.addr !71
  %12 = icmp eq i1 %11, false, !insn.addr !72
  store i64 1, i64* %rax.0.reg2mem, !insn.addr !72
  br i1 %12, label %dec_label_pc_13e4, label %dec_label_pc_143e, !insn.addr !72

dec_label_pc_13e4:                                ; preds = %dec_label_pc_13af
  %13 = bitcast i64* %10 to i32*
  %14 = load i64, i64* %4, align 8, !insn.addr !73
  %15 = inttoptr i64 %14 to i8*, !insn.addr !74
  %16 = call i32 @strlen(i8* %15), !insn.addr !74
  %17 = add i32 %16, 1, !insn.addr !75
  %18 = load i64, i64* %4, align 8, !insn.addr !76
  %19 = inttoptr i64 %18 to i8*, !insn.addr !77
  %20 = call i32 @mbstowcs(i32* %13, i8* %19, i32 %17), !insn.addr !77
  %21 = ptrtoint i64* %10 to i64, !insn.addr !78
  %22 = call i64 @function_bad(i64 %21), !insn.addr !79
  %23 = call i64 @function_good(i64 %21), !insn.addr !80
  call void @free(i64* %10), !insn.addr !81
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !82
  br label %dec_label_pc_143e, !insn.addr !82

dec_label_pc_143e:                                ; preds = %dec_label_pc_13af, %dec_label_pc_138c, %dec_label_pc_13e4
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !83

; uselistorder directives
  uselistorder i64 %21, { 1, 0 }
  uselistorder i64* %10, { 0, 1, 3, 2 }
  uselistorder i64* %rax.0.reg2mem, { 0, 3, 1, 2 }
  uselistorder i64 0, { 0, 1, 7, 2, 5, 6, 8, 4, 3, 9 }
  uselistorder i32 4, { 1, 0 }
  uselistorder i32 (i8*)* @strlen, { 1, 0, 2 }
  uselistorder label %dec_label_pc_143e, { 2, 0, 1 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_1440:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !84

; uselistorder directives
  uselistorder i32 1, { 1, 6, 9, 2, 7, 11, 10, 3, 8, 13, 12, 4, 0, 14, 5 }
}

declare void @free(i64*) local_unnamed_addr

declare i32 @mbstowcs(i32*, i8*, i32) local_unnamed_addr

declare i32 @wcsrtombs(i8*, i32**, i32, %_TYPEDEF___mbstate_t*) local_unnamed_addr

declare i32 @strlen(i8*) local_unnamed_addr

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
!6 = !{i64 4276}
!7 = !{i64 4292}
!8 = !{i64 4308}
!9 = !{i64 4324}
!10 = !{i64 4340}
!11 = !{i64 4356}
!12 = !{i64 4372}
!13 = !{i64 4388}
!14 = !{i64 4404}
!15 = !{i64 4447}
!16 = !{i64 4453}
!17 = !{i64 4504}
!18 = !{i64 4568}
!19 = !{i64 4580}
!20 = !{i64 4587}
!21 = !{i64 4590}
!22 = !{i64 4601}
!23 = !{i64 4603}
!24 = !{i64 4610}
!25 = !{i64 4615}
!26 = !{i64 4620}
!27 = !{i64 4628}
!28 = !{i64 4632}
!29 = !{i64 4644}
!30 = !{i64 4649}
!31 = !{i64 4671}
!32 = !{i64 4693}
!33 = !{i64 4718}
!34 = !{i64 4727}
!35 = !{i64 4732}
!36 = !{i64 4734}
!37 = !{i64 4764}
!38 = !{i64 4769}
!39 = !{i64 4793}
!40 = !{i64 4802}
!41 = !{i64 4811}
!42 = !{i64 4813}
!43 = !{i64 4819}
!44 = !{i64 4820}
!45 = !{i64 4842}
!46 = !{i64 4864}
!47 = !{i64 4868}
!48 = !{i64 4876}
!49 = !{i64 4899}
!50 = !{i64 4908}
!51 = !{i64 4913}
!52 = !{i64 4915}
!53 = !{i64 4945}
!54 = !{i64 4950}
!55 = !{i64 4974}
!56 = !{i64 4979}
!57 = !{i64 4986}
!58 = !{i64 4995}
!59 = !{i64 4997}
!60 = !{i64 5003}
!61 = !{i64 5004}
!62 = !{i64 5016}
!63 = !{i64 5027}
!64 = !{i64 5039}
!65 = !{i64 5043}
!66 = !{i64 5047}
!67 = !{i64 5053}
!68 = !{i64 5058}
!69 = !{i64 5062}
!70 = !{i64 5069}
!71 = !{i64 5078}
!72 = !{i64 5083}
!73 = !{i64 5100}
!74 = !{i64 5106}
!75 = !{i64 5111}
!76 = !{i64 5123}
!77 = !{i64 5136}
!78 = !{i64 5141}
!79 = !{i64 5148}
!80 = !{i64 5160}
!81 = !{i64 5172}
!82 = !{i64 5177}
!83 = !{i64 5183}
!84 = !{i64 5196}
