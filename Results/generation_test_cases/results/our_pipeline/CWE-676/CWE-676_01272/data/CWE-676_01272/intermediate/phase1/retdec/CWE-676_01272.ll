source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

@global_var_4010 = global i64 0
@global_var_2004 = constant [4 x i8] c"100\00"
@0 = external global i32
@global_var_3ff = global i1 false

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

define void @function_1050(i64* %d) local_unnamed_addr {
dec_label_pc_1050:
  call void @__cxa_finalize(i64* %d), !insn.addr !6
  ret void, !insn.addr !6
}

define void @function_1060() local_unnamed_addr {
dec_label_pc_1060:
  call void @__stack_chk_fail(), !insn.addr !7
  ret void, !insn.addr !7
}

define i32 @function_1070(i8* %nptr) local_unnamed_addr {
dec_label_pc_1070:
  %0 = call i32 @atoi(i8* %nptr), !insn.addr !8
  ret i32 %0, !insn.addr !8
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_1080:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !9
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !9
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !9
  %3 = call i32 @__libc_start_main(i64 4922, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !9
  %4 = call i64 @__asm_hlt(), !insn.addr !10
  unreachable, !insn.addr !10
}

define i64 @deregister_tm_clones() local_unnamed_addr {
dec_label_pc_10b0:
  ret i64 ptrtoint (i64* @global_var_4010 to i64), !insn.addr !11
}

define i64 @register_tm_clones() local_unnamed_addr {
dec_label_pc_10e0:
  ret i64 0, !insn.addr !12
}

define i64 @__do_global_dtors_aux() local_unnamed_addr {
dec_label_pc_1120:
  %0 = alloca i64
  %1 = load i64, i64* %0
  %2 = load i8, i8* bitcast (i64* @global_var_4010 to i8*), align 8, !insn.addr !13
  %3 = icmp eq i8 %2, 0, !insn.addr !13
  %4 = icmp eq i1 %3, false, !insn.addr !14
  br i1 %4, label %dec_label_pc_1158, label %dec_label_pc_112d, !insn.addr !14

dec_label_pc_112d:                                ; preds = %dec_label_pc_1120
  %5 = load i64, i64* inttoptr (i64 16376 to i64*), align 8, !insn.addr !15
  %6 = icmp eq i64 %5, 0, !insn.addr !15
  br i1 %6, label %dec_label_pc_1147, label %dec_label_pc_113b, !insn.addr !16

dec_label_pc_113b:                                ; preds = %dec_label_pc_112d
  %7 = load i64, i64* inttoptr (i64 16392 to i64*), align 8, !insn.addr !17
  %8 = inttoptr i64 %7 to i64*, !insn.addr !18
  call void @__cxa_finalize(i64* %8), !insn.addr !18
  br label %dec_label_pc_1147, !insn.addr !18

dec_label_pc_1147:                                ; preds = %dec_label_pc_113b, %dec_label_pc_112d
  %9 = call i64 @deregister_tm_clones(), !insn.addr !19
  store i8 1, i8* bitcast (i64* @global_var_4010 to i8*), align 8, !insn.addr !20
  ret i64 %9, !insn.addr !21

dec_label_pc_1158:                                ; preds = %dec_label_pc_1120
  ret i64 %1, !insn.addr !22
}

define i64 @frame_dummy() local_unnamed_addr {
dec_label_pc_1160:
  %0 = call i64 @register_tm_clones(), !insn.addr !23
  ret i64 %0, !insn.addr !23
}

define i64 @function_bad(i64 %arg1) local_unnamed_addr {
dec_label_pc_1169:
  %rax.0.reg2mem = alloca i64, !insn.addr !24
  %stack_var_-56 = alloca i64, align 8
  %0 = ptrtoint i64* %stack_var_-56 to i64, !insn.addr !25
  %1 = call i64 @__readfsqword(i64 40), !insn.addr !26
  %2 = inttoptr i64 %arg1 to i8*, !insn.addr !27
  %3 = call i32 @atoi(i8* %2), !insn.addr !27
  %4 = sext i32 %3 to i64, !insn.addr !28
  %5 = add nsw i64 %4, 23, !insn.addr !29
  %6 = udiv i64 %5, 16
  %7 = mul i64 %6, 16
  %8 = and i64 %7, -4096, !insn.addr !30
  %9 = and i64 %7, 4080, !insn.addr !31
  %10 = add i64 %0, 15, !insn.addr !32
  %11 = sub i64 %10, %9, !insn.addr !33
  %12 = sub i64 %11, %8, !insn.addr !34
  %13 = and i64 %12, -16, !insn.addr !35
  %14 = inttoptr i64 %13 to i32*, !insn.addr !36
  store i32 1953719668, i32* %14, align 16, !insn.addr !36
  %15 = or i64 %13, 4, !insn.addr !37
  %16 = inttoptr i64 %15 to i8*, !insn.addr !37
  store i8 0, i8* %16, align 4, !insn.addr !37
  %17 = call i64 @__readfsqword(i64 40), !insn.addr !38
  %18 = icmp eq i64 %1, %17, !insn.addr !38
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !39
  br i1 %18, label %dec_label_pc_1244, label %dec_label_pc_123f, !insn.addr !39

dec_label_pc_123f:                                ; preds = %dec_label_pc_1169
  call void @__stack_chk_fail(), !insn.addr !40
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !40
  br label %dec_label_pc_1244, !insn.addr !40

dec_label_pc_1244:                                ; preds = %dec_label_pc_123f, %dec_label_pc_1169
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !41

; uselistorder directives
  uselistorder i64 %7, { 1, 0 }
}

define i64 @function_good(i64 %arg1) local_unnamed_addr {
dec_label_pc_1246:
  %rax.0.reg2mem = alloca i64, !insn.addr !42
  %stack_var_-56 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !43
  %1 = inttoptr i64 %arg1 to i8*, !insn.addr !44
  %2 = call i32 @atoi(i8* %1), !insn.addr !44
  %3 = icmp slt i32 %2, 1, !insn.addr !45
  %4 = icmp sgt i32 %2, ptrtoint (i1* @global_var_3ff to i32), !insn.addr !46
  %or.cond = or i1 %3, %4
  br i1 %or.cond, label %dec_label_pc_1323, label %dec_label_pc_128b, !insn.addr !45

dec_label_pc_128b:                                ; preds = %dec_label_pc_1246
  %5 = ptrtoint i64* %stack_var_-56 to i64, !insn.addr !47
  %6 = add i32 %2, 23, !insn.addr !48
  %7 = udiv i32 %6, 16
  %8 = mul i32 %7, 16
  %9 = zext i32 %8 to i64
  %10 = and i64 %9, 4294963200, !insn.addr !49
  %11 = and i64 %9, 4080, !insn.addr !50
  %12 = add i64 %5, 15, !insn.addr !51
  %13 = sub i64 %12, %11, !insn.addr !52
  %14 = sub i64 %13, %10, !insn.addr !53
  %15 = and i64 %14, -16, !insn.addr !54
  %16 = inttoptr i64 %15 to i32*, !insn.addr !55
  store i32 1953719668, i32* %16, align 16, !insn.addr !55
  %17 = or i64 %15, 4, !insn.addr !56
  %18 = inttoptr i64 %17 to i8*, !insn.addr !56
  store i8 0, i8* %18, align 4, !insn.addr !56
  br label %dec_label_pc_1323, !insn.addr !56

dec_label_pc_1323:                                ; preds = %dec_label_pc_128b, %dec_label_pc_1246
  %19 = call i64 @__readfsqword(i64 40), !insn.addr !57
  %20 = icmp eq i64 %0, %19, !insn.addr !57
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !58
  br i1 %20, label %dec_label_pc_1338, label %dec_label_pc_1333, !insn.addr !58

dec_label_pc_1333:                                ; preds = %dec_label_pc_1323
  call void @__stack_chk_fail(), !insn.addr !59
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !59
  br label %dec_label_pc_1338, !insn.addr !59

dec_label_pc_1338:                                ; preds = %dec_label_pc_1333, %dec_label_pc_1323
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !60

; uselistorder directives
  uselistorder i64 %9, { 1, 0 }
  uselistorder void ()* @__stack_chk_fail, { 1, 0, 2 }
  uselistorder i1 false, { 1, 0 }
  uselistorder i32 (i8*)* @atoi, { 1, 0, 2 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_133a:
  %0 = trunc i64 %argc to i32, !insn.addr !61
  %1 = icmp slt i32 %0, 2, !insn.addr !62
  br i1 %1, label %dec_label_pc_1366, label %dec_label_pc_1353, !insn.addr !62

dec_label_pc_1353:                                ; preds = %dec_label_pc_133a
  %2 = ptrtoint i8** %argv to i64, !insn.addr !63
  %3 = add i64 %2, 8, !insn.addr !64
  %4 = inttoptr i64 %3 to i64*, !insn.addr !65
  %5 = load i64, i64* %4, align 8, !insn.addr !65
  %6 = call i64 @function_bad(i64 %5), !insn.addr !66
  br label %dec_label_pc_1366, !insn.addr !66

dec_label_pc_1366:                                ; preds = %dec_label_pc_1353, %dec_label_pc_133a
  %7 = call i64 @function_good(i64 ptrtoint ([4 x i8]* @global_var_2004 to i64)), !insn.addr !67
  ret i64 0, !insn.addr !68

; uselistorder directives
  uselistorder i64 0, { 3, 0, 1, 6, 4, 2, 7, 5 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_137c:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !69

; uselistorder directives
  uselistorder i32 1, { 1, 5, 6, 2, 7, 3, 0, 8, 4 }
}

declare void @__stack_chk_fail() local_unnamed_addr

declare i32 @atoi(i8*) local_unnamed_addr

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
!6 = !{i64 4180}
!7 = !{i64 4196}
!8 = !{i64 4212}
!9 = !{i64 4255}
!10 = !{i64 4261}
!11 = !{i64 4312}
!12 = !{i64 4376}
!13 = !{i64 4388}
!14 = !{i64 4395}
!15 = !{i64 4398}
!16 = !{i64 4409}
!17 = !{i64 4411}
!18 = !{i64 4418}
!19 = !{i64 4423}
!20 = !{i64 4428}
!21 = !{i64 4436}
!22 = !{i64 4440}
!23 = !{i64 4452}
!24 = !{i64 4457}
!25 = !{i64 4465}
!26 = !{i64 4473}
!27 = !{i64 4495}
!28 = !{i64 4506}
!29 = !{i64 4521}
!30 = !{i64 4544}
!31 = !{i64 4583}
!32 = !{i64 4554}
!33 = !{i64 4589}
!34 = !{i64 4625}
!35 = !{i64 4629}
!36 = !{i64 4645}
!37 = !{i64 4651}
!38 = !{i64 4660}
!39 = !{i64 4669}
!40 = !{i64 4671}
!41 = !{i64 4677}
!42 = !{i64 4678}
!43 = !{i64 4694}
!44 = !{i64 4716}
!45 = !{i64 4728}
!46 = !{i64 4741}
!47 = !{i64 4686}
!48 = !{i64 4765}
!49 = !{i64 4788}
!50 = !{i64 4827}
!51 = !{i64 4798}
!52 = !{i64 4833}
!53 = !{i64 4869}
!54 = !{i64 4873}
!55 = !{i64 4889}
!56 = !{i64 4895}
!57 = !{i64 4904}
!58 = !{i64 4913}
!59 = !{i64 4915}
!60 = !{i64 4921}
!61 = !{i64 4934}
!62 = !{i64 4945}
!63 = !{i64 4947}
!64 = !{i64 4951}
!65 = !{i64 4955}
!66 = !{i64 4961}
!67 = !{i64 4976}
!68 = !{i64 4987}
!69 = !{i64 5000}
