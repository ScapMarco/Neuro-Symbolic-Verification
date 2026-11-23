source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

%_IO_FILE = type { i32 }

@global_var_4010 = global i64 0
@global_var_2008 = constant [3 x i8] c"rb\00"
@global_var_200b = constant [10 x i8] c"image.jpg\00"
@global_var_2018 = constant [38 x i8] c"The image is classified as class %d.\0A\00"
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

define i32 @function_10c0(i64* %ptr, i32 %size, i32 %n, %_IO_FILE* %stream) local_unnamed_addr {
dec_label_pc_10c0:
  %0 = call i32 @fread(i64* %ptr, i32 %size, i32 %n, %_IO_FILE* %stream), !insn.addr !8
  ret i32 %0, !insn.addr !8
}

define i32 @function_10d0(%_IO_FILE* %stream) local_unnamed_addr {
dec_label_pc_10d0:
  %0 = call i32 @fclose(%_IO_FILE* %stream), !insn.addr !9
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

define %_IO_FILE* @function_1110(i8* %filename, i8* %modes) local_unnamed_addr {
dec_label_pc_1110:
  %0 = call %_IO_FILE* @fopen(i8* %filename, i8* %modes), !insn.addr !13
  ret %_IO_FILE* %0, !insn.addr !13
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_1120:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !14
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !14
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !14
  %3 = call i32 @__libc_start_main(i64 4893, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !14
  %4 = call i64 @__asm_hlt(), !insn.addr !15
  unreachable, !insn.addr !15
}

define i64 @deregister_tm_clones() local_unnamed_addr {
dec_label_pc_1150:
  ret i64 ptrtoint (i64* @global_var_4010 to i64), !insn.addr !16
}

define i64 @register_tm_clones() local_unnamed_addr {
dec_label_pc_1180:
  ret i64 0, !insn.addr !17
}

define i64 @__do_global_dtors_aux() local_unnamed_addr {
dec_label_pc_11c0:
  %0 = alloca i64
  %1 = load i64, i64* %0
  %2 = load i8, i8* bitcast (i64* @global_var_4010 to i8*), align 8, !insn.addr !18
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
  store i8 1, i8* bitcast (i64* @global_var_4010 to i8*), align 8, !insn.addr !25
  ret i64 %9, !insn.addr !26

dec_label_pc_11f8:                                ; preds = %dec_label_pc_11c0
  ret i64 %1, !insn.addr !27
}

define i64 @frame_dummy() local_unnamed_addr {
dec_label_pc_1200:
  %0 = call i64 @register_tm_clones(), !insn.addr !28
  ret i64 %0, !insn.addr !28
}

define i64 @read_image(i64* %arg1, i64 %arg2) local_unnamed_addr {
dec_label_pc_1209:
  %storemerge.reg2mem = alloca i64, !insn.addr !29
  %0 = inttoptr i64 %arg2 to i8*, !insn.addr !30
  %1 = call %_IO_FILE* @fopen(i8* %0, i8* getelementptr inbounds ([3 x i8], [3 x i8]* @global_var_2008, i64 0, i64 0)), !insn.addr !30
  %2 = icmp eq %_IO_FILE* %1, null, !insn.addr !31
  %3 = icmp eq i1 %2, false, !insn.addr !32
  store i64 4294967295, i64* %storemerge.reg2mem, !insn.addr !32
  br i1 %3, label %dec_label_pc_1248, label %dec_label_pc_12e6, !insn.addr !32

dec_label_pc_1248:                                ; preds = %dec_label_pc_1209
  %4 = ptrtoint i64* %arg1 to i64
  %5 = add i64 %4, 8, !insn.addr !33
  %6 = inttoptr i64 %5 to i64*, !insn.addr !34
  %7 = call i32 @fread(i64* %6, i32 4, i32 1, %_IO_FILE* %1), !insn.addr !34
  %8 = add i64 %4, 12, !insn.addr !35
  %9 = inttoptr i64 %8 to i64*, !insn.addr !36
  %10 = call i32 @fread(i64* %9, i32 4, i32 1, %_IO_FILE* %1), !insn.addr !36
  %11 = inttoptr i64 %5 to i32*, !insn.addr !37
  %12 = load i32, i32* %11, align 4, !insn.addr !37
  %13 = inttoptr i64 %8 to i32*, !insn.addr !38
  %14 = load i32, i32* %13, align 4, !insn.addr !38
  %15 = mul i32 %14, %12, !insn.addr !39
  %16 = sext i32 %15 to i64, !insn.addr !40
  %17 = call i64* @malloc(i32 %15), !insn.addr !41
  %18 = ptrtoint i64* %17 to i64, !insn.addr !41
  store i64 %18, i64* %arg1, align 8, !insn.addr !42
  %19 = load i32, i32* %11, align 4, !insn.addr !43
  %20 = load i32, i32* %13, align 4, !insn.addr !44
  %21 = mul i32 %20, %19, !insn.addr !45
  %22 = inttoptr i64 %16 to i64*, !insn.addr !46
  %23 = call i32 @fread(i64* %22, i32 1, i32 %21, %_IO_FILE* %1), !insn.addr !46
  %24 = call i32 @fclose(%_IO_FILE* %1), !insn.addr !47
  store i64 0, i64* %storemerge.reg2mem, !insn.addr !48
  br label %dec_label_pc_12e6, !insn.addr !48

dec_label_pc_12e6:                                ; preds = %dec_label_pc_1209, %dec_label_pc_1248
  %storemerge.reload = load i64, i64* %storemerge.reg2mem
  ret i64 %storemerge.reload, !insn.addr !49

; uselistorder directives
  uselistorder i64 %4, { 1, 0 }
  uselistorder %_IO_FILE* %1, { 1, 0, 3, 2, 4 }
  uselistorder i64* %storemerge.reg2mem, { 0, 2, 1 }
  uselistorder i32 (i64*, i32, i32, %_IO_FILE*)* @fread, { 2, 1, 0, 3 }
  uselistorder label %dec_label_pc_12e6, { 1, 0 }
}

define i64 @free_image(i64* %arg1) local_unnamed_addr {
dec_label_pc_12e8:
  call void @free(i64* %arg1), !insn.addr !50
  ret i64 ptrtoint (i32* @0 to i64), !insn.addr !51
}

define i64 @classify_image(i64* %arg1) local_unnamed_addr {
dec_label_pc_130a:
  ret i64 1, !insn.addr !52
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_131d:
  %rax.0.reg2mem = alloca i64, !insn.addr !53
  %storemerge.reg2mem = alloca i64, !insn.addr !53
  %stack_var_-40 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !54
  %1 = call i64 @read_image(i64* nonnull %stack_var_-40, i64 ptrtoint ([10 x i8]* @global_var_200b to i64)), !insn.addr !55
  %2 = trunc i64 %1 to i32, !insn.addr !56
  %3 = icmp eq i32 %2, 0, !insn.addr !56
  store i64 4294967295, i64* %storemerge.reg2mem, !insn.addr !57
  br i1 %3, label %dec_label_pc_1359, label %dec_label_pc_1392, !insn.addr !57

dec_label_pc_1359:                                ; preds = %dec_label_pc_131d
  %4 = call i64 @classify_image(i64* nonnull %stack_var_-40), !insn.addr !58
  %5 = and i64 %4, 4294967295, !insn.addr !59
  %6 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([38 x i8], [38 x i8]* @global_var_2018, i64 0, i64 0), i64 %5), !insn.addr !60
  %7 = call i64 @free_image(i64* nonnull %stack_var_-40), !insn.addr !61
  store i64 0, i64* %storemerge.reg2mem, !insn.addr !62
  br label %dec_label_pc_1392, !insn.addr !62

dec_label_pc_1392:                                ; preds = %dec_label_pc_131d, %dec_label_pc_1359
  %storemerge.reload = load i64, i64* %storemerge.reg2mem
  %8 = call i64 @__readfsqword(i64 40), !insn.addr !63
  %9 = icmp eq i64 %0, %8, !insn.addr !63
  store i64 %storemerge.reload, i64* %rax.0.reg2mem, !insn.addr !64
  br i1 %9, label %dec_label_pc_13a6, label %dec_label_pc_13a1, !insn.addr !64

dec_label_pc_13a1:                                ; preds = %dec_label_pc_1392
  call void @__stack_chk_fail(), !insn.addr !65
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !65
  br label %dec_label_pc_13a6, !insn.addr !65

dec_label_pc_13a6:                                ; preds = %dec_label_pc_13a1, %dec_label_pc_1392
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !66

; uselistorder directives
  uselistorder i64* %storemerge.reg2mem, { 0, 2, 1 }
  uselistorder i64 ptrtoint (i32* @0 to i64), { 0, 2, 1 }
  uselistorder i64 0, { 0, 4, 5, 1, 6, 7, 9, 3, 2, 10, 8 }
  uselistorder i64 4294967295, { 2, 0, 1 }
  uselistorder label %dec_label_pc_1392, { 1, 0 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_13a8:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !67

; uselistorder directives
  uselistorder i32 1, { 1, 9, 3, 2, 6, 7, 8, 4, 0, 10, 5 }
}

declare void @free(i64*) local_unnamed_addr

declare i32 @fread(i64*, i32, i32, %_IO_FILE*) local_unnamed_addr

declare i32 @fclose(%_IO_FILE*) local_unnamed_addr

declare void @__stack_chk_fail() local_unnamed_addr

declare i32 @printf(i8*, ...) local_unnamed_addr

declare i64* @malloc(i32) local_unnamed_addr

declare %_IO_FILE* @fopen(i8*, i8*) local_unnamed_addr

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
!30 = !{i64 4654}
!31 = !{i64 4663}
!32 = !{i64 4668}
!33 = !{i64 4684}
!34 = !{i64 4705}
!35 = !{i64 4714}
!36 = !{i64 4735}
!37 = !{i64 4744}
!38 = !{i64 4751}
!39 = !{i64 4754}
!40 = !{i64 4757}
!41 = !{i64 4762}
!42 = !{i64 4774}
!43 = !{i64 4781}
!44 = !{i64 4788}
!45 = !{i64 4791}
!46 = !{i64 4816}
!47 = !{i64 4828}
!48 = !{i64 4833}
!49 = !{i64 4839}
!50 = !{i64 4866}
!51 = !{i64 4873}
!52 = !{i64 4892}
!53 = !{i64 4893}
!54 = !{i64 4905}
!55 = !{i64 4937}
!56 = !{i64 4942}
!57 = !{i64 4944}
!58 = !{i64 4960}
!59 = !{i64 4971}
!60 = !{i64 4988}
!61 = !{i64 5000}
!62 = !{i64 5005}
!63 = !{i64 5014}
!64 = !{i64 5023}
!65 = !{i64 5025}
!66 = !{i64 5031}
!67 = !{i64 5044}
