source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

%_IO_FILE = type { i32 }

@global_var_4010 = global i64 0
@global_var_2006 = constant [12 x i8] c"/etc/passwd\00"
@0 = external global i32
@1 = internal constant [2 x i8] c"r\00"
@2 = constant i8* getelementptr inbounds ([2 x i8], [2 x i8]* @1, i64 0, i64 0)
@global_var_3e8 = global i32 0
@global_var_2004 = constant [2 x i8] c"r\00"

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

define i32 @function_1070(%_IO_FILE* %stream) local_unnamed_addr {
dec_label_pc_1070:
  %0 = call i32 @fclose(%_IO_FILE* %stream), !insn.addr !7
  ret i32 %0, !insn.addr !7
}

define i32 @function_1080() local_unnamed_addr {
dec_label_pc_1080:
  %0 = call i32 @getuid(), !insn.addr !8
  ret i32 %0, !insn.addr !8
}

define %_IO_FILE* @function_1090(i8* %filename, i8* %modes) local_unnamed_addr {
dec_label_pc_1090:
  %0 = call %_IO_FILE* @fopen(i8* %filename, i8* %modes), !insn.addr !9
  ret %_IO_FILE* %0, !insn.addr !9
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_10a0:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !10
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !10
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !10
  %3 = call i32 @__libc_start_main(i64 4715, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !10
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

define i64 @setresuid(i64 %arg1, i64 %arg2, i32 %arg3) local_unnamed_addr {
dec_label_pc_1189:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !25
}

define i64 @function_bad(i64 %arg1) local_unnamed_addr {
dec_label_pc_119d:
  %rax.0.reg2mem = alloca i64, !insn.addr !26
  %0 = call i32 @getuid(), !insn.addr !27
  %1 = icmp eq i32 %0, 0, !insn.addr !28
  br i1 %1, label %dec_label_pc_11d4, label %dec_label_pc_11c2, !insn.addr !29

dec_label_pc_11c2:                                ; preds = %dec_label_pc_119d
  %2 = call i64 @setresuid(i64 0, i64 0, i32 0), !insn.addr !30
  br label %dec_label_pc_11d4, !insn.addr !30

dec_label_pc_11d4:                                ; preds = %dec_label_pc_11c2, %dec_label_pc_119d
  %3 = inttoptr i64 %arg1 to i8*, !insn.addr !31
  %4 = call %_IO_FILE* @fopen(i8* %3, i8* getelementptr inbounds ([2 x i8], [2 x i8]* @global_var_2004, i64 0, i64 0)), !insn.addr !31
  %5 = ptrtoint %_IO_FILE* %4 to i64, !insn.addr !31
  %6 = icmp eq %_IO_FILE* %4, null, !insn.addr !32
  store i64 %5, i64* %rax.0.reg2mem, !insn.addr !33
  br i1 %6, label %dec_label_pc_1201, label %dec_label_pc_11f5, !insn.addr !33

dec_label_pc_11f5:                                ; preds = %dec_label_pc_11d4
  %7 = call i32 @fclose(%_IO_FILE* nonnull %4), !insn.addr !34
  %8 = sext i32 %7 to i64, !insn.addr !34
  store i64 %8, i64* %rax.0.reg2mem, !insn.addr !34
  br label %dec_label_pc_1201, !insn.addr !34

dec_label_pc_1201:                                ; preds = %dec_label_pc_11f5, %dec_label_pc_11d4
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !35
}

define i64 @function_good(i64 %arg1) local_unnamed_addr {
dec_label_pc_1204:
  %rax.1.reg2mem = alloca i64, !insn.addr !36
  %rax.0.reg2mem = alloca i64, !insn.addr !36
  %0 = call i32 @getuid(), !insn.addr !37
  %1 = inttoptr i64 %arg1 to i8*, !insn.addr !38
  %2 = call %_IO_FILE* @fopen(i8* %1, i8* getelementptr inbounds ([2 x i8], [2 x i8]* @global_var_2004, i64 0, i64 0)), !insn.addr !38
  %3 = ptrtoint %_IO_FILE* %2 to i64, !insn.addr !38
  %4 = icmp eq %_IO_FILE* %2, null, !insn.addr !39
  store i64 %3, i64* %rax.0.reg2mem, !insn.addr !40
  br i1 %4, label %dec_label_pc_1250, label %dec_label_pc_1244, !insn.addr !40

dec_label_pc_1244:                                ; preds = %dec_label_pc_1204
  %5 = call i32 @fclose(%_IO_FILE* nonnull %2), !insn.addr !41
  %6 = sext i32 %5 to i64, !insn.addr !41
  store i64 %6, i64* %rax.0.reg2mem, !insn.addr !41
  br label %dec_label_pc_1250, !insn.addr !41

dec_label_pc_1250:                                ; preds = %dec_label_pc_1244, %dec_label_pc_1204
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  %7 = icmp eq i32 %0, 0, !insn.addr !42
  %8 = icmp eq i1 %7, false, !insn.addr !43
  store i64 %rax.0.reload, i64* %rax.1.reg2mem, !insn.addr !43
  br i1 %8, label %dec_label_pc_1268, label %dec_label_pc_1256, !insn.addr !43

dec_label_pc_1256:                                ; preds = %dec_label_pc_1250
  %9 = call i64 @setresuid(i64 zext (i32 ptrtoint (i32* @global_var_3e8 to i32) to i64), i64 zext (i32 ptrtoint (i32* @global_var_3e8 to i32) to i64), i32 ptrtoint (i32* @global_var_3e8 to i32)), !insn.addr !44
  store i64 %9, i64* %rax.1.reg2mem, !insn.addr !44
  br label %dec_label_pc_1268, !insn.addr !44

dec_label_pc_1268:                                ; preds = %dec_label_pc_1256, %dec_label_pc_1250
  %rax.1.reload = load i64, i64* %rax.1.reg2mem
  ret i64 %rax.1.reload, !insn.addr !45

; uselistorder directives
  uselistorder i64 (i64, i64, i32)* @setresuid, { 1, 0 }
  uselistorder i32 ptrtoint (i32* @global_var_3e8 to i32), { 1, 0 }
  uselistorder i32 0, { 2, 0, 3, 1 }
  uselistorder i32 ()* @getuid, { 1, 0, 2 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_126b:
  %storemerge.reg2mem = alloca i64, !insn.addr !46
  %0 = trunc i64 %argc to i32, !insn.addr !47
  %1 = icmp sgt i32 %0, 1, !insn.addr !48
  store i64 1, i64* %storemerge.reg2mem, !insn.addr !48
  br i1 %1, label %dec_label_pc_128b, label %dec_label_pc_12b2, !insn.addr !48

dec_label_pc_128b:                                ; preds = %dec_label_pc_126b
  %2 = ptrtoint i8** %argv to i64, !insn.addr !49
  %3 = add i64 %2, 8, !insn.addr !50
  %4 = inttoptr i64 %3 to i64*, !insn.addr !51
  %5 = load i64, i64* %4, align 8, !insn.addr !51
  %6 = call i64 @function_bad(i64 %5), !insn.addr !52
  %7 = call i64 @function_good(i64 ptrtoint ([12 x i8]* @global_var_2006 to i64)), !insn.addr !53
  store i64 0, i64* %storemerge.reg2mem, !insn.addr !54
  br label %dec_label_pc_12b2, !insn.addr !54

dec_label_pc_12b2:                                ; preds = %dec_label_pc_126b, %dec_label_pc_128b
  %storemerge.reload = load i64, i64* %storemerge.reg2mem
  ret i64 %storemerge.reload, !insn.addr !55

; uselistorder directives
  uselistorder i64* %storemerge.reg2mem, { 0, 2, 1 }
  uselistorder i64 0, { 0, 2, 3, 8, 7, 10, 4, 1, 11, 5, 6, 9 }
  uselistorder label %dec_label_pc_12b2, { 1, 0 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_12b4:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !56

; uselistorder directives
  uselistorder i32 1, { 2, 8, 3, 5, 4, 6, 1, 0, 9, 7 }
}

declare i32 @fclose(%_IO_FILE*) local_unnamed_addr

declare i32 @getuid() local_unnamed_addr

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
!25 = !{i64 4508}
!26 = !{i64 4509}
!27 = !{i64 4525}
!28 = !{i64 4540}
!29 = !{i64 4544}
!30 = !{i64 4559}
!31 = !{i64 4581}
!32 = !{i64 4590}
!33 = !{i64 4595}
!34 = !{i64 4604}
!35 = !{i64 4611}
!36 = !{i64 4612}
!37 = !{i64 4628}
!38 = !{i64 4660}
!39 = !{i64 4669}
!40 = !{i64 4674}
!41 = !{i64 4683}
!42 = !{i64 4688}
!43 = !{i64 4692}
!44 = !{i64 4707}
!45 = !{i64 4714}
!46 = !{i64 4715}
!47 = !{i64 4727}
!48 = !{i64 4738}
!49 = !{i64 4747}
!50 = !{i64 4751}
!51 = !{i64 4755}
!52 = !{i64 4761}
!53 = !{i64 4776}
!54 = !{i64 4781}
!55 = !{i64 4787}
!56 = !{i64 4800}
