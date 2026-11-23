source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

%_TYPEDEF___mbstate_t = type { i32, i64 }

@global_var_4010 = global i64 0
@global_var_2008 = constant [22 x i8] c"Converted string: %s\0A\00"
@global_var_2020 = constant [12 x i32] %wide-string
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

define i32 @function_1070(i8* %dst, i32** %src, i32 %len, %_TYPEDEF___mbstate_t* %ps) local_unnamed_addr {
dec_label_pc_1070:
  %0 = call i32 @wcsrtombs(i8* %dst, i32** %src, i32 %len, %_TYPEDEF___mbstate_t* %ps), !insn.addr !7
  ret i32 %0, !insn.addr !7
}

define void @function_1080() local_unnamed_addr {
dec_label_pc_1080:
  call void @__stack_chk_fail(), !insn.addr !8
  ret void, !insn.addr !8
}

define i32 @function_1090(i8* %format, ...) local_unnamed_addr {
dec_label_pc_1090:
  %0 = call i32 (i8*, ...) @printf(i8* %format), !insn.addr !9
  ret i32 %0, !insn.addr !9
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_10a0:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !10
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !10
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !10
  %3 = call i32 @__libc_start_main(i64 4764, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !10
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
  %rax.0.reg2mem = alloca i64, !insn.addr !25
  %stack_var_-120 = alloca i64, align 8
  %stack_var_-144 = alloca i64, align 8
  store i64 %arg1, i64* %stack_var_-144, align 8, !insn.addr !26
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !27
  %1 = bitcast i64* %stack_var_-120 to i8*, !insn.addr !28
  %2 = bitcast i64* %stack_var_-144 to i32**, !insn.addr !28
  %3 = call i32 @wcsrtombs(i8* nonnull %1, i32** nonnull %2, i32 100, %_TYPEDEF___mbstate_t* null), !insn.addr !28
  %4 = icmp eq i32 %3, -1, !insn.addr !29
  br i1 %4, label %dec_label_pc_11f1, label %dec_label_pc_11d6, !insn.addr !30

dec_label_pc_11d6:                                ; preds = %dec_label_pc_1189
  %5 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([22 x i8], [22 x i8]* @global_var_2008, i64 0, i64 0), i64* nonnull %stack_var_-120), !insn.addr !31
  br label %dec_label_pc_11f1, !insn.addr !31

dec_label_pc_11f1:                                ; preds = %dec_label_pc_11d6, %dec_label_pc_1189
  %6 = call i64 @__readfsqword(i64 40), !insn.addr !32
  %7 = icmp eq i64 %0, %6, !insn.addr !32
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !33
  br i1 %7, label %dec_label_pc_1206, label %dec_label_pc_1201, !insn.addr !33

dec_label_pc_1201:                                ; preds = %dec_label_pc_11f1
  call void @__stack_chk_fail(), !insn.addr !34
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !34
  br label %dec_label_pc_1206, !insn.addr !34

dec_label_pc_1206:                                ; preds = %dec_label_pc_1201, %dec_label_pc_11f1
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !35
}

define i64 @function_good(i64 %arg1) local_unnamed_addr {
dec_label_pc_1208:
  %rax.0.reg2mem = alloca i64, !insn.addr !36
  %stack_var_-120 = alloca i64, align 8
  %stack_var_-144 = alloca i64, align 8
  store i64 %arg1, i64* %stack_var_-144, align 8, !insn.addr !37
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !38
  %1 = icmp eq i64 %arg1, 0, !insn.addr !39
  br i1 %1, label %dec_label_pc_1286, label %dec_label_pc_1239, !insn.addr !40

dec_label_pc_1239:                                ; preds = %dec_label_pc_1208
  %2 = bitcast i64* %stack_var_-120 to i8*, !insn.addr !41
  %3 = bitcast i64* %stack_var_-144 to i32**, !insn.addr !41
  %4 = call i32 @wcsrtombs(i8* nonnull %2, i32** nonnull %3, i32 100, %_TYPEDEF___mbstate_t* null), !insn.addr !41
  %5 = icmp ult i32 %4, 100
  br i1 %5, label %dec_label_pc_1268, label %dec_label_pc_1286, !insn.addr !42

dec_label_pc_1268:                                ; preds = %dec_label_pc_1239
  %6 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([22 x i8], [22 x i8]* @global_var_2008, i64 0, i64 0), i64* nonnull %stack_var_-120), !insn.addr !43
  br label %dec_label_pc_1286, !insn.addr !44

