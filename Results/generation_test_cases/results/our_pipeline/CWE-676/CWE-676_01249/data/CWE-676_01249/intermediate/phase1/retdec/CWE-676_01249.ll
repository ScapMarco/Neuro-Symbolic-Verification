source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

@global_var_4010 = global i64 0
@global_var_2004 = constant [17 x i8] c"Conversion error\00"
@global_var_2015 = constant [22 x i8] c"Converted string: %s\0A\00"
@0 = external global i32
@global_var_3e8 = global i32 0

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

define i32 @function_10d0(i8* %s) local_unnamed_addr {
dec_label_pc_10d0:
  %0 = call i32 @puts(i8* %s), !insn.addr !8
  ret i32 %0, !insn.addr !8
}

define i32 @function_10e0(i32* %pwcs, i8* %s, i32 %n) local_unnamed_addr {
dec_label_pc_10e0:
  %0 = call i32 @mbstowcs(i32* %pwcs, i8* %s, i32 %n), !insn.addr !9
  ret i32 %0, !insn.addr !9
}

define void @function_10f0() local_unnamed_addr {
dec_label_pc_10f0:
  call void @__stack_chk_fail(), !insn.addr !10
  ret void, !insn.addr !10
}

define i32 @function_1100(i8* %format, ...) local_unnamed_addr {
dec_label_pc_1100:
  %0 = call i32 (i8*, ...) @printf(i8* %format), !insn.addr !11
  ret i32 %0, !insn.addr !11
}

define i32 @function_1110(i32* %s) local_unnamed_addr {
dec_label_pc_1110:
  %0 = call i32 @wcslen(i32* %s), !insn.addr !12
  ret i32 %0, !insn.addr !12
}

define i64* @function_1120(i32 %size) local_unnamed_addr {
dec_label_pc_1120:
  %0 = call i64* @malloc(i32 %size), !insn.addr !13
  ret i64* %0, !insn.addr !13
}

define i32 @function_1130(i8* %s, i32* %pwcs, i32 %n) local_unnamed_addr {
dec_label_pc_1130:
  %0 = call i32 @wcstombs(i8* %s, i32* %pwcs, i32 %n), !insn.addr !14
  ret i32 %0, !insn.addr !14
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_1140:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !15
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !15
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !15
  %3 = call i32 @__libc_start_main(i64 4970, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !15
  %4 = call i64 @__asm_hlt(), !insn.addr !16
  unreachable, !insn.addr !16
}

define i64 @deregister_tm_clones() local_unnamed_addr {
dec_label_pc_1170:
  ret i64 ptrtoint (i64* @global_var_4010 to i64), !insn.addr !17
}

define i64 @register_tm_clones() local_unnamed_addr {
dec_label_pc_11a0:
  ret i64 0, !insn.addr !18
}

define i64 @__do_global_dtors_aux() local_unnamed_addr {
dec_label_pc_11e0:
  %0 = alloca i64
  %1 = load i64, i64* %0
  %2 = load i8, i8* bitcast (i64* @global_var_4010 to i8*), align 8, !insn.addr !19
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
  store i8 1, i8* bitcast (i64* @global_var_4010 to i8*), align 8, !insn.addr !26
  ret i64 %9, !insn.addr !27

dec_label_pc_1218:                                ; preds = %dec_label_pc_11e0
  ret i64 %1, !insn.addr !28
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
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !31
  %1 = bitcast i64* %stack_var_-120 to i8*, !insn.addr !32
  %2 = inttoptr i64 %arg1 to i32*, !insn.addr !32
  %3 = call i32 @wcstombs(i8* nonnull %1, i32* %2, i32 100), !insn.addr !32
  %4 = icmp eq i32 %3, -1, !insn.addr !33
  %5 = icmp eq i1 %4, false, !insn.addr !34
  br i1 %5, label %dec_label_pc_1285, label %dec_label_pc_1274, !insn.addr !34

dec_label_pc_1274:                                ; preds = %dec_label_pc_1229
  %6 = call i32 @puts(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @global_var_2004, i64 0, i64 0)), !insn.addr !35
  br label %dec_label_pc_12a0, !insn.addr !36

dec_label_pc_1285:                                ; preds = %dec_label_pc_1229
  %7 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([22 x i8], [22 x i8]* @global_var_2015, i64 0, i64 0), i64* nonnull %stack_var_-120), !insn.addr !37
  br label %dec_label_pc_12a0, !insn.addr !37

