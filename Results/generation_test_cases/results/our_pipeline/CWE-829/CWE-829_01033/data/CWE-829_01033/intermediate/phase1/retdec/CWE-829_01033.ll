source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

%_IO_FILE = type { i32 }

@global_var_2004 = constant [27 x i8] c"Error loading library: %s\0A\00"
@global_var_201f = constant [18 x i8] c"./safe_library.so\00"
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

define void @function_1070(i64* %d) local_unnamed_addr {
dec_label_pc_1070:
  call void @__cxa_finalize(i64* %d), !insn.addr !6
  ret void, !insn.addr !6
}

define i8* @function_1080() local_unnamed_addr {
dec_label_pc_1080:
  %0 = call i8* @dlerror(), !insn.addr !7
  ret i8* %0, !insn.addr !7
}

define i64* @function_1090(i8* %file, i32 %mode) local_unnamed_addr {
dec_label_pc_1090:
  %0 = call i64* @dlopen(i8* %file, i32 %mode), !insn.addr !8
  ret i64* %0, !insn.addr !8
}

define i32 @function_10a0(%_IO_FILE* %stream, i8* %format, ...) local_unnamed_addr {
dec_label_pc_10a0:
  %0 = call i32 (%_IO_FILE*, i8*, ...) @fprintf(%_IO_FILE* %stream, i8* %format), !insn.addr !9
  ret i32 %0, !insn.addr !9
}

