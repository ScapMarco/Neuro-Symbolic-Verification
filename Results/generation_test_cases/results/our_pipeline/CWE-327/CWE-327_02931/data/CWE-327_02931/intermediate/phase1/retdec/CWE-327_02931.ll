source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

@global_var_4010 = global i64 0
@global_var_2004 = constant [17 x i8] c"Weak crypto used\00"
@global_var_2015 = constant [19 x i8] c"Secure crypto used\00"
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

define void @function_1070(i64* %d) local_unnamed_addr {
dec_label_pc_1070:
  call void @__cxa_finalize(i64* %d), !insn.addr !6
  ret void, !insn.addr !6
}

define i32 @function_1080(i8* %s) local_unnamed_addr {
dec_label_pc_1080:
  %0 = call i32 @puts(i8* %s), !insn.addr !7
  ret i32 %0, !insn.addr !7
}

define i32 @function_1090(i8* %s) local_unnamed_addr {
dec_label_pc_1090:
  %0 = call i32 @strlen(i8* %s), !insn.addr !8
  ret i32 %0, !insn.addr !8
}

define void @function_10a0() local_unnamed_addr {
dec_label_pc_10a0:
  call void @__stack_chk_fail(), !insn.addr !9
  ret void, !insn.addr !9
}

define i64* @function_10b0(i64* %s, i32 %c, i32 %n) local_unnamed_addr {
dec_label_pc_10b0:
  %0 = call i64* @memset(i64* %s, i32 %c, i32 %n), !insn.addr !10
  ret i64* %0, !insn.addr !10
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_10c0:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !11
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !11
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !11
  %3 = call i32 @__libc_start_main(i64 4984, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !11
  %4 = call i64 @__asm_hlt(), !insn.addr !12
  unreachable, !insn.addr !12
}

define i64 @deregister_tm_clones() local_unnamed_addr {
dec_label_pc_10f0:
  ret i64 ptrtoint (i64* @global_var_4010 to i64), !insn.addr !13
}

define i64 @register_tm_clones() local_unnamed_addr {
dec_label_pc_1120:
  ret i64 0, !insn.addr !14
}

define i64 @__do_global_dtors_aux() local_unnamed_addr {
dec_label_pc_1160:
  %0 = alloca i64
  %1 = load i64, i64* %0
  %2 = load i8, i8* bitcast (i64* @global_var_4010 to i8*), align 8, !insn.addr !15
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
  store i8 1, i8* bitcast (i64* @global_var_4010 to i8*), align 8, !insn.addr !22
  ret i64 %9, !insn.addr !23

dec_label_pc_1198:                                ; preds = %dec_label_pc_1160
  ret i64 %1, !insn.addr !24
}

define i64 @frame_dummy() local_unnamed_addr {
dec_label_pc_11a0:
  %0 = call i64 @register_tm_clones(), !insn.addr !25
  ret i64 %0, !insn.addr !25
}

define i64 @des_set_odd_parity(i64* %arg1) local_unnamed_addr {
dec_label_pc_11a9:
  %indvars.iv.reg2mem = alloca i64, !insn.addr !26
  %stack_var_-16.15.reg2mem = alloca i32, !insn.addr !26
  %storemerge26.reg2mem = alloca i32, !insn.addr !26
  %0 = ptrtoint i64* %arg1 to i64
  store i64 0, i64* %indvars.iv.reg2mem
  br label %dec_label_pc_11fc.preheader

dec_label_pc_11d1:                                ; preds = %dec_label_pc_11d1, %dec_label_pc_11fc.preheader
  %stack_var_-16.15.reload = load i32, i32* %stack_var_-16.15.reg2mem
  %storemerge26.reload = load i32, i32* %storemerge26.reg2mem
  %1 = icmp eq i32 %storemerge26.reload, 0, !insn.addr !27
  %2 = lshr i32 %17, %storemerge26.reload
  %3 = zext i32 %2 to i64
  %rdx.0 = select i1 %1, i64 %16, i64 %3
  %4 = urem i64 %rdx.0, 2
  %5 = icmp ne i64 %4, 0, !insn.addr !28
  %6 = zext i1 %5 to i32
  %spec.select = add i32 %stack_var_-16.15.reload, %6
  %7 = add nuw nsw i32 %storemerge26.reload, 1, !insn.addr !29
  %exitcond = icmp eq i32 %7, 7
  store i32 %7, i32* %storemerge26.reg2mem, !insn.addr !30
  store i32 %spec.select, i32* %stack_var_-16.15.reg2mem, !insn.addr !30
  br i1 %exitcond, label %dec_label_pc_1202, label %dec_label_pc_11d1, !insn.addr !30

dec_label_pc_1202:                                ; preds = %dec_label_pc_11d1
  %8 = urem i8 %15, -128
  %9 = trunc i32 %spec.select to i8
  %10 = shl i8 %9, 7
  %11 = or i8 %10, %8
  %12 = xor i8 %11, -128
  store i8 %12, i8* %14, align 1, !insn.addr !31
  %indvars.iv.next = add nuw nsw i64 %indvars.iv.reload, 1
  %exitcond8 = icmp eq i64 %indvars.iv.next, 8
  store i64 %indvars.iv.next, i64* %indvars.iv.reg2mem, !insn.addr !32
  br i1 %exitcond8, label %dec_label_pc_1250, label %dec_label_pc_11fc.preheader, !insn.addr !32

dec_label_pc_11fc.preheader:                      ; preds = %dec_label_pc_1202, %dec_label_pc_11a9
  %indvars.iv.reload = load i64, i64* %indvars.iv.reg2mem
  %13 = add i64 %indvars.iv.reload, %0
  %14 = inttoptr i64 %13 to i8*
  %15 = load i8, i8* %14, align 1
  %16 = zext i8 %15 to i64, !insn.addr !33
  %17 = zext i8 %15 to i32
  store i32 0, i32* %storemerge26.reg2mem
  store i32 0, i32* %stack_var_-16.15.reg2mem
  br label %dec_label_pc_11d1

dec_label_pc_1250:                                ; preds = %dec_label_pc_1202
  ret i64 %13, !insn.addr !34

; uselistorder directives
  uselistorder i8 %15, { 1, 2, 0 }
  uselistorder i8* %14, { 1, 0 }
  uselistorder i64 %indvars.iv.reload, { 1, 0 }
  uselistorder i32 %spec.select, { 1, 0 }
  uselistorder i32* %storemerge26.reg2mem, { 2, 1, 0 }
  uselistorder i32* %stack_var_-16.15.reg2mem, { 2, 1, 0 }
  uselistorder i8 -128, { 1, 0 }
  uselistorder label %dec_label_pc_11d1, { 1, 0 }
}

define i64 @sha256(i64* %arg1, i64 %arg2, i64* %arg3) local_unnamed_addr {
dec_label_pc_1254:
  %0 = call i64* @memset(i64* %arg3, i32 66, i32 32), !insn.addr !35
  %1 = ptrtoint i64* %0 to i64, !insn.addr !35
  ret i64 %1, !insn.addr !36
}

define i64 @function_bad() local_unnamed_addr {
dec_label_pc_1284:
  %rax.0.reg2mem = alloca i64, !insn.addr !37
  %stack_var_-24 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !38
  store i64 -1167088091436534766, i64* %stack_var_-24, align 8, !insn.addr !39
  %1 = call i64 @des_set_odd_parity(i64* nonnull %stack_var_-24), !insn.addr !40
  %2 = call i32 @puts(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @global_var_2004, i64 0, i64 0)), !insn.addr !41
  %3 = call i64 @__readfsqword(i64 40), !insn.addr !42
  %4 = icmp eq i64 %0, %3, !insn.addr !42
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !43
  br i1 %4, label %dec_label_pc_12dd, label %dec_label_pc_12d8, !insn.addr !43

dec_label_pc_12d8:                                ; preds = %dec_label_pc_1284
  call void @__stack_chk_fail(), !insn.addr !44
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !44
  br label %dec_label_pc_12dd, !insn.addr !44

dec_label_pc_12dd:                                ; preds = %dec_label_pc_12d8, %dec_label_pc_1284
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !45
}