dec_label_pc_1286:                                ; preds = %dec_label_pc_1208, %dec_label_pc_1239, %dec_label_pc_1268
  %7 = call i64 @__readfsqword(i64 40), !insn.addr !45
  %8 = icmp eq i64 %0, %7, !insn.addr !45
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !46
  br i1 %8, label %dec_label_pc_129a, label %dec_label_pc_1295, !insn.addr !46

dec_label_pc_1295:                                ; preds = %dec_label_pc_1286
  call void @__stack_chk_fail(), !insn.addr !47
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !47
  br label %dec_label_pc_129a, !insn.addr !47

dec_label_pc_129a:                                ; preds = %dec_label_pc_1295, %dec_label_pc_1286
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !48

; uselistorder directives
  uselistorder void ()* @__stack_chk_fail, { 1, 0, 2 }
  uselistorder i32 (i8*, i32**, i32, %_TYPEDEF___mbstate_t*)* @wcsrtombs, { 1, 0, 2 }
  uselistorder label %dec_label_pc_1286, { 2, 1, 0 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_129c:
  %stack_var_-16.0.reg2mem = alloca i32*, !insn.addr !49
  %0 = trunc i64 %argc to i32, !insn.addr !50
  %1 = icmp slt i32 %0, 2, !insn.addr !51
  store i32* getelementptr inbounds ([12 x i32], [12 x i32]* @global_var_2020, i64 0, i64 0), i32** %stack_var_-16.0.reg2mem, !insn.addr !51
  br i1 %1, label %dec_label_pc_12cc, label %dec_label_pc_12c0, !insn.addr !51

dec_label_pc_12c0:                                ; preds = %dec_label_pc_129c
  %2 = ptrtoint i8** %argv to i64, !insn.addr !52
  %3 = add i64 %2, 8, !insn.addr !53
  %4 = inttoptr i64 %3 to i64*, !insn.addr !53
  %5 = load i64, i64* %4, align 8, !insn.addr !53
  %6 = inttoptr i64 %5 to i32*, !insn.addr !54
  store i32* %6, i32** %stack_var_-16.0.reg2mem, !insn.addr !54
  br label %dec_label_pc_12cc, !insn.addr !54

dec_label_pc_12cc:                                ; preds = %dec_label_pc_12c0, %dec_label_pc_129c
  %stack_var_-16.0.reload = load i32*, i32** %stack_var_-16.0.reg2mem
  %7 = ptrtoint i32* %stack_var_-16.0.reload to i64, !insn.addr !55
  %8 = call i64 @function_bad(i64 %7), !insn.addr !56
  %9 = call i64 @function_good(i64 %7), !insn.addr !57
  ret i64 0, !insn.addr !58

; uselistorder directives
  uselistorder i64 0, { 3, 5, 6, 0, 10, 1, 7, 8, 11, 4, 2, 12, 9 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_12ec:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !59

; uselistorder directives
  uselistorder i32 1, { 1, 2, 7, 6, 3, 9, 8, 4, 0, 10, 5 }
}

declare i32 @wcsrtombs(i8*, i32**, i32, %_TYPEDEF___mbstate_t*) local_unnamed_addr

declare void @__stack_chk_fail() local_unnamed_addr

declare i32 @printf(i8*, ...) local_unnamed_addr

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
!26 = !{i64 4504}
!27 = !{i64 4511}
!28 = !{i64 4550}
!29 = !{i64 4559}
!30 = !{i64 4564}
!31 = !{i64 4588}
!32 = !{i64 4598}
!33 = !{i64 4607}
!34 = !{i64 4609}
!35 = !{i64 4615}
!36 = !{i64 4616}
!37 = !{i64 4631}
!38 = !{i64 4638}
!39 = !{i64 4660}
!40 = !{i64 4663}
!41 = !{i64 4689}
!42 = !{i64 4703}
!43 = !{i64 4734}
!44 = !{i64 4739}
!45 = !{i64 4746}
!46 = !{i64 4755}
!47 = !{i64 4757}
!48 = !{i64 4763}
!49 = !{i64 4764}
!50 = !{i64 4776}
!51 = !{i64 4798}
!52 = !{i64 4800}
!53 = !{i64 4804}
!54 = !{i64 4808}
!55 = !{i64 4812}
!56 = !{i64 4819}
!57 = !{i64 4831}
!58 = !{i64 4842}
!59 = !{i64 4856}
