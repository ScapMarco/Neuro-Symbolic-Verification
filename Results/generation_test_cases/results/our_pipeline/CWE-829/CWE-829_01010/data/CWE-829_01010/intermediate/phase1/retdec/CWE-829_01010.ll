source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

%_IO_FILE = type { i32 }

@global_var_2004 = constant [11 x i8] c"/tmp/%s.so\00"
@global_var_200f = constant [27 x i8] c"Error loading library: %s\0A\00"
@global_var_202a = constant [19 x i8] c"/usr/lib/libm.so.6\00"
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

define i8* @function_10a0() local_unnamed_addr {
dec_label_pc_10a0:
  %0 = call i8* @dlerror(), !insn.addr !7
  ret i8* %0, !insn.addr !7
}

define void @function_10b0() local_unnamed_addr {
dec_label_pc_10b0:
  call void @__stack_chk_fail(), !insn.addr !8
  ret void, !insn.addr !8
}

define i32 @function_10c0(i8* %s, i32 %maxlen, i8* %format, ...) local_unnamed_addr {
dec_label_pc_10c0:
  %0 = call i32 (i8*, i32, i8*, ...) @snprintf(i8* %s, i32 %maxlen, i8* %format), !insn.addr !9
  ret i32 %0, !insn.addr !9
}

define i64* @function_10d0(i8* %file, i32 %mode) local_unnamed_addr {
dec_label_pc_10d0:
  %0 = call i64* @dlopen(i8* %file, i32 %mode), !insn.addr !10
  ret i64* %0, !insn.addr !10
}

define i32 @function_10e0(%_IO_FILE* %stream, i8* %format, ...) local_unnamed_addr {
dec_label_pc_10e0:
  %0 = call i32 (%_IO_FILE*, i8*, ...) @fprintf(%_IO_FILE* %stream, i8* %format), !insn.addr !11
  ret i32 %0, !insn.addr !11
}

