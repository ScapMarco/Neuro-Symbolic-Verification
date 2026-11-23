source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

@global_var_4010 = global i64 0
@global_var_2004 = constant [11 x i8] c"safe_input\00"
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

define void @function_1070(i64* %ptr) local_unnamed_addr {
dec_label_pc_1070:
  call void @free(i64* %ptr), !insn.addr !7
  ret void, !insn.addr !7
}

define i8* @function_1080(i8* %dest, i8* %src) local_unnamed_addr {
dec_label_pc_1080:
  %0 = call i8* @strcpy(i8* %dest, i8* %src), !insn.addr !8
  ret i8* %0, !insn.addr !8
}

define i64* @function_1090(i32 %size) local_unnamed_addr {
dec_label_pc_1090:
  %0 = call i64* @malloc(i32 %size), !insn.addr !9
  ret i64* %0, !insn.addr !9
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_10a0:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !10
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !10
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !10
  %3 = call i32 @__libc_start_main(i64 4713, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !10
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

define i64 @function_bad(i64 %arg1) local_unnamed_addr {
dec_label_pc_1189:
  %0 = call i64* @malloc(i32 100), !insn.addr !25
  %1 = bitcast i64* %0 to i8*, !insn.addr !26
  %2 = inttoptr i64 %arg1 to i8*, !insn.addr !26
  %3 = call i8* @strcpy(i8* %1, i8* %2), !insn.addr !26
  %4 = call i64* @malloc(i32 8), !insn.addr !27
  %5 = ptrtoint i64* %4 to i64, !insn.addr !27
  %6 = bitcast i64* %4 to i32*, !insn.addr !28
  store i32 1953719668, i32* %6, align 4, !insn.addr !28
  %7 = add i64 %5, 4, !insn.addr !29
  %8 = inttoptr i64 %7 to i8*, !insn.addr !29
  store i8 0, i8* %8, align 1, !insn.addr !29
  call void @free(i64* %4), !insn.addr !30
  call void @free(i64* %0), !insn.addr !31
  ret i64 ptrtoint (i32* @0 to i64), !insn.addr !32
}

define i64 @function_good(i64 %arg1) local_unnamed_addr {
dec_label_pc_11f9:
  %0 = call i64* @malloc(i32 100), !insn.addr !33
  %1 = bitcast i64* %0 to i8*, !insn.addr !34
  %2 = inttoptr i64 %arg1 to i8*, !insn.addr !34
  %3 = call i8* @strcpy(i8* %1, i8* %2), !insn.addr !34
  %4 = call i64* @malloc(i32 100), !insn.addr !35
  %5 = ptrtoint i64* %4 to i64, !insn.addr !35
  %6 = bitcast i64* %4 to i32*, !insn.addr !36
  store i32 1953719668, i32* %6, align 4, !insn.addr !36
  %7 = add i64 %5, 4, !insn.addr !37
  %8 = inttoptr i64 %7 to i8*, !insn.addr !37
  store i8 0, i8* %8, align 1, !insn.addr !37
  call void @free(i64* %4), !insn.addr !38
  call void @free(i64* %0), !insn.addr !39
  ret i64 ptrtoint (i32* @0 to i64), !insn.addr !40

; uselistorder directives
  uselistorder i64 ptrtoint (i32* @0 to i64), { 1, 2, 0 }
  uselistorder void (i64*)* @free, { 3, 2, 1, 0, 4 }
  uselistorder i64* (i32)* @malloc, { 3, 2, 1, 0, 4 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_1269:
  %0 = trunc i64 %argc to i32, !insn.addr !41
  %1 = icmp slt i32 %0, 2, !insn.addr !42
  br i1 %1, label %dec_label_pc_12a4, label %dec_label_pc_1282, !insn.addr !42

dec_label_pc_1282:                                ; preds = %dec_label_pc_1269
  %2 = ptrtoint i8** %argv to i64, !insn.addr !43
  %3 = add i64 %2, 8, !insn.addr !44
  %4 = inttoptr i64 %3 to i64*, !insn.addr !45
  %5 = load i64, i64* %4, align 8, !insn.addr !45
  %6 = call i64 @function_bad(i64 %5), !insn.addr !46
  %7 = call i64 @function_good(i64 ptrtoint ([11 x i8]* @global_var_2004 to i64)), !insn.addr !47
  br label %dec_label_pc_12a4, !insn.addr !47

dec_label_pc_12a4:                                ; preds = %dec_label_pc_1282, %dec_label_pc_1269
  ret i64 0, !insn.addr !48

; uselistorder directives
  uselistorder i64 0, { 1, 4, 2, 0, 5, 3 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_12ac:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !49

; uselistorder directives
  uselistorder i32 1, { 1, 0, 3, 2 }
}

declare void @free(i64*) local_unnamed_addr

declare i8* @strcpy(i8*, i8*) local_unnamed_addr

declare i64* @malloc(i32) local_unnamed_addr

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
!25 = !{i64 4510}
!26 = !{i64 4533}
!27 = !{i64 4551}
!28 = !{i64 4564}
!29 = !{i64 4570}
!30 = !{i64 4581}
!31 = !{i64 4593}
!32 = !{i64 4600}
!33 = !{i64 4622}
!34 = !{i64 4645}
!35 = !{i64 4663}
!36 = !{i64 4676}
!37 = !{i64 4682}
!38 = !{i64 4693}
!39 = !{i64 4705}
!40 = !{i64 4712}
!41 = !{i64 4725}
!42 = !{i64 4736}
!43 = !{i64 4738}
!44 = !{i64 4742}
!45 = !{i64 4746}
!46 = !{i64 4752}
!47 = !{i64 4767}
!48 = !{i64 4778}
!49 = !{i64 4792}
