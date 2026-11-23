source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

%_IO_FILE = type { i32 }

@global_var_4010 = global i64 0
@global_var_2010 = constant [31 x i8] c"Error: could not open file %s\0A\00"
@global_var_202f = constant i64 7022363541930600704
@global_var_2030 = constant [19 x i8] c"important_data.dat\00"
@global_var_2048 = constant [33 x i8] c"Recovered data from file %s:\0A%s\0A\00"
@0 = external global i32
@1 = internal constant [2 x i8] c"r\00"
@2 = constant i8* getelementptr inbounds ([2 x i8], [2 x i8]* @1, i64 0, i64 0)
@global_var_2008 = constant [2 x i8] c"r\00"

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

define void @function_10d0(i64* %d) local_unnamed_addr {
dec_label_pc_10d0:
  call void @__cxa_finalize(i64* %d), !insn.addr !6
  ret void, !insn.addr !6
}

define void @function_10e0(i64* %ptr) local_unnamed_addr {
dec_label_pc_10e0:
  call void @free(i64* %ptr), !insn.addr !7
  ret void, !insn.addr !7
}

define i32 @function_10f0(i64* %ptr, i32 %size, i32 %n, %_IO_FILE* %stream) local_unnamed_addr {
dec_label_pc_10f0:
  %0 = call i32 @fread(i64* %ptr, i32 %size, i32 %n, %_IO_FILE* %stream), !insn.addr !8
  ret i32 %0, !insn.addr !8
}

define i32 @function_1100(%_IO_FILE* %stream) local_unnamed_addr {
dec_label_pc_1100:
  %0 = call i32 @fclose(%_IO_FILE* %stream), !insn.addr !9
  ret i32 %0, !insn.addr !9
}

define i32 @function_1110(i8* %format, ...) local_unnamed_addr {
dec_label_pc_1110:
  %0 = call i32 (i8*, ...) @printf(i8* %format), !insn.addr !10
  ret i32 %0, !insn.addr !10
}

define void @function_1120(%_IO_FILE* %stream) local_unnamed_addr {
dec_label_pc_1120:
  call void @rewind(%_IO_FILE* %stream), !insn.addr !11
  ret void, !insn.addr !11
}

define i64* @function_1130(i64* %s, i32 %c, i32 %n) local_unnamed_addr {
dec_label_pc_1130:
  %0 = call i64* @memset(i64* %s, i32 %c, i32 %n), !insn.addr !12
  ret i64* %0, !insn.addr !12
}

define i32 @function_1140(%_IO_FILE* %stream) local_unnamed_addr {
dec_label_pc_1140:
  %0 = call i32 @ftell(%_IO_FILE* %stream), !insn.addr !13
  ret i32 %0, !insn.addr !13
}

define i64* @function_1150(i32 %size) local_unnamed_addr {
dec_label_pc_1150:
  %0 = call i64* @malloc(i32 %size), !insn.addr !14
  ret i64* %0, !insn.addr !14
}

define i32 @function_1160(%_IO_FILE* %stream, i32 %off, i32 %whence) local_unnamed_addr {
dec_label_pc_1160:
  %0 = call i32 @fseek(%_IO_FILE* %stream, i32 %off, i32 %whence), !insn.addr !15
  ret i32 %0, !insn.addr !15
}

