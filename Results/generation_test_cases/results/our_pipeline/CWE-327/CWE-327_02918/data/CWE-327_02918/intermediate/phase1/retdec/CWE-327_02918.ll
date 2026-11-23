source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

@global_var_4010 = global i64 0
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

define void @function_1050(i64* %d) local_unnamed_addr {
dec_label_pc_1050:
  call void @__cxa_finalize(i64* %d), !insn.addr !6
  ret void, !insn.addr !6
}

define i32 @function_1060(i8* %s) local_unnamed_addr {
dec_label_pc_1060:
  %0 = call i32 @strlen(i8* %s), !insn.addr !7
  ret i32 %0, !insn.addr !7
}

define void @function_1070() local_unnamed_addr {
dec_label_pc_1070:
  call void @__stack_chk_fail(), !insn.addr !8
  ret void, !insn.addr !8
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_1080:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !9
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !9
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !9
  %3 = call i32 @__libc_start_main(i64 4832, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !9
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

define i64 @sha1_transform(i64* %arg1, i64* %arg2) local_unnamed_addr {
dec_label_pc_1169:
  %0 = ptrtoint i64* %arg2 to i64
  %1 = bitcast i64* %arg2 to i32*, !insn.addr !24
  store i32 305419896, i32* %1, align 4, !insn.addr !24
  %2 = add i64 %0, 4, !insn.addr !25
  %3 = inttoptr i64 %2 to i32*, !insn.addr !26
  store i32 -1698898192, i32* %3, align 4, !insn.addr !26
  %4 = add i64 %0, 8, !insn.addr !27
  %5 = inttoptr i64 %4 to i32*, !insn.addr !28
  store i32 -2023406815, i32* %5, align 4, !insn.addr !28
  %6 = add i64 %0, 12, !insn.addr !29
  %7 = inttoptr i64 %6 to i32*, !insn.addr !30
  store i32 267242409, i32* %7, align 4, !insn.addr !30
  %8 = add i64 %0, 16, !insn.addr !31
  %9 = inttoptr i64 %8 to i32*, !insn.addr !32
  store i32 286331153, i32* %9, align 4, !insn.addr !32
  ret i64 %8, !insn.addr !33

; uselistorder directives
  uselistorder i64 %8, { 1, 0 }
}

define i64 @sha256(i64* %arg1, i64 %arg2, i64* %arg3) local_unnamed_addr {
dec_label_pc_11be:
  %storemerge2.reg2mem = alloca i32, !insn.addr !34
  %indvars.iv.reg2mem = alloca i64, !insn.addr !34
  %0 = ptrtoint i64* %arg3 to i64
  store i64 0, i64* %indvars.iv.reg2mem
  store i32 0, i32* %storemerge2.reg2mem
  br label %dec_label_pc_11dc

dec_label_pc_11dc:                                ; preds = %dec_label_pc_11dc, %dec_label_pc_11be
  %storemerge2.reload = load i32, i32* %storemerge2.reg2mem
  %indvars.iv.reload = load i64, i64* %indvars.iv.reg2mem
  %1 = add i64 %indvars.iv.reload, %0, !insn.addr !35
  %2 = trunc i32 %storemerge2.reload to i8
  %3 = add i8 %2, 1, !insn.addr !36
  %4 = inttoptr i64 %1 to i8*, !insn.addr !36
  store i8 %3, i8* %4, align 1, !insn.addr !36
  %indvars.iv.next = add nuw nsw i64 %indvars.iv.reload, 1
  %5 = add nuw nsw i32 %storemerge2.reload, 1, !insn.addr !37
  %exitcond = icmp eq i64 %indvars.iv.next, 32
  store i64 %indvars.iv.next, i64* %indvars.iv.reg2mem, !insn.addr !38
  store i32 %5, i32* %storemerge2.reg2mem, !insn.addr !38
  br i1 %exitcond, label %dec_label_pc_11fe, label %dec_label_pc_11dc, !insn.addr !38

dec_label_pc_11fe:                                ; preds = %dec_label_pc_11dc
  ret i64 %1, !insn.addr !39

; uselistorder directives
  uselistorder i64* %indvars.iv.reg2mem, { 1, 0, 2 }
  uselistorder i32* %storemerge2.reg2mem, { 1, 0, 2 }
}

define i64 @function_bad() local_unnamed_addr {
dec_label_pc_1202:
  %0 = alloca i128
  %rax.0.reg2mem = alloca i64, !insn.addr !40
  %1 = load i128, i128* %0
  %stack_var_-30 = alloca i64, align 8
  %stack_var_-56 = alloca i64, align 8
  %2 = call i64 @__readfsqword(i64 40), !insn.addr !41
  store i64 6278066737626506568, i64* %stack_var_-30, align 8, !insn.addr !42
  %3 = call i128 @__asm_pxor(i128 %1, i128 %1), !insn.addr !43
  %4 = call i64 @__asm_movaps(i128 %3), !insn.addr !44
  store i64 %4, i64* %stack_var_-56, align 8, !insn.addr !44
  %5 = call i64 @__asm_movd(i128 %3), !insn.addr !45
  %6 = call i64 @sha1_transform(i64* nonnull %stack_var_-30, i64* nonnull %stack_var_-56), !insn.addr !46
  %7 = call i64 @__readfsqword(i64 40), !insn.addr !47
  %8 = icmp eq i64 %2, %7, !insn.addr !47
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !48
  br i1 %8, label %dec_label_pc_126e, label %dec_label_pc_1269, !insn.addr !48

dec_label_pc_1269:                                ; preds = %dec_label_pc_1202
  call void @__stack_chk_fail(), !insn.addr !49
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !49
  br label %dec_label_pc_126e, !insn.addr !49

dec_label_pc_126e:                                ; preds = %dec_label_pc_1269, %dec_label_pc_1202
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !50

; uselistorder directives
  uselistorder i128 %3, { 1, 0 }
}

define i64 @function_good() local_unnamed_addr {
dec_label_pc_1270:
  %rax.0.reg2mem = alloca i64, !insn.addr !51
  %stack_var_-56 = alloca i64, align 8
  %stack_var_-70 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !52
  store i64 6278066737626506568, i64* %stack_var_-70, align 8, !insn.addr !53
  %1 = bitcast i64* %stack_var_-70 to i8*, !insn.addr !54
  %2 = call i32 @strlen(i8* nonnull %1), !insn.addr !54
  %3 = sext i32 %2 to i64, !insn.addr !54
  %4 = call i64 @sha256(i64* nonnull %stack_var_-70, i64 %3, i64* nonnull %stack_var_-56), !insn.addr !55
  %5 = call i64 @__readfsqword(i64 40), !insn.addr !56
  %6 = icmp eq i64 %0, %5, !insn.addr !56
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !57
  br i1 %6, label %dec_label_pc_12de, label %dec_label_pc_12d9, !insn.addr !57

dec_label_pc_12d9:                                ; preds = %dec_label_pc_1270
  call void @__stack_chk_fail(), !insn.addr !58
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !58
  br label %dec_label_pc_12de, !insn.addr !58

dec_label_pc_12de:                                ; preds = %dec_label_pc_12d9, %dec_label_pc_1270
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !59

; uselistorder directives
  uselistorder void ()* @__stack_chk_fail, { 1, 0, 2 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_12e0:
  %0 = call i64 @function_bad(), !insn.addr !60
  %1 = call i64 @function_good(), !insn.addr !61
  ret i64 0, !insn.addr !62

; uselistorder directives
  uselistorder i64 0, { 4, 0, 1, 2, 7, 5, 3, 8, 6 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_1304:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !63

; uselistorder directives
  uselistorder i32 1, { 2, 10, 9, 3, 12, 11, 4, 0, 8, 6, 5, 1, 13, 7 }
}

declare i32 @strlen(i8*) local_unnamed_addr

declare void @__stack_chk_fail() local_unnamed_addr

declare i32 @__libc_start_main(i64, i32, i8**, void ()*, void ()*, void ()*) local_unnamed_addr

declare void @__gmon_start__() local_unnamed_addr

declare void @__cxa_finalize(i64*) local_unnamed_addr

declare i64 @__asm_hlt() local_unnamed_addr

declare i128 @__asm_pxor(i128, i128) local_unnamed_addr

declare i64 @__asm_movaps(i128) local_unnamed_addr

declare i64 @__asm_movd(i128) local_unnamed_addr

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
!24 = !{i64 4477}
!25 = !{i64 4487}
!26 = !{i64 4491}
!27 = !{i64 4501}
!28 = !{i64 4505}
!29 = !{i64 4515}
!30 = !{i64 4519}
!31 = !{i64 4529}
!32 = !{i64 4533}
!33 = !{i64 4541}
!34 = !{i64 4542}
!35 = !{i64 4586}
!36 = !{i64 4592}
!37 = !{i64 4594}
!38 = !{i64 4604}
!39 = !{i64 4609}
!40 = !{i64 4610}
!41 = !{i64 4622}
!42 = !{i64 4647}
!43 = !{i64 4665}
!44 = !{i64 4669}
!45 = !{i64 4673}
!46 = !{i64 4692}
!47 = !{i64 4702}
!48 = !{i64 4711}
!49 = !{i64 4713}
!50 = !{i64 4719}
!51 = !{i64 4720}
!52 = !{i64 4732}
!53 = !{i64 4757}
!54 = !{i64 4782}
!55 = !{i64 4804}
!56 = !{i64 4814}
!57 = !{i64 4823}
!58 = !{i64 4825}
!59 = !{i64 4831}
!60 = !{i64 4845}
!61 = !{i64 4855}
!62 = !{i64 4866}
!63 = !{i64 4880}
