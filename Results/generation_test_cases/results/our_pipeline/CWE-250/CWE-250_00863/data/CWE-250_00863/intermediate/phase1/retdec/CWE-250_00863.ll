source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

%stat = type { i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32 }

@global_var_4010 = global i64 0
@global_var_2004 = constant [5 x i8] c"/tmp\00"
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

define void @function_1090(i64* %d) local_unnamed_addr {
dec_label_pc_1090:
  call void @__cxa_finalize(i64* %d), !insn.addr !6
  ret void, !insn.addr !6
}

define i32 @function_10a0(i8* %path) local_unnamed_addr {
dec_label_pc_10a0:
  %0 = call i32 @chroot(i8* %path), !insn.addr !7
  ret i32 %0, !insn.addr !7
}

define void @function_10b0() local_unnamed_addr {
dec_label_pc_10b0:
  call void @__stack_chk_fail(), !insn.addr !8
  ret void, !insn.addr !8
}

define i32 @function_10c0() local_unnamed_addr {
dec_label_pc_10c0:
  %0 = call i32 @getuid(), !insn.addr !9
  ret i32 %0, !insn.addr !9
}

define i32 @function_10d0(i8* %file, %stat* %buf) local_unnamed_addr {
dec_label_pc_10d0:
  %0 = call i32 @stat(i8* %file, %stat* %buf), !insn.addr !10
  ret i32 %0, !insn.addr !10
}

define i32 @function_10e0(i32 %gid) local_unnamed_addr {
dec_label_pc_10e0:
  %0 = call i32 @setgid(i32 %gid), !insn.addr !11
  ret i32 %0, !insn.addr !11
}

