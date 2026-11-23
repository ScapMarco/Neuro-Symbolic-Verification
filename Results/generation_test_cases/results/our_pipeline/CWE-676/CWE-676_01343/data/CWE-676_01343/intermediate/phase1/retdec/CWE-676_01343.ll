source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

%_TYPEDEF___mbstate_t = type { i32, i64 }

@global_var_4010 = global i64 0
@global_var_2004 = constant [17 x i8] c"Conversion error\00"
@global_var_2015 = constant [15 x i8] c"Converted: %s\0A\00"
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

define i32 @function_10d0(i8* %dst, i32** %src, i32 %nwc, i32 %len, %_TYPEDEF___mbstate_t* %ps) local_unnamed_addr {
dec_label_pc_10d0:
  %0 = call i32 @wcsnrtombs(i8* %dst, i32** %src, i32 %nwc, i32 %len, %_TYPEDEF___mbstate_t* %ps), !insn.addr !8
  ret i32 %0, !insn.addr !8
}

define i32 @function_10e0(i8* %s) local_unnamed_addr {
dec_label_pc_10e0:
  %0 = call i32 @puts(i8* %s), !insn.addr !9
  ret i32 %0, !insn.addr !9
}

define i32 @function_10f0(i32* %pwcs, i8* %s, i32 %n) local_unnamed_addr {
dec_label_pc_10f0:
  %0 = call i32 @mbstowcs(i32* %pwcs, i8* %s, i32 %n), !insn.addr !10
  ret i32 %0, !insn.addr !10
}

define void @function_1100() local_unnamed_addr {
dec_label_pc_1100:
  call void @__stack_chk_fail(), !insn.addr !11
  ret void, !insn.addr !11
}

define i32 @function_1110(i8* %format, ...) local_unnamed_addr {
dec_label_pc_1110:
  %0 = call i32 (i8*, ...) @printf(i8* %format), !insn.addr !12
  ret i32 %0, !insn.addr !12
}

define i32 @function_1120(i32* %s) local_unnamed_addr {
dec_label_pc_1120:
  %0 = call i32 @wcslen(i32* %s), !insn.addr !13
  ret i32 %0, !insn.addr !13
}

define i64* @function_1130(i32 %size) local_unnamed_addr {
dec_label_pc_1130:
  %0 = call i64* @malloc(i32 %size), !insn.addr !14
  ret i64* %0, !insn.addr !14
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_1140:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !15
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !15
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !15
  %3 = call i32 @__libc_start_main(i64 5069, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !15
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
  %stack_var_-160 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !31
  store i64 %arg1, i64* %stack_var_-160, align 8, !insn.addr !32
  %1 = bitcast i64* %stack_var_-120 to i8*, !insn.addr !33
  %2 = bitcast i64* %stack_var_-160 to i32**, !insn.addr !33
  %3 = call i32 @wcsnrtombs(i8* nonnull %1, i32** nonnull %2, i32 ptrtoint (i32* @global_var_3e8 to i32), i32 100, %_TYPEDEF___mbstate_t* null), !insn.addr !33
  %4 = icmp eq i32 %3, -1, !insn.addr !34
  %5 = icmp eq i1 %4, false, !insn.addr !35
  br i1 %5, label %dec_label_pc_12c1, label %dec_label_pc_12b0, !insn.addr !35

dec_label_pc_12b0:                                ; preds = %dec_label_pc_1229
  %6 = call i32 @puts(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @global_var_2004, i64 0, i64 0)), !insn.addr !36
  br label %dec_label_pc_12dc, !insn.addr !37

dec_label_pc_12c1:                                ; preds = %dec_label_pc_1229
  %7 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([15 x i8], [15 x i8]* @global_var_2015, i64 0, i64 0), i64* nonnull %stack_var_-120), !insn.addr !38
  br label %dec_label_pc_12dc, !insn.addr !38

dec_label_pc_12dc:                                ; preds = %dec_label_pc_12c1, %dec_label_pc_12b0
  %8 = call i64 @__readfsqword(i64 40), !insn.addr !39
  %9 = icmp eq i64 %0, %8, !insn.addr !39
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !40
  br i1 %9, label %dec_label_pc_12f1, label %dec_label_pc_12ec, !insn.addr !40

dec_label_pc_12ec:                                ; preds = %dec_label_pc_12dc
  call void @__stack_chk_fail(), !insn.addr !41
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !41
  br label %dec_label_pc_12f1, !insn.addr !41

dec_label_pc_12f1:                                ; preds = %dec_label_pc_12ec, %dec_label_pc_12dc
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !42
}

define i64 @function_good(i64 %arg1) local_unnamed_addr {
dec_label_pc_12f3:
  %rax.0.reg2mem = alloca i64, !insn.addr !43
  %stack_var_-120 = alloca i64, align 8
  %stack_var_-160 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !44
  store i64 %arg1, i64* %stack_var_-160, align 8, !insn.addr !45
  %1 = inttoptr i64 %arg1 to i32*, !insn.addr !46
  %2 = call i32 @wcslen(i32* %1), !insn.addr !46
  %3 = bitcast i64* %stack_var_-120 to i8*, !insn.addr !47
  %4 = bitcast i64* %stack_var_-160 to i32**, !insn.addr !47
  %5 = call i32 @wcsnrtombs(i8* nonnull %3, i32** nonnull %4, i32 %2, i32 100, %_TYPEDEF___mbstate_t* null), !insn.addr !47
  %6 = icmp eq i32 %5, -1, !insn.addr !48
  %7 = icmp eq i1 %6, false, !insn.addr !49
  br i1 %7, label %dec_label_pc_139b, label %dec_label_pc_138a, !insn.addr !49

dec_label_pc_138a:                                ; preds = %dec_label_pc_12f3
  %8 = call i32 @puts(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @global_var_2004, i64 0, i64 0)), !insn.addr !50
  br label %dec_label_pc_13b6, !insn.addr !51

