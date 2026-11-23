source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

%_IO_FILE = type { i32 }

@global_var_2008 = constant [25 x i8] c"DES key must be 8 bytes\0A\00"
@global_var_2028 = constant [39 x i8] c"Using weak DES algorithm with key: %s\0A\00"
@global_var_204f = constant [11 x i8] c"sha256(%s)\00"
@global_var_205a = constant [9 x i8] c"weakkey1\00"
@global_var_2063 = constant [15 x i8] c"sensitive_data\00"
@global_var_2072 = constant [26 x i8] c"Using secure SHA-256: %s\0A\00"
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

define void @function_1090(i64* %d) local_unnamed_addr {
dec_label_pc_1090:
  call void @__cxa_finalize(i64* %d), !insn.addr !6
  ret void, !insn.addr !6
}

define i32 @function_10a0(i8* %s) local_unnamed_addr {
dec_label_pc_10a0:
  %0 = call i32 @strlen(i8* %s), !insn.addr !7
  ret i32 %0, !insn.addr !7
}

define void @function_10b0() local_unnamed_addr {
dec_label_pc_10b0:
  call void @__stack_chk_fail(), !insn.addr !8
  ret void, !insn.addr !8
}

define i32 @function_10c0(i8* %format, ...) local_unnamed_addr {
dec_label_pc_10c0:
  %0 = call i32 (i8*, ...) @printf(i8* %format), !insn.addr !9
  ret i32 %0, !insn.addr !9
}

define i32 @function_10d0(i8* %s, i32 %maxlen, i8* %format, ...) local_unnamed_addr {
dec_label_pc_10d0:
  %0 = call i32 (i8*, i32, i8*, ...) @snprintf(i8* %s, i32 %maxlen, i8* %format), !insn.addr !10
  ret i32 %0, !insn.addr !10
}

define void @function_10e0(i32 %status) local_unnamed_addr {
dec_label_pc_10e0:
  call void @exit(i32 %status), !insn.addr !11
  ret void, !insn.addr !11
}

define i32 @function_10f0(i64* %ptr, i32 %size, i32 %n, %_IO_FILE* %s) local_unnamed_addr {
dec_label_pc_10f0:
  %0 = call i32 @fwrite(i64* %ptr, i32 %size, i32 %n, %_IO_FILE* %s), !insn.addr !12
  ret i32 %0, !insn.addr !12
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_1100:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !13
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !13
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !13
  %3 = call i32 @__libc_start_main(i64 4898, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !13
  %4 = call i64 @__asm_hlt(), !insn.addr !14
  unreachable, !insn.addr !14
}

define i64 @deregister_tm_clones() local_unnamed_addr {
dec_label_pc_1130:
  ret i64 16400, !insn.addr !15
}

define i64 @register_tm_clones() local_unnamed_addr {
dec_label_pc_1160:
  ret i64 0, !insn.addr !16
}

define i64 @__do_global_dtors_aux() local_unnamed_addr {
dec_label_pc_11a0:
  %0 = alloca i64
  %1 = load i64, i64* %0
  %2 = load i8, i8* @global_var_4028, align 1, !insn.addr !17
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
  store i8 1, i8* @global_var_4028, align 1, !insn.addr !24
  ret i64 %9, !insn.addr !25

dec_label_pc_11d8:                                ; preds = %dec_label_pc_11a0
  ret i64 %1, !insn.addr !26

; uselistorder directives
  uselistorder i8 0, { 1, 0 }
  uselistorder i8* @global_var_4028, { 1, 0 }
}

define i64 @frame_dummy() local_unnamed_addr {
dec_label_pc_11e0:
  %0 = call i64 @register_tm_clones(), !insn.addr !27
  ret i64 %0, !insn.addr !27
}

define i64 @des_set_key(i64 %arg1) local_unnamed_addr {
dec_label_pc_11e9:
  %0 = inttoptr i64 %arg1 to i8*, !insn.addr !28
  %1 = call i32 @strlen(i8* %0), !insn.addr !28
  %2 = icmp eq i32 %1, 8, !insn.addr !29
  br i1 %2, label %dec_label_pc_1238, label %dec_label_pc_120b, !insn.addr !30

dec_label_pc_120b:                                ; preds = %dec_label_pc_11e9
  %3 = load %_IO_FILE*, %_IO_FILE** @global_var_4020, align 8, !insn.addr !31
  %4 = call i32 @fwrite(i64* bitcast ([25 x i8]* @global_var_2008 to i64*), i32 1, i32 24, %_IO_FILE* %3), !insn.addr !32
  call void @exit(i32 1), !insn.addr !33
  unreachable, !insn.addr !33

dec_label_pc_1238:                                ; preds = %dec_label_pc_11e9
  %5 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([39 x i8], [39 x i8]* @global_var_2028, i64 0, i64 0), i8* %0), !insn.addr !34
  %6 = sext i32 %5 to i64, !insn.addr !34
  ret i64 %6, !insn.addr !35
}