define i32 @function_10f0(i32 %uid) local_unnamed_addr {
dec_label_pc_10f0:
  %0 = call i32 @setuid(i32 %uid), !insn.addr !12
  ret i32 %0, !insn.addr !12
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_1100:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !13
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !13
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !13
  %3 = call i32 @__libc_start_main(i64 4842, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !13
  %4 = call i64 @__asm_hlt(), !insn.addr !14
  unreachable, !insn.addr !14
}

define i64 @deregister_tm_clones() local_unnamed_addr {
dec_label_pc_1130:
  ret i64 ptrtoint (i64* @global_var_4010 to i64), !insn.addr !15
}

define i64 @register_tm_clones() local_unnamed_addr {
dec_label_pc_1160:
  ret i64 0, !insn.addr !16
}

define i64 @__do_global_dtors_aux() local_unnamed_addr {
dec_label_pc_11a0:
  %0 = alloca i64
  %1 = load i64, i64* %0
  %2 = load i8, i8* bitcast (i64* @global_var_4010 to i8*), align 8, !insn.addr !17
  %3 = icmp eq i8 %2, 0, !insn.addr !17
  %4 = icmp eq i1 %3, false, !insn.addr !18
  br i1 %4, label %dec_label_pc_11d8, label %dec_label_pc_11ad, !insn.addr !18

dec_label_pc_11ad:                                ; preds = %dec_label_pc_11a0
  %5 = load i64, i64* inttoptr (i64 16376 to i64*), align 8, !insn.addr !19
  %6 = icmp eq i64 %5, 0, !insn.addr !19
  br i1 %6, label %dec_label_pc_11c7, label %dec_label_pc_11bb, !insn.addr !20

dec_label_pc_11bb:                                ; preds = %dec_label_pc_11ad
  %7 = load i64, i64* inttoptr (i64 16392 to i64*), align 8, !insn.addr !21
  %8 = inttoptr i64 %7 to i64*, !insn.addr !22
  call void @__cxa_finalize(i64* %8), !insn.addr !22
  br label %dec_label_pc_11c7, !insn.addr !22

dec_label_pc_11c7:                                ; preds = %dec_label_pc_11bb, %dec_label_pc_11ad
  %9 = call i64 @deregister_tm_clones(), !insn.addr !23
  store i8 1, i8* bitcast (i64* @global_var_4010 to i8*), align 8, !insn.addr !24
  ret i64 %9, !insn.addr !25

dec_label_pc_11d8:                                ; preds = %dec_label_pc_11a0
  ret i64 %1, !insn.addr !26
}

define i64 @frame_dummy() local_unnamed_addr {
dec_label_pc_11e0:
  %0 = call i64 @register_tm_clones(), !insn.addr !27
  ret i64 %0, !insn.addr !27
}

define i64 @function_bad(i64 %arg1) local_unnamed_addr {
dec_label_pc_11e9:
  %0 = alloca i32
  %rax.0.reg2mem = alloca i64, !insn.addr !28
  %1 = load i32, i32* %0
  %stack_var_-168 = alloca i64, align 8
  %2 = call i64 @__readfsqword(i64 40), !insn.addr !29
  %3 = inttoptr i64 %arg1 to i8*, !insn.addr !30
  %4 = bitcast i64* %stack_var_-168 to %stat*, !insn.addr !30
  %5 = call i32 @stat(i8* %3, %stat* nonnull %4), !insn.addr !30
  %6 = or i32 %5, %1
  %7 = icmp eq i32 %6, 0
  br i1 %7, label %dec_label_pc_1235, label %dec_label_pc_1244, !insn.addr !31

dec_label_pc_1235:                                ; preds = %dec_label_pc_11e9
  %8 = call i32 @chroot(i8* %3), !insn.addr !32
  br label %dec_label_pc_1244, !insn.addr !32

dec_label_pc_1244:                                ; preds = %dec_label_pc_11e9, %dec_label_pc_1235
  %9 = call i64 @__readfsqword(i64 40), !insn.addr !33
  %10 = icmp eq i64 %2, %9, !insn.addr !33
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !34
  br i1 %10, label %dec_label_pc_1259, label %dec_label_pc_1254, !insn.addr !34

dec_label_pc_1254:                                ; preds = %dec_label_pc_1244
  call void @__stack_chk_fail(), !insn.addr !35
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !35
  br label %dec_label_pc_1259, !insn.addr !35

dec_label_pc_1259:                                ; preds = %dec_label_pc_1254, %dec_label_pc_1244
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !36

; uselistorder directives
  uselistorder label %dec_label_pc_1244, { 1, 0 }
}

define i64 @function_good(i64 %arg1) local_unnamed_addr {
dec_label_pc_125b:
  %0 = alloca i32
  %rax.0.reg2mem = alloca i64, !insn.addr !37
  %1 = load i32, i32* %0
  %stack_var_-168 = alloca i64, align 8
  %2 = call i64 @__readfsqword(i64 40), !insn.addr !38
  %3 = inttoptr i64 %arg1 to i8*, !insn.addr !39
  %4 = bitcast i64* %stack_var_-168 to %stat*, !insn.addr !39
  %5 = call i32 @stat(i8* %3, %stat* nonnull %4), !insn.addr !39
  %6 = or i32 %5, %1
  %7 = icmp eq i32 %6, 0
  br i1 %7, label %dec_label_pc_12a7, label %dec_label_pc_12d3, !insn.addr !40

dec_label_pc_12a7:                                ; preds = %dec_label_pc_125b
  %8 = call i32 @getuid(), !insn.addr !41
  %9 = icmp eq i32 %8, 0, !insn.addr !42
  %10 = icmp eq i1 %9, false, !insn.addr !43
  br i1 %10, label %dec_label_pc_12d3, label %dec_label_pc_12b0, !insn.addr !43

dec_label_pc_12b0:                                ; preds = %dec_label_pc_12a7
  %11 = call i32 @chroot(i8* %3), !insn.addr !44
  %12 = call i32 @setuid(i32 ptrtoint (i32* @global_var_3e8 to i32)), !insn.addr !45
  %13 = call i32 @setgid(i32 ptrtoint (i32* @global_var_3e8 to i32)), !insn.addr !46
  br label %dec_label_pc_12d3, !insn.addr !46

dec_label_pc_12d3:                                ; preds = %dec_label_pc_125b, %dec_label_pc_12b0, %dec_label_pc_12a7
  %14 = call i64 @__readfsqword(i64 40), !insn.addr !47
  %15 = icmp eq i64 %2, %14, !insn.addr !47
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !48
  br i1 %15, label %dec_label_pc_12e8, label %dec_label_pc_12e3, !insn.addr !48

dec_label_pc_12e3:                                ; preds = %dec_label_pc_12d3
  call void @__stack_chk_fail(), !insn.addr !49
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !49
  br label %dec_label_pc_12e8, !insn.addr !49

dec_label_pc_12e8:                                ; preds = %dec_label_pc_12e3, %dec_label_pc_12d3
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !50

; uselistorder directives
  uselistorder void ()* @__stack_chk_fail, { 1, 0, 2 }
  uselistorder i32 (i8*)* @chroot, { 1, 0, 2 }
  uselistorder i32 0, { 3, 0, 1, 2 }
  uselistorder label %dec_label_pc_12d3, { 1, 2, 0 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_12ea:
  %0 = trunc i64 %argc to i32, !insn.addr !51
  %1 = icmp slt i32 %0, 2, !insn.addr !52
  br i1 %1, label %dec_label_pc_1318, label %dec_label_pc_1303, !insn.addr !52

dec_label_pc_1303:                                ; preds = %dec_label_pc_12ea
  %2 = ptrtoint i8** %argv to i64, !insn.addr !53
  %3 = add i64 %2, 8, !insn.addr !54
  %4 = inttoptr i64 %3 to i64*, !insn.addr !55
  %5 = load i64, i64* %4, align 8, !insn.addr !55
  %6 = call i64 @function_bad(i64 %5), !insn.addr !56
  br label %dec_label_pc_1327, !insn.addr !57

dec_label_pc_1318:                                ; preds = %dec_label_pc_12ea
  %7 = call i64 @function_bad(i64 ptrtoint ([5 x i8]* @global_var_2004 to i64)), !insn.addr !58
  br label %dec_label_pc_1327, !insn.addr !58

dec_label_pc_1327:                                ; preds = %dec_label_pc_1318, %dec_label_pc_1303
  %8 = call i64 @function_good(i64 ptrtoint ([5 x i8]* @global_var_2004 to i64)), !insn.addr !59
  ret i64 0, !insn.addr !60

; uselistorder directives
  uselistorder i64 0, { 3, 0, 1, 6, 4, 2, 7, 5 }
  uselistorder i64 (i64)* @function_bad, { 1, 0 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_1340:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !61

; uselistorder directives
  uselistorder i32 1, { 1, 7, 4, 3, 8, 5, 2, 0, 9, 6 }
}

declare i32 @chroot(i8*) local_unnamed_addr

declare void @__stack_chk_fail() local_unnamed_addr

declare i32 @getuid() local_unnamed_addr

declare i32 @stat(i8*, %stat*) local_unnamed_addr

declare i32 @setgid(i32) local_unnamed_addr

declare i32 @setuid(i32) local_unnamed_addr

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
!6 = !{i64 4244}
!7 = !{i64 4260}
!8 = !{i64 4276}
!9 = !{i64 4292}
!10 = !{i64 4308}
!11 = !{i64 4324}
!12 = !{i64 4340}
!13 = !{i64 4383}
!14 = !{i64 4389}
!15 = !{i64 4440}
!16 = !{i64 4504}
!17 = !{i64 4516}
!18 = !{i64 4523}
!19 = !{i64 4526}
!20 = !{i64 4537}
!21 = !{i64 4539}
!22 = !{i64 4546}
!23 = !{i64 4551}
!24 = !{i64 4556}
!25 = !{i64 4564}
!26 = !{i64 4568}
!27 = !{i64 4580}
!28 = !{i64 4585}
!29 = !{i64 4607}
!30 = !{i64 4642}
!31 = !{i64 4649}
!32 = !{i64 4671}
!33 = !{i64 4681}
!34 = !{i64 4690}
!35 = !{i64 4692}
!36 = !{i64 4698}
!37 = !{i64 4699}
!38 = !{i64 4721}
!39 = !{i64 4756}
!40 = !{i64 4763}
!41 = !{i64 4775}
!42 = !{i64 4780}
!43 = !{i64 4782}
!44 = !{i64 4794}
!45 = !{i64 4804}
!46 = !{i64 4814}
!47 = !{i64 4824}
!48 = !{i64 4833}
!49 = !{i64 4835}
!50 = !{i64 4841}
!51 = !{i64 4854}
!52 = !{i64 4865}
!53 = !{i64 4867}
!54 = !{i64 4871}
!55 = !{i64 4875}
!56 = !{i64 4881}
!57 = !{i64 4886}
!58 = !{i64 4898}
!59 = !{i64 4913}
!60 = !{i64 4924}
!61 = !{i64 4940}