dec_label_pc_139b:                                ; preds = %dec_label_pc_12f3
  %9 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([15 x i8], [15 x i8]* @global_var_2015, i64 0, i64 0), i64* nonnull %stack_var_-120), !insn.addr !52
  br label %dec_label_pc_13b6, !insn.addr !52

dec_label_pc_13b6:                                ; preds = %dec_label_pc_139b, %dec_label_pc_138a
  %10 = call i64 @__readfsqword(i64 40), !insn.addr !53
  %11 = icmp eq i64 %0, %10, !insn.addr !53
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !54
  br i1 %11, label %dec_label_pc_13cb, label %dec_label_pc_13c6, !insn.addr !54

dec_label_pc_13c6:                                ; preds = %dec_label_pc_13b6
  call void @__stack_chk_fail(), !insn.addr !55
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !55
  br label %dec_label_pc_13cb, !insn.addr !55

dec_label_pc_13cb:                                ; preds = %dec_label_pc_13c6, %dec_label_pc_13b6
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !56

; uselistorder directives
  uselistorder void ()* @__stack_chk_fail, { 1, 0, 2 }
  uselistorder i32 (i8*, ...)* @printf, { 1, 0, 2 }
  uselistorder i32 (i8*)* @puts, { 1, 0, 2 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_13cd:
  %storemerge.reg2mem = alloca i64, !insn.addr !57
  %0 = trunc i64 %argc to i32, !insn.addr !58
  %1 = icmp eq i32 %0, 2, !insn.addr !59
  store i64 1, i64* %storemerge.reg2mem, !insn.addr !60
  br i1 %1, label %dec_label_pc_13ed, label %dec_label_pc_1443, !insn.addr !60

dec_label_pc_13ed:                                ; preds = %dec_label_pc_13cd
  %2 = call i64* @malloc(i32 4000), !insn.addr !61
  %3 = ptrtoint i64* %2 to i64, !insn.addr !61
  %4 = ptrtoint i8** %argv to i64, !insn.addr !62
  %5 = add i64 %4, 8, !insn.addr !63
  %6 = inttoptr i64 %5 to i64*, !insn.addr !64
  %7 = load i64, i64* %6, align 8, !insn.addr !64
  %8 = bitcast i64* %2 to i32*, !insn.addr !65
  %9 = inttoptr i64 %7 to i8*, !insn.addr !65
  %10 = call i32 @mbstowcs(i32* %8, i8* %9, i32 ptrtoint (i32* @global_var_3e8 to i32)), !insn.addr !65
  %11 = call i64 @function_bad(i64 %3), !insn.addr !66
  %12 = call i64 @function_good(i64 %3), !insn.addr !67
  call void @free(i64* %2), !insn.addr !68
  store i64 0, i64* %storemerge.reg2mem, !insn.addr !69
  br label %dec_label_pc_1443, !insn.addr !69

dec_label_pc_1443:                                ; preds = %dec_label_pc_13cd, %dec_label_pc_13ed
  %storemerge.reload = load i64, i64* %storemerge.reg2mem
  ret i64 %storemerge.reload, !insn.addr !70

; uselistorder directives
  uselistorder i64* %storemerge.reg2mem, { 0, 2, 1 }
  uselistorder i64 0, { 0, 1, 2, 5, 6, 7, 8, 10, 4, 3, 11, 9 }
  uselistorder label %dec_label_pc_1443, { 1, 0 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_1448:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !71

; uselistorder directives
  uselistorder i32 1, { 1, 2, 7, 6, 3, 9, 8, 4, 0, 10, 5 }
}

declare void @free(i64*) local_unnamed_addr

declare i32 @wcsnrtombs(i8*, i32**, i32, i32, %_TYPEDEF___mbstate_t*) local_unnamed_addr

declare i32 @puts(i8*) local_unnamed_addr

declare i32 @mbstowcs(i32*, i8*, i32) local_unnamed_addr

declare void @__stack_chk_fail() local_unnamed_addr

declare i32 @printf(i8*, ...) local_unnamed_addr

declare i32 @wcslen(i32*) local_unnamed_addr

declare i64* @malloc(i32) local_unnamed_addr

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
!32 = !{i64 4707}
!33 = !{i64 4768}
!34 = !{i64 4777}
!35 = !{i64 4782}
!36 = !{i64 4794}
!37 = !{i64 4799}
!38 = !{i64 4823}
!39 = !{i64 4833}
!40 = !{i64 4842}
!41 = !{i64 4844}
!42 = !{i64 4850}
!43 = !{i64 4851}
!44 = !{i64 4873}
!45 = !{i64 4909}
!46 = !{i64 4945}
!47 = !{i64 4986}
!48 = !{i64 4995}
!49 = !{i64 5000}
!50 = !{i64 5012}
!51 = !{i64 5017}
!52 = !{i64 5041}
!53 = !{i64 5051}
!54 = !{i64 5060}
!55 = !{i64 5062}
!56 = !{i64 5068}
!57 = !{i64 5069}
!58 = !{i64 5081}
!59 = !{i64 5088}
!60 = !{i64 5092}
!61 = !{i64 5106}
!62 = !{i64 5115}
!63 = !{i64 5119}
!64 = !{i64 5123}
!65 = !{i64 5141}
!66 = !{i64 5153}
!67 = !{i64 5165}
!68 = !{i64 5177}
!69 = !{i64 5182}
!70 = !{i64 5188}
!71 = !{i64 5204}