define i32 @function_10f0(i64* %handle) local_unnamed_addr {
dec_label_pc_10f0:
  %0 = call i32 @dlclose(i64* %handle), !insn.addr !12
  ret i32 %0, !insn.addr !12
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_1100:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !13
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !13
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !13
  %3 = call i32 @__libc_start_main(i64 4877, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !13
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

define i64 @function_bad(i64 %arg1) local_unnamed_addr {
dec_label_pc_11e9:
  %rax.0.reg2mem = alloca i64, !insn.addr !28
  %storemerge.reg2mem = alloca i64, !insn.addr !28
  %stack_var_-280 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !29
  %1 = bitcast i64* %stack_var_-280 to i8*, !insn.addr !30
  %2 = inttoptr i64 %arg1 to i8*, !insn.addr !30
  %3 = call i32 (i8*, i32, i8*, ...) @snprintf(i8* nonnull %1, i32 256, i8* getelementptr inbounds ([11 x i8], [11 x i8]* @global_var_2004, i64 0, i64 0), i8* %2), !insn.addr !30
  %4 = call i64* @dlopen(i8* nonnull %1, i32 1), !insn.addr !31
  %5 = icmp eq i64* %4, null, !insn.addr !32
  %6 = icmp eq i1 %5, false, !insn.addr !33
  br i1 %6, label %dec_label_pc_128a, label %dec_label_pc_125d, !insn.addr !33

dec_label_pc_125d:                                ; preds = %dec_label_pc_11e9
  %7 = call i8* @dlerror(), !insn.addr !34
  %8 = load %_IO_FILE*, %_IO_FILE** @global_var_4020, align 8, !insn.addr !35
  %9 = call i32 (%_IO_FILE*, i8*, ...) @fprintf(%_IO_FILE* %8, i8* getelementptr inbounds ([27 x i8], [27 x i8]* @global_var_200f, i64 0, i64 0), i8* %7), !insn.addr !36
  store i64 0, i64* %storemerge.reg2mem, !insn.addr !37
  br label %dec_label_pc_1291, !insn.addr !37

dec_label_pc_128a:                                ; preds = %dec_label_pc_11e9
  %10 = ptrtoint i64* %4 to i64, !insn.addr !31
  store i64 %10, i64* %storemerge.reg2mem, !insn.addr !38
  br label %dec_label_pc_1291, !insn.addr !38

dec_label_pc_1291:                                ; preds = %dec_label_pc_128a, %dec_label_pc_125d
  %storemerge.reload = load i64, i64* %storemerge.reg2mem
  %11 = call i64 @__readfsqword(i64 40), !insn.addr !39
  %12 = icmp eq i64 %0, %11, !insn.addr !39
  store i64 %storemerge.reload, i64* %rax.0.reg2mem, !insn.addr !40
  br i1 %12, label %dec_label_pc_12a5, label %dec_label_pc_12a0, !insn.addr !40

dec_label_pc_12a0:                                ; preds = %dec_label_pc_1291
  call void @__stack_chk_fail(), !insn.addr !41
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !41
  br label %dec_label_pc_12a5, !insn.addr !41

dec_label_pc_12a5:                                ; preds = %dec_label_pc_12a0, %dec_label_pc_1291
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !42

; uselistorder directives
  uselistorder i64* %4, { 1, 0 }
  uselistorder i64* %storemerge.reg2mem, { 0, 2, 1 }
}

define i64 @function_good() local_unnamed_addr {
dec_label_pc_12a7:
  %storemerge.reg2mem = alloca i64, !insn.addr !43
  %0 = call i64* @dlopen(i8* getelementptr inbounds ([19 x i8], [19 x i8]* @global_var_202a, i64 0, i64 0), i32 1), !insn.addr !44
  %1 = icmp eq i64* %0, null, !insn.addr !45
  %2 = icmp eq i1 %1, false, !insn.addr !46
  br i1 %2, label %dec_label_pc_1307, label %dec_label_pc_12da, !insn.addr !46

dec_label_pc_12da:                                ; preds = %dec_label_pc_12a7
  %3 = call i8* @dlerror(), !insn.addr !47
  %4 = load %_IO_FILE*, %_IO_FILE** @global_var_4020, align 8, !insn.addr !48
  %5 = call i32 (%_IO_FILE*, i8*, ...) @fprintf(%_IO_FILE* %4, i8* getelementptr inbounds ([27 x i8], [27 x i8]* @global_var_200f, i64 0, i64 0), i8* %3), !insn.addr !49
  store i64 0, i64* %storemerge.reg2mem, !insn.addr !50
  br label %dec_label_pc_130b, !insn.addr !50

dec_label_pc_1307:                                ; preds = %dec_label_pc_12a7
  %6 = ptrtoint i64* %0 to i64, !insn.addr !44
  store i64 %6, i64* %storemerge.reg2mem, !insn.addr !51
  br label %dec_label_pc_130b, !insn.addr !51

dec_label_pc_130b:                                ; preds = %dec_label_pc_1307, %dec_label_pc_12da
  %storemerge.reload = load i64, i64* %storemerge.reg2mem
  ret i64 %storemerge.reload, !insn.addr !52

; uselistorder directives
  uselistorder i64* %0, { 1, 0 }
  uselistorder i64* %storemerge.reg2mem, { 0, 2, 1 }
  uselistorder i32 (%_IO_FILE*, i8*, ...)* @fprintf, { 1, 0, 2 }
  uselistorder %_IO_FILE** @global_var_4020, { 1, 0 }
  uselistorder i64* (i8*, i32)* @dlopen, { 1, 0, 2 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_130d:
  %storemerge.reg2mem = alloca i64, !insn.addr !53
  %0 = trunc i64 %argc to i32, !insn.addr !54
  %1 = icmp sgt i32 %0, 1, !insn.addr !55
  store i64 1, i64* %storemerge.reg2mem, !insn.addr !55
  br i1 %1, label %dec_label_pc_132d, label %dec_label_pc_137d, !insn.addr !55

dec_label_pc_132d:                                ; preds = %dec_label_pc_130d
  %2 = ptrtoint i8** %argv to i64, !insn.addr !56
  %3 = add i64 %2, 8, !insn.addr !57
  %4 = inttoptr i64 %3 to i64*, !insn.addr !58
  %5 = load i64, i64* %4, align 8, !insn.addr !58
  %6 = call i64 @function_bad(i64 %5), !insn.addr !59
  %7 = call i64 @function_good(), !insn.addr !60
  %8 = icmp eq i64 %6, 0, !insn.addr !61
  br i1 %8, label %dec_label_pc_1365, label %dec_label_pc_1359, !insn.addr !62

dec_label_pc_1359:                                ; preds = %dec_label_pc_132d
  %9 = inttoptr i64 %6 to i64*, !insn.addr !63
  %10 = call i32 @dlclose(i64* %9), !insn.addr !63
  br label %dec_label_pc_1365, !insn.addr !63

dec_label_pc_1365:                                ; preds = %dec_label_pc_1359, %dec_label_pc_132d
  %11 = icmp eq i64 %7, 0, !insn.addr !64
  store i64 0, i64* %storemerge.reg2mem, !insn.addr !65
  br i1 %11, label %dec_label_pc_137d, label %dec_label_pc_136c, !insn.addr !65

dec_label_pc_136c:                                ; preds = %dec_label_pc_1365
  %12 = inttoptr i64 %7 to i64*, !insn.addr !66
  %13 = call i32 @dlclose(i64* %12), !insn.addr !66
  store i64 0, i64* %storemerge.reg2mem, !insn.addr !66
  br label %dec_label_pc_137d, !insn.addr !66

dec_label_pc_137d:                                ; preds = %dec_label_pc_1365, %dec_label_pc_136c, %dec_label_pc_130d
  %storemerge.reload = load i64, i64* %storemerge.reg2mem
  ret i64 %storemerge.reload, !insn.addr !67

; uselistorder directives
  uselistorder i64 %7, { 1, 0 }
  uselistorder i64* %storemerge.reg2mem, { 0, 2, 1, 3 }
  uselistorder i32 (i64*)* @dlclose, { 1, 0, 2 }
  uselistorder i64 0, { 1, 0, 12, 13, 2, 6, 7, 3, 8, 9, 10, 11, 14, 5, 4, 15 }
  uselistorder label %dec_label_pc_137d, { 1, 0, 2 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_1380:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !68

; uselistorder directives
  uselistorder i32 1, { 1, 9, 2, 7, 3, 8, 10, 5, 4, 0, 11, 6 }
}

declare i8* @dlerror() local_unnamed_addr

declare void @__stack_chk_fail() local_unnamed_addr

declare i32 @snprintf(i8*, i32, i8*, ...) local_unnamed_addr

declare i64* @dlopen(i8*, i32) local_unnamed_addr

declare i32 @fprintf(%_IO_FILE*, i8*, ...) local_unnamed_addr

declare i32 @dlclose(i64*) local_unnamed_addr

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
!30 = !{i64 4659}
!31 = !{i64 4679}
!32 = !{i64 4691}
!33 = !{i64 4699}
!34 = !{i64 4701}
!35 = !{i64 4709}
!36 = !{i64 4734}
!37 = !{i64 4744}
!38 = !{i64 4746}
!39 = !{i64 4757}
!40 = !{i64 4766}
!41 = !{i64 4768}
!42 = !{i64 4774}
!43 = !{i64 4775}
!44 = !{i64 4810}
!45 = !{i64 4819}
!46 = !{i64 4824}
!47 = !{i64 4826}
!48 = !{i64 4834}
!49 = !{i64 4859}
!50 = !{i64 4869}
!51 = !{i64 4871}
!52 = !{i64 4876}
!53 = !{i64 4877}
!54 = !{i64 4889}
!55 = !{i64 4900}
!56 = !{i64 4909}
!57 = !{i64 4913}
!58 = !{i64 4917}
!59 = !{i64 4923}
!60 = !{i64 4937}
!61 = !{i64 4946}
!62 = !{i64 4951}
!63 = !{i64 4960}
!64 = !{i64 4965}
!65 = !{i64 4970}
!66 = !{i64 4979}
!67 = !{i64 4990}
!68 = !{i64 5004}