define i64 @function_good() local_unnamed_addr {
dec_label_pc_12df:
  %rax.0.reg2mem = alloca i64, !insn.addr !46
  %stack_var_-56 = alloca i64, align 8
  %stack_var_-88 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !47
  store i64 8386094071696024948, i64* %stack_var_-88, align 8, !insn.addr !48
  %1 = bitcast i64* %stack_var_-88 to i8*, !insn.addr !49
  %2 = call i32 @strlen(i8* nonnull %1), !insn.addr !49
  %3 = zext i32 %2 to i64, !insn.addr !50
  %4 = call i64 @sha256(i64* nonnull %stack_var_-88, i64 %3, i64* nonnull %stack_var_-56), !insn.addr !51
  %5 = call i32 @puts(i8* getelementptr inbounds ([19 x i8], [19 x i8]* @global_var_2015, i64 0, i64 0)), !insn.addr !52
  %6 = call i64 @__readfsqword(i64 40), !insn.addr !53
  %7 = icmp eq i64 %0, %6, !insn.addr !53
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !54
  br i1 %7, label %dec_label_pc_1376, label %dec_label_pc_1371, !insn.addr !54

dec_label_pc_1371:                                ; preds = %dec_label_pc_12df
  call void @__stack_chk_fail(), !insn.addr !55
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !55
  br label %dec_label_pc_1376, !insn.addr !55

dec_label_pc_1376:                                ; preds = %dec_label_pc_1371, %dec_label_pc_12df
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !56

; uselistorder directives
  uselistorder void ()* @__stack_chk_fail, { 1, 0, 2 }
  uselistorder i32 (i8*)* @puts, { 1, 0, 2 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_1378:
  %0 = call i64 @function_bad(), !insn.addr !57
  %1 = call i64 @function_good(), !insn.addr !58
  ret i64 0, !insn.addr !59

; uselistorder directives
  uselistorder i64 0, { 4, 0, 6, 7, 1, 8, 9, 10, 2, 12, 5, 3, 13, 11 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_139c:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !60

; uselistorder directives
  uselistorder i32 1, { 1, 9, 8, 2, 10, 3, 12, 6, 5, 4, 0, 11, 7 }
}

declare i32 @puts(i8*) local_unnamed_addr

declare i32 @strlen(i8*) local_unnamed_addr

declare void @__stack_chk_fail() local_unnamed_addr

declare i64* @memset(i64*, i32, i32) local_unnamed_addr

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
!27 = !{i64 4585}
!28 = !{i64 4592}
!29 = !{i64 4600}
!30 = !{i64 4608}
!31 = !{i64 4672}
!32 = !{i64 4682}
!33 = !{i64 4577}
!34 = !{i64 4691}
!35 = !{i64 4732}
!36 = !{i64 4739}
!37 = !{i64 4740}
!38 = !{i64 4752}
!39 = !{i64 4777}
!40 = !{i64 4788}
!41 = !{i64 4803}
!42 = !{i64 4813}
!43 = !{i64 4822}
!44 = !{i64 4824}
!45 = !{i64 4830}
!46 = !{i64 4831}
!47 = !{i64 4843}
!48 = !{i64 4878}
!49 = !{i64 4921}
!50 = !{i64 4936}
!51 = !{i64 4941}
!52 = !{i64 4956}
!53 = !{i64 4966}
!54 = !{i64 4975}
!55 = !{i64 4977}
!56 = !{i64 4983}
!57 = !{i64 4997}
!58 = !{i64 5007}
!59 = !{i64 5018}
!60 = !{i64 5032}