dec_label_pc_12a0:                                ; preds = %dec_label_pc_1285, %dec_label_pc_1274
  %8 = call i64 @__readfsqword(i64 40), !insn.addr !38
  %9 = icmp eq i64 %0, %8, !insn.addr !38
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !39
  br i1 %9, label %dec_label_pc_12b5, label %dec_label_pc_12b0, !insn.addr !39

dec_label_pc_12b0:                                ; preds = %dec_label_pc_12a0
  call void @__stack_chk_fail(), !insn.addr !40
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !40
  br label %dec_label_pc_12b5, !insn.addr !40

dec_label_pc_12b5:                                ; preds = %dec_label_pc_12b0, %dec_label_pc_12a0
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !41
}

define i64 @function_good(i64 %arg1) local_unnamed_addr {
dec_label_pc_12b7:
  %rax.0.reg2mem = alloca i64, !insn.addr !42
  %stack_var_-120 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !43
  %1 = inttoptr i64 %arg1 to i32*, !insn.addr !44
  %2 = call i32 @wcslen(i32* %1), !insn.addr !44
  %3 = icmp ult i32 %2, 99
  %spec.select = select i1 %3, i32 %2, i32 99
  %4 = add nuw nsw i32 %spec.select, 1, !insn.addr !45
  %5 = bitcast i64* %stack_var_-120 to i8*, !insn.addr !46
  %6 = call i32 @wcstombs(i8* nonnull %5, i32* %1, i32 %4), !insn.addr !46
  %7 = icmp eq i32 %6, -1, !insn.addr !47
  %8 = icmp eq i1 %7, false, !insn.addr !48
  br i1 %8, label %dec_label_pc_1338, label %dec_label_pc_1327, !insn.addr !48

dec_label_pc_1327:                                ; preds = %dec_label_pc_12b7
  %9 = call i32 @puts(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @global_var_2004, i64 0, i64 0)), !insn.addr !49
  br label %dec_label_pc_1353, !insn.addr !50

dec_label_pc_1338:                                ; preds = %dec_label_pc_12b7
  %10 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([22 x i8], [22 x i8]* @global_var_2015, i64 0, i64 0), i64* nonnull %stack_var_-120), !insn.addr !51
  br label %dec_label_pc_1353, !insn.addr !51

dec_label_pc_1353:                                ; preds = %dec_label_pc_1338, %dec_label_pc_1327
  %11 = call i64 @__readfsqword(i64 40), !insn.addr !52
  %12 = icmp eq i64 %0, %11, !insn.addr !52
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !53
  br i1 %12, label %dec_label_pc_1368, label %dec_label_pc_1363, !insn.addr !53

dec_label_pc_1363:                                ; preds = %dec_label_pc_1353
  call void @__stack_chk_fail(), !insn.addr !54
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !54
  br label %dec_label_pc_1368, !insn.addr !54

dec_label_pc_1368:                                ; preds = %dec_label_pc_1363, %dec_label_pc_1353
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !55