define %_IO_FILE* @function_1170(i8* %filename, i8* %modes) local_unnamed_addr {
dec_label_pc_1170:
  %0 = call %_IO_FILE* @fopen(i8* %filename, i8* %modes), !insn.addr !16
  ret %_IO_FILE* %0, !insn.addr !16
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_1180:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !17
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !17
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !17
  %3 = call i32 @__libc_start_main(i64 4981, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !17
  %4 = call i64 @__asm_hlt(), !insn.addr !18
  unreachable, !insn.addr !18
}

define i64 @deregister_tm_clones() local_unnamed_addr {
dec_label_pc_11b0:
  ret i64 ptrtoint (i64* @global_var_4010 to i64), !insn.addr !19
}

define i64 @register_tm_clones() local_unnamed_addr {
dec_label_pc_11e0:
  ret i64 0, !insn.addr !20
}

define i64 @__do_global_dtors_aux() local_unnamed_addr {
dec_label_pc_1220:
  %0 = alloca i64
  %1 = load i64, i64* %0
  %2 = load i8, i8* bitcast (i64* @global_var_4010 to i8*), align 8, !insn.addr !21
  %3 = icmp eq i8 %2, 0, !insn.addr !21
  %4 = icmp eq i1 %3, false, !insn.addr !22
  br i1 %4, label %dec_label_pc_1258, label %dec_label_pc_122d, !insn.addr !22

dec_label_pc_122d:                                ; preds = %dec_label_pc_1220
  %5 = load i64, i64* inttoptr (i64 16376 to i64*), align 8, !insn.addr !23
  %6 = icmp eq i64 %5, 0, !insn.addr !23
  br i1 %6, label %dec_label_pc_1247, label %dec_label_pc_123b, !insn.addr !24

dec_label_pc_123b:                                ; preds = %dec_label_pc_122d
  %7 = load i64, i64* inttoptr (i64 16392 to i64*), align 8, !insn.addr !25
  %8 = inttoptr i64 %7 to i64*, !insn.addr !26
  call void @__cxa_finalize(i64* %8), !insn.addr !26
  br label %dec_label_pc_1247, !insn.addr !26

dec_label_pc_1247:                                ; preds = %dec_label_pc_123b, %dec_label_pc_122d
  %9 = call i64 @deregister_tm_clones(), !insn.addr !27
  store i8 1, i8* bitcast (i64* @global_var_4010 to i8*), align 8, !insn.addr !28
  ret i64 %9, !insn.addr !29

dec_label_pc_1258:                                ; preds = %dec_label_pc_1220
  ret i64 %1, !insn.addr !30
}

define i64 @frame_dummy() local_unnamed_addr {
dec_label_pc_1260:
  %0 = call i64 @register_tm_clones(), !insn.addr !31
  ret i64 %0, !insn.addr !31
}

define i64 @recoverData(i64 %arg1) local_unnamed_addr {
dec_label_pc_1269:
  %storemerge.reg2mem = alloca i64, !insn.addr !32
  %0 = inttoptr i64 %arg1 to i8*, !insn.addr !33
  %1 = call %_IO_FILE* @fopen(i8* %0, i8* getelementptr inbounds ([2 x i8], [2 x i8]* @global_var_2008, i64 0, i64 0)), !insn.addr !33
  %2 = icmp eq %_IO_FILE* %1, null, !insn.addr !34
  %3 = icmp eq i1 %2, false, !insn.addr !35
  br i1 %3, label %dec_label_pc_12d4, label %dec_label_pc_129a, !insn.addr !35

dec_label_pc_129a:                                ; preds = %dec_label_pc_1269
  %4 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([31 x i8], [31 x i8]* @global_var_2010, i64 0, i64 0), i8* %0), !insn.addr !36
  store i64 ptrtoint (i64* @global_var_202f to i64), i64* %storemerge.reg2mem, !insn.addr !37
  br label %dec_label_pc_1373, !insn.addr !37

dec_label_pc_12d4:                                ; preds = %dec_label_pc_1269
  %5 = call i32 @fseek(%_IO_FILE* %1, i32 0, i32 2), !insn.addr !38
  %6 = call i32 @ftell(%_IO_FILE* %1), !insn.addr !39
  call void @rewind(%_IO_FILE* %1), !insn.addr !40
  %7 = add i32 %6, 1, !insn.addr !41
  %8 = call i64* @malloc(i32 %7), !insn.addr !42
  %9 = ptrtoint i64* %8 to i64, !insn.addr !42
  %10 = call i64* @memset(i64* %8, i32 0, i32 %7), !insn.addr !43
  %11 = call i32 @fread(i64* %8, i32 %6, i32 1, %_IO_FILE* %1), !insn.addr !44
  %12 = call i32 @fclose(%_IO_FILE* %1), !insn.addr !45
  store i64 %9, i64* %storemerge.reg2mem, !insn.addr !46
  br label %dec_label_pc_1373, !insn.addr !46

dec_label_pc_1373:                                ; preds = %dec_label_pc_12d4, %dec_label_pc_129a
  %storemerge.reload = load i64, i64* %storemerge.reg2mem
  ret i64 %storemerge.reload, !insn.addr !47

; uselistorder directives
  uselistorder %_IO_FILE* %1, { 1, 0, 4, 3, 2, 5 }
  uselistorder i64* %storemerge.reg2mem, { 0, 2, 1 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_1375:
  %0 = call i64 @recoverData(i64 ptrtoint ([19 x i8]* @global_var_2030 to i64)), !insn.addr !48
  %1 = inttoptr i64 %0 to i8*, !insn.addr !49
  %2 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([33 x i8], [33 x i8]* @global_var_2048, i64 0, i64 0), i8* getelementptr inbounds ([19 x i8], [19 x i8]* @global_var_2030, i64 0, i64 0), i8* %1), !insn.addr !49
  %3 = inttoptr i64 %0 to i64*, !insn.addr !50
  call void @free(i64* %3), !insn.addr !50
  ret i64 0, !insn.addr !51

; uselistorder directives
  uselistorder i64 0, { 1, 7, 8, 9, 10, 11, 12, 2, 3, 14, 4, 0, 15, 5, 6, 13 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_13d4:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !52

; uselistorder directives
  uselistorder i32 1, { 1, 4, 6, 2, 0, 5, 3 }
}

declare void @free(i64*) local_unnamed_addr

declare i32 @fread(i64*, i32, i32, %_IO_FILE*) local_unnamed_addr

declare i32 @fclose(%_IO_FILE*) local_unnamed_addr

declare i32 @printf(i8*, ...) local_unnamed_addr

declare void @rewind(%_IO_FILE*) local_unnamed_addr

declare i64* @memset(i64*, i32, i32) local_unnamed_addr

declare i32 @ftell(%_IO_FILE*) local_unnamed_addr

declare i64* @malloc(i32) local_unnamed_addr

declare i32 @fseek(%_IO_FILE*, i32, i32) local_unnamed_addr

declare %_IO_FILE* @fopen(i8*, i8*) local_unnamed_addr

declare i32 @__libc_start_main(i64, i32, i8**, void ()*, void ()*, void ()*) local_unnamed_addr

declare void @__gmon_start__() local_unnamed_addr

declare void @__cxa_finalize(i64*) local_unnamed_addr

declare i64 @__asm_hlt() local_unnamed_addr

!0 = !{i64 4096}
!1 = !{i64 4104}
!2 = !{i64 4111}
!3 = !{i64 4114}
!4 = !{i64 4116}
!5 = !{i64 4122}
!6 = !{i64 4308}
!7 = !{i64 4324}
!8 = !{i64 4340}
!9 = !{i64 4356}
!10 = !{i64 4372}
!11 = !{i64 4388}
!12 = !{i64 4404}
!13 = !{i64 4420}
!14 = !{i64 4436}
!15 = !{i64 4452}
!16 = !{i64 4468}
!17 = !{i64 4511}
!18 = !{i64 4517}
!19 = !{i64 4568}
!20 = !{i64 4632}
!21 = !{i64 4644}
!22 = !{i64 4651}
!23 = !{i64 4654}
!24 = !{i64 4665}
!25 = !{i64 4667}
!26 = !{i64 4674}
!27 = !{i64 4679}
!28 = !{i64 4684}
!29 = !{i64 4692}
!30 = !{i64 4696}
!31 = !{i64 4708}
!32 = !{i64 4713}
!33 = !{i64 4746}
!34 = !{i64 4755}
!35 = !{i64 4760}
!36 = !{i64 4784}
!37 = !{i64 4815}
!38 = !{i64 4837}
!39 = !{i64 4849}
!40 = !{i64 4864}
!41 = !{i64 4872}
!42 = !{i64 4880}
!43 = !{i64 4910}
!44 = !{i64 4940}
!45 = !{i64 4952}
!46 = !{i64 4975}
!47 = !{i64 4980}
!48 = !{i64 5011}
!49 = !{i64 5050}
!50 = !{i64 5062}
!51 = !{i64 5073}
!52 = !{i64 5088}