define i64 @sha256(i64 %arg1, i64* %arg2) local_unnamed_addr {
dec_label_pc_1256:
  %0 = bitcast i64* %arg2 to i8*, !insn.addr !36
  %1 = inttoptr i64 %arg1 to i8*, !insn.addr !36
  %2 = call i32 (i8*, i32, i8*, ...) @snprintf(i8* %0, i32 65, i8* getelementptr inbounds ([11 x i8], [11 x i8]* @global_var_204f, i64 0, i64 0), i8* %1), !insn.addr !36
  %3 = sext i32 %2 to i64, !insn.addr !36
  ret i64 %3, !insn.addr !37
}

define i64 @function_bad() local_unnamed_addr {
dec_label_pc_1291:
  %0 = call i64 @des_set_key(i64 ptrtoint ([9 x i8]* @global_var_205a to i64)), !insn.addr !38
  ret i64 %0, !insn.addr !39
}

define i64 @function_good() local_unnamed_addr {
dec_label_pc_12b7:
  %rax.0.reg2mem = alloca i64, !insn.addr !40
  %stack_var_-88 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !41
  %1 = call i64 @sha256(i64 ptrtoint ([15 x i8]* @global_var_2063 to i64), i64* nonnull %stack_var_-88), !insn.addr !42
  %2 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([26 x i8], [26 x i8]* @global_var_2072, i64 0, i64 0), i64* nonnull %stack_var_-88), !insn.addr !43
  %3 = call i64 @__readfsqword(i64 40), !insn.addr !44
  %4 = icmp eq i64 %0, %3, !insn.addr !44
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !45
  br i1 %4, label %dec_label_pc_1320, label %dec_label_pc_131b, !insn.addr !45

dec_label_pc_131b:                                ; preds = %dec_label_pc_12b7
  call void @__stack_chk_fail(), !insn.addr !46
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !46
  br label %dec_label_pc_1320, !insn.addr !46

dec_label_pc_1320:                                ; preds = %dec_label_pc_131b, %dec_label_pc_12b7
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !47
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_1322:
  %0 = call i64 @function_bad(), !insn.addr !48
  %1 = call i64 @function_good(), !insn.addr !49
  ret i64 0, !insn.addr !50

; uselistorder directives
  uselistorder i64 0, { 2, 0, 4, 5, 6, 7, 8, 9, 10, 3, 1, 11 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_1348:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !51

; uselistorder directives
  uselistorder i32 1, { 1, 6, 2, 4, 5, 0, 7, 3 }
}

declare i32 @strlen(i8*) local_unnamed_addr

declare void @__stack_chk_fail() local_unnamed_addr

declare i32 @printf(i8*, ...) local_unnamed_addr

declare i32 @snprintf(i8*, i32, i8*, ...) local_unnamed_addr

declare void @exit(i32) local_unnamed_addr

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
!28 = !{i64 4608}
!29 = !{i64 4613}
!30 = !{i64 4617}
!31 = !{i64 4619}
!32 = !{i64 4649}
!33 = !{i64 4659}
!34 = !{i64 4686}
!35 = !{i64 4693}
!36 = !{i64 4745}
!37 = !{i64 4752}
!38 = !{i64 4783}
!39 = !{i64 4790}
!40 = !{i64 4791}
!41 = !{i64 4803}
!42 = !{i64 4843}
!43 = !{i64 4870}
!44 = !{i64 4880}
!45 = !{i64 4889}
!46 = !{i64 4891}
!47 = !{i64 4897}
!48 = !{i64 4911}
!49 = !{i64 4921}
!50 = !{i64 4932}
!51 = !{i64 4948}