; uselistorder directives
  uselistorder void ()* @__stack_chk_fail, { 1, 0, 2 }
  uselistorder i32 (i8*)* @puts, { 1, 0, 2 }
  uselistorder i32 (i8*, i32*, i32)* @wcstombs, { 1, 0, 2 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_136a:
  %rax.0.reg2mem = alloca i64, !insn.addr !56
  %0 = trunc i64 %argc to i32, !insn.addr !57
  %1 = icmp sgt i32 %0, 1, !insn.addr !58
  store i64 1, i64* %rax.0.reg2mem, !insn.addr !58
  br i1 %1, label %dec_label_pc_138a, label %dec_label_pc_13ee, !insn.addr !58

dec_label_pc_138a:                                ; preds = %dec_label_pc_136a
  %2 = call i64* @malloc(i32 4000), !insn.addr !59
  %3 = icmp eq i64* %2, null, !insn.addr !60
  %4 = icmp eq i1 %3, false, !insn.addr !61
  store i64 1, i64* %rax.0.reg2mem, !insn.addr !61
  br i1 %4, label %dec_label_pc_13a6, label %dec_label_pc_13ee, !insn.addr !61

dec_label_pc_13a6:                                ; preds = %dec_label_pc_138a
  %5 = bitcast i64* %2 to i32*
  %6 = ptrtoint i8** %argv to i64, !insn.addr !62
  %7 = add i64 %6, 8, !insn.addr !63
  %8 = inttoptr i64 %7 to i64*, !insn.addr !64
  %9 = load i64, i64* %8, align 8, !insn.addr !64
  %10 = inttoptr i64 %9 to i8*, !insn.addr !65
  %11 = call i32 @mbstowcs(i32* %5, i8* %10, i32 ptrtoint (i32* @global_var_3e8 to i32)), !insn.addr !65
  %12 = ptrtoint i64* %2 to i64, !insn.addr !66
  %13 = call i64 @function_bad(i64 %12), !insn.addr !67
  %14 = call i64 @function_good(i64 %12), !insn.addr !68
  call void @free(i64* %2), !insn.addr !69
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !70
  br label %dec_label_pc_13ee, !insn.addr !70

dec_label_pc_13ee:                                ; preds = %dec_label_pc_138a, %dec_label_pc_136a, %dec_label_pc_13a6
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !71

; uselistorder directives
  uselistorder i64 %12, { 1, 0 }
  uselistorder i64* %2, { 0, 1, 3, 2 }
  uselistorder i64* %rax.0.reg2mem, { 0, 3, 1, 2 }
  uselistorder i64 0, { 0, 1, 2, 5, 6, 7, 8, 10, 4, 3, 11, 9 }
  uselistorder label %dec_label_pc_13ee, { 2, 0, 1 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_13f0:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !72

; uselistorder directives
  uselistorder i32 1, { 1, 7, 2, 6, 8, 3, 9, 4, 0, 10, 5 }
}

declare void @free(i64*) local_unnamed_addr

declare i32 @puts(i8*) local_unnamed_addr

declare i32 @mbstowcs(i32*, i8*, i32) local_unnamed_addr

declare void @__stack_chk_fail() local_unnamed_addr

declare i32 @printf(i8*, ...) local_unnamed_addr

declare i32 @wcslen(i32*) local_unnamed_addr

declare i64* @malloc(i32) local_unnamed_addr

declare i32 @wcstombs(i8*, i32*, i32) local_unnamed_addr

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
!32 = !{i64 4708}
!33 = !{i64 4717}
!34 = !{i64 4722}
!35 = !{i64 4734}
!36 = !{i64 4739}
!37 = !{i64 4763}
!38 = !{i64 4773}
!39 = !{i64 4782}
!40 = !{i64 4784}
!41 = !{i64 4790}
!42 = !{i64 4791}
!43 = !{i64 4813}
!44 = !{i64 4838}
!45 = !{i64 4866}
!46 = !{i64 4887}
!47 = !{i64 4896}
!48 = !{i64 4901}
!49 = !{i64 4913}
!50 = !{i64 4918}
!51 = !{i64 4942}
!52 = !{i64 4952}
!53 = !{i64 4961}
!54 = !{i64 4963}
!55 = !{i64 4969}
!56 = !{i64 4970}
!57 = !{i64 4982}
!58 = !{i64 4993}
!59 = !{i64 5007}
!60 = !{i64 5016}
!61 = !{i64 5021}
!62 = !{i64 5030}
!63 = !{i64 5034}
!64 = !{i64 5038}
!65 = !{i64 5056}
!66 = !{i64 5061}
!67 = !{i64 5068}
!68 = !{i64 5080}
!69 = !{i64 5092}
!70 = !{i64 5097}
!71 = !{i64 5103}
!72 = !{i64 5116}
