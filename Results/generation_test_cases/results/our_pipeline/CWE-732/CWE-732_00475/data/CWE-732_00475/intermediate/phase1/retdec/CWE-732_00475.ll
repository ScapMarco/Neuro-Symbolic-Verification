source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

@global_var_4010 = global i64 0
@global_var_2004 = constant [14 x i8] c"/tmp/testfile\00"
@global_var_2012 = constant [15 x i8] c"/tmp/safe_file\00"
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

define void @function_1060(i64* %d) local_unnamed_addr {
dec_label_pc_1060:
  call void @__cxa_finalize(i64* %d), !insn.addr !6
  ret void, !insn.addr !6
}

define i32 @function_1070(i32 %fd) local_unnamed_addr {
dec_label_pc_1070:
  %0 = call i32 @close(i32 %fd), !insn.addr !7
  ret i32 %0, !insn.addr !7
}

define i32 @function_1080(i32 %fd, i32 %mode) local_unnamed_addr {
dec_label_pc_1080:
  %0 = call i32 @fchmod(i32 %fd, i32 %mode), !insn.addr !8
  ret i32 %0, !insn.addr !8
}

define i32 @function_1090(i8* %file, i32 %oflag, ...) local_unnamed_addr {
dec_label_pc_1090:
  %0 = call i32 (i8*, i32, ...) @open(i8* %file, i32 %oflag), !insn.addr !9
  ret i32 %0, !insn.addr !9
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_10a0:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !10
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !10
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !10
  %3 = call i32 @__libc_start_main(i64 4655, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !10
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

define i64 @function_bad(i64 %arg1, i64 %arg2) local_unnamed_addr {
dec_label_pc_1189:
  %rax.0.in.reg2mem = alloca i64, !insn.addr !25
  %0 = inttoptr i64 %arg2 to i8*, !insn.addr !26
  %1 = call i32 (i8*, i32, ...) @open(i8* %0, i32 65), !insn.addr !26
  %2 = icmp eq i32 %1, -1, !insn.addr !27
  store i64 -1, i64* %rax.0.in.reg2mem, !insn.addr !28
  br i1 %2, label %dec_label_pc_11d9, label %dec_label_pc_11c0, !insn.addr !28

dec_label_pc_11c0:                                ; preds = %dec_label_pc_1189
  %3 = call i32 @fchmod(i32 %1, i32 511), !insn.addr !29
  %4 = call i32 @close(i32 %1), !insn.addr !30
  %phitmp = sext i32 %4 to i64
  store i64 %phitmp, i64* %rax.0.in.reg2mem, !insn.addr !30
  br label %dec_label_pc_11d9, !insn.addr !30

dec_label_pc_11d9:                                ; preds = %dec_label_pc_11c0, %dec_label_pc_1189
  %rax.0.in.reload = load i64, i64* %rax.0.in.reg2mem
  ret i64 %rax.0.in.reload, !insn.addr !31

; uselistorder directives
  uselistorder i32 %1, { 1, 0, 2 }
}

define i64 @function_good(i64 %arg1, i64 %arg2) local_unnamed_addr {
dec_label_pc_11dc:
  %rax.0.in.reg2mem = alloca i64, !insn.addr !32
  %0 = inttoptr i64 %arg2 to i8*, !insn.addr !33
  %1 = call i32 (i8*, i32, ...) @open(i8* %0, i32 65), !insn.addr !33
  %2 = icmp eq i32 %1, -1, !insn.addr !34
  store i64 -1, i64* %rax.0.in.reg2mem, !insn.addr !35
  br i1 %2, label %dec_label_pc_122c, label %dec_label_pc_1213, !insn.addr !35

dec_label_pc_1213:                                ; preds = %dec_label_pc_11dc
  %3 = call i32 @fchmod(i32 %1, i32 384), !insn.addr !36
  %4 = call i32 @close(i32 %1), !insn.addr !37
  %phitmp = sext i32 %4 to i64
  store i64 %phitmp, i64* %rax.0.in.reg2mem, !insn.addr !37
  br label %dec_label_pc_122c, !insn.addr !37

dec_label_pc_122c:                                ; preds = %dec_label_pc_1213, %dec_label_pc_11dc
  %rax.0.in.reload = load i64, i64* %rax.0.in.reg2mem
  ret i64 %rax.0.in.reload, !insn.addr !38

; uselistorder directives
  uselistorder i32 %1, { 1, 0, 2 }
  uselistorder i32 (i32, i32)* @fchmod, { 1, 0, 2 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_122f:
  %storemerge.reg2mem = alloca i64, !insn.addr !39
  %0 = trunc i64 %argc to i32, !insn.addr !40
  %1 = icmp sgt i32 %0, 1, !insn.addr !41
  store i64 1, i64* %storemerge.reg2mem, !insn.addr !41
  br i1 %1, label %dec_label_pc_124f, label %dec_label_pc_12b1, !insn.addr !41

dec_label_pc_124f:                                ; preds = %dec_label_pc_122f
  %2 = call i32 (i8*, i32, ...) @open(i8* getelementptr inbounds ([14 x i8], [14 x i8]* @global_var_2004, i64 0, i64 0), i32 65), !insn.addr !42
  %3 = icmp eq i32 %2, -1, !insn.addr !43
  br i1 %3, label %dec_label_pc_1280, label %dec_label_pc_1276, !insn.addr !44

dec_label_pc_1276:                                ; preds = %dec_label_pc_124f
  %4 = call i32 @close(i32 %2), !insn.addr !45
  br label %dec_label_pc_1280, !insn.addr !45

dec_label_pc_1280:                                ; preds = %dec_label_pc_1276, %dec_label_pc_124f
  %5 = ptrtoint i8** %argv to i64, !insn.addr !46
  %6 = add i64 %5, 8, !insn.addr !47
  %7 = inttoptr i64 %6 to i64*, !insn.addr !48
  %8 = load i64, i64* %7, align 8, !insn.addr !48
  %9 = zext i32 %2 to i64, !insn.addr !49
  %10 = call i64 @function_bad(i64 %9, i64 %8), !insn.addr !50
  %11 = call i64 @function_good(i64 %9, i64 ptrtoint ([15 x i8]* @global_var_2012 to i64)), !insn.addr !51
  store i64 0, i64* %storemerge.reg2mem, !insn.addr !52
  br label %dec_label_pc_12b1, !insn.addr !52

dec_label_pc_12b1:                                ; preds = %dec_label_pc_122f, %dec_label_pc_1280
  %storemerge.reload = load i64, i64* %storemerge.reg2mem
  ret i64 %storemerge.reload, !insn.addr !53

; uselistorder directives
  uselistorder i64* %storemerge.reg2mem, { 0, 2, 1 }
  uselistorder i32 (i32)* @close, { 2, 1, 0, 3 }
  uselistorder i32 (i8*, i32, ...)* @open, { 2, 1, 0, 3 }
  uselistorder i64 0, { 0, 3, 4, 6, 2, 1, 7, 5 }
  uselistorder label %dec_label_pc_12b1, { 1, 0 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_12b4:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !54

; uselistorder directives
  uselistorder i32 1, { 1, 6, 2, 3, 4, 0, 7, 5 }
}

declare i32 @close(i32) local_unnamed_addr

declare i32 @fchmod(i32, i32) local_unnamed_addr

declare i32 @open(i8*, i32, ...) local_unnamed_addr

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
!25 = !{i64 4489}
!26 = !{i64 4530}
!27 = !{i64 4538}
!28 = !{i64 4542}
!29 = !{i64 4554}
!30 = !{i64 4564}
!31 = !{i64 4571}
!32 = !{i64 4572}
!33 = !{i64 4613}
!34 = !{i64 4621}
!35 = !{i64 4625}
!36 = !{i64 4637}
!37 = !{i64 4647}
!38 = !{i64 4654}
!39 = !{i64 4655}
!40 = !{i64 4667}
!41 = !{i64 4678}
!42 = !{i64 4712}
!43 = !{i64 4720}
!44 = !{i64 4724}
!45 = !{i64 4731}
!46 = !{i64 4736}
!47 = !{i64 4740}
!48 = !{i64 4744}
!49 = !{i64 4753}
!50 = !{i64 4755}
!51 = !{i64 4775}
!52 = !{i64 4780}
!53 = !{i64 4786}
!54 = !{i64 4800}