define i32 @function_10b0(i64* %handle) local_unnamed_addr {
dec_label_pc_10b0:
  %0 = call i32 @dlclose(i64* %handle), !insn.addr !10
  ret i32 %0, !insn.addr !10
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_10c0:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !11
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !11
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !11
  %3 = call i32 @__libc_start_main(i64 4716, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !11
  %4 = call i64 @__asm_hlt(), !insn.addr !12
  unreachable, !insn.addr !12
}

define i64 @deregister_tm_clones() local_unnamed_addr {
dec_label_pc_10f0:
  ret i64 16400, !insn.addr !13
}

define i64 @register_tm_clones() local_unnamed_addr {
dec_label_pc_1120:
  ret i64 0, !insn.addr !14
}

define i64 @__do_global_dtors_aux() local_unnamed_addr {
dec_label_pc_1160:
  %0 = alloca i64
  %1 = load i64, i64* %0
  %2 = load i8, i8* @global_var_4028, align 1, !insn.addr !15
  %3 = icmp eq i8 %2, 0, !insn.addr !15
  %4 = icmp eq i1 %3, false, !insn.addr !16
  br i1 %4, label %dec_label_pc_1198, label %dec_label_pc_116d, !insn.addr !16

dec_label_pc_116d:                                ; preds = %dec_label_pc_1160
  %5 = load i64, i64* inttoptr (i64 16376 to i64*), align 8, !insn.addr !17
  %6 = icmp eq i64 %5, 0, !insn.addr !17
  br i1 %6, label %dec_label_pc_1187, label %dec_label_pc_117b, !insn.addr !18

dec_label_pc_117b:                                ; preds = %dec_label_pc_116d
  %7 = load i64, i64* inttoptr (i64 16392 to i64*), align 8, !insn.addr !19
  %8 = inttoptr i64 %7 to i64*, !insn.addr !20
  call void @__cxa_finalize(i64* %8), !insn.addr !20
  br label %dec_label_pc_1187, !insn.addr !20

dec_label_pc_1187:                                ; preds = %dec_label_pc_117b, %dec_label_pc_116d
  %9 = call i64 @deregister_tm_clones(), !insn.addr !21
  store i8 1, i8* @global_var_4028, align 1, !insn.addr !22
  ret i64 %9, !insn.addr !23

dec_label_pc_1198:                                ; preds = %dec_label_pc_1160
  ret i64 %1, !insn.addr !24

; uselistorder directives
  uselistorder i8 0, { 1, 0 }
  uselistorder i8* @global_var_4028, { 1, 0 }
}

define i64 @frame_dummy() local_unnamed_addr {
dec_label_pc_11a0:
  %0 = call i64 @register_tm_clones(), !insn.addr !25
  ret i64 %0, !insn.addr !25
}

define i64 @function_bad(i64 %arg1) local_unnamed_addr {
dec_label_pc_11a9:
  %storemerge.in.reg2mem = alloca i32, !insn.addr !26
  %0 = inttoptr i64 %arg1 to i8*, !insn.addr !27
  %1 = call i64* @dlopen(i8* %0, i32 1), !insn.addr !27
  %2 = icmp eq i64* %1, null, !insn.addr !28
  %3 = icmp eq i1 %2, false, !insn.addr !29
  br i1 %3, label %dec_label_pc_11fd, label %dec_label_pc_11d5, !insn.addr !29

dec_label_pc_11d5:                                ; preds = %dec_label_pc_11a9
  %4 = call i8* @dlerror(), !insn.addr !30
  %5 = load %_IO_FILE*, %_IO_FILE** @global_var_4020, align 8, !insn.addr !31
  %6 = call i32 (%_IO_FILE*, i8*, ...) @fprintf(%_IO_FILE* %5, i8* getelementptr inbounds ([27 x i8], [27 x i8]* @global_var_2004, i64 0, i64 0), i8* %4), !insn.addr !32
  store i32 %6, i32* %storemerge.in.reg2mem, !insn.addr !33
  br label %dec_label_pc_1209, !insn.addr !33

dec_label_pc_11fd:                                ; preds = %dec_label_pc_11a9
  %7 = call i32 @dlclose(i64* %1), !insn.addr !34
  store i32 %7, i32* %storemerge.in.reg2mem, !insn.addr !34
  br label %dec_label_pc_1209, !insn.addr !34

dec_label_pc_1209:                                ; preds = %dec_label_pc_11fd, %dec_label_pc_11d5
  %storemerge.in.reload = load i32, i32* %storemerge.in.reg2mem
  %storemerge = sext i32 %storemerge.in.reload to i64
  ret i64 %storemerge, !insn.addr !35

; uselistorder directives
  uselistorder i32* %storemerge.in.reg2mem, { 0, 2, 1 }
}

define i64 @function_good() local_unnamed_addr {
dec_label_pc_120b:
  %storemerge.in.reg2mem = alloca i32, !insn.addr !36
  %0 = call i64* @dlopen(i8* getelementptr inbounds ([18 x i8], [18 x i8]* @global_var_201f, i64 0, i64 0), i32 1), !insn.addr !37
  %1 = icmp eq i64* %0, null, !insn.addr !38
  %2 = icmp eq i1 %1, false, !insn.addr !39
  br i1 %2, label %dec_label_pc_125e, label %dec_label_pc_1236, !insn.addr !39

dec_label_pc_1236:                                ; preds = %dec_label_pc_120b
  %3 = call i8* @dlerror(), !insn.addr !40
  %4 = load %_IO_FILE*, %_IO_FILE** @global_var_4020, align 8, !insn.addr !41
  %5 = call i32 (%_IO_FILE*, i8*, ...) @fprintf(%_IO_FILE* %4, i8* getelementptr inbounds ([27 x i8], [27 x i8]* @global_var_2004, i64 0, i64 0), i8* %3), !insn.addr !42
  store i32 %5, i32* %storemerge.in.reg2mem, !insn.addr !43
  br label %dec_label_pc_126a, !insn.addr !43

dec_label_pc_125e:                                ; preds = %dec_label_pc_120b
  %6 = call i32 @dlclose(i64* %0), !insn.addr !44
  store i32 %6, i32* %storemerge.in.reg2mem, !insn.addr !44
  br label %dec_label_pc_126a, !insn.addr !44

dec_label_pc_126a:                                ; preds = %dec_label_pc_125e, %dec_label_pc_1236
  %storemerge.in.reload = load i32, i32* %storemerge.in.reg2mem
  %storemerge = sext i32 %storemerge.in.reload to i64
  ret i64 %storemerge, !insn.addr !45

; uselistorder directives
  uselistorder i32* %storemerge.in.reg2mem, { 0, 2, 1 }
  uselistorder i32 (i64*)* @dlclose, { 1, 0, 2 }
  uselistorder %_IO_FILE** @global_var_4020, { 1, 0 }
  uselistorder i8* ()* @dlerror, { 1, 0, 2 }
  uselistorder i64* (i8*, i32)* @dlopen, { 1, 0, 2 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_126c:
  %storemerge.reg2mem = alloca i64, !insn.addr !46
  %0 = trunc i64 %argc to i32, !insn.addr !47
  %1 = icmp sgt i32 %0, 1, !insn.addr !48
  store i64 1, i64* %storemerge.reg2mem, !insn.addr !48
  br i1 %1, label %dec_label_pc_128c, label %dec_label_pc_12ae, !insn.addr !48

dec_label_pc_128c:                                ; preds = %dec_label_pc_126c
  %2 = ptrtoint i8** %argv to i64, !insn.addr !49
  %3 = add i64 %2, 8, !insn.addr !50
  %4 = inttoptr i64 %3 to i64*, !insn.addr !51
  %5 = load i64, i64* %4, align 8, !insn.addr !51
  %6 = call i64 @function_bad(i64 %5), !insn.addr !52
  %7 = call i64 @function_good(), !insn.addr !53
  store i64 0, i64* %storemerge.reg2mem, !insn.addr !54
  br label %dec_label_pc_12ae, !insn.addr !54

dec_label_pc_12ae:                                ; preds = %dec_label_pc_126c, %dec_label_pc_128c
  %storemerge.reload = load i64, i64* %storemerge.reg2mem
  ret i64 %storemerge.reload, !insn.addr !55

; uselistorder directives
  uselistorder i64* %storemerge.reg2mem, { 0, 2, 1 }
  uselistorder i64 0, { 0, 3, 4, 5, 6, 7, 2, 1, 8 }
  uselistorder label %dec_label_pc_12ae, { 1, 0 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_12b0:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !56

; uselistorder directives
  uselistorder i32 1, { 1, 8, 2, 6, 3, 7, 4, 0, 9, 5 }
}

declare i8* @dlerror() local_unnamed_addr

declare i64* @dlopen(i8*, i32) local_unnamed_addr

declare i32 @fprintf(%_IO_FILE*, i8*, ...) local_unnamed_addr

declare i32 @dlclose(i64*) local_unnamed_addr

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
!6 = !{i64 4212}
!7 = !{i64 4228}
!8 = !{i64 4244}
!9 = !{i64 4260}
!10 = !{i64 4276}
!11 = !{i64 4319}
!12 = !{i64 4325}
!13 = !{i64 4376}
!14 = !{i64 4440}
!15 = !{i64 4452}
!16 = !{i64 4459}
!17 = !{i64 4462}
!18 = !{i64 4473}
!19 = !{i64 4475}
!20 = !{i64 4482}
!21 = !{i64 4487}
!22 = !{i64 4492}
!23 = !{i64 4500}
!24 = !{i64 4504}
!25 = !{i64 4516}
!26 = !{i64 4521}
!27 = !{i64 4549}
!28 = !{i64 4558}
!29 = !{i64 4563}
!30 = !{i64 4565}
!31 = !{i64 4573}
!32 = !{i64 4598}
!33 = !{i64 4603}
!34 = !{i64 4612}
!35 = !{i64 4618}
!36 = !{i64 4619}
!37 = !{i64 4646}
!38 = !{i64 4655}
!39 = !{i64 4660}
!40 = !{i64 4662}
!41 = !{i64 4670}
!42 = !{i64 4695}
!43 = !{i64 4700}
!44 = !{i64 4709}
!45 = !{i64 4715}
!46 = !{i64 4716}
!47 = !{i64 4728}
!48 = !{i64 4739}
!49 = !{i64 4748}
!50 = !{i64 4752}
!51 = !{i64 4756}
!52 = !{i64 4762}
!53 = !{i64 4772}
!54 = !{i64 4777}
!55 = !{i64 4783}
!56 = !{i64 4796}
