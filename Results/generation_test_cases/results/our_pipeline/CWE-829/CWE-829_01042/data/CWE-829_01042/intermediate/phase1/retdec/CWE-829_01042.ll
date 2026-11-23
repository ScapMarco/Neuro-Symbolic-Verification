source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

%_IO_FILE = type { i32 }

@global_var_2004 = constant [8 x i8] c"/tmp/%s\00"
@global_var_200c = constant [27 x i8] c"Error loading library: %s\0A\00"
@global_var_2027 = constant [11 x i8] c"libsafe.so\00"
@0 = external global i32
@global_var_4028 = local_unnamed_addr global i8 0
@global_var_4020 = local_unnamed_addr global %_IO_FILE* null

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

define i8* @function_10c0() local_unnamed_addr {
dec_label_pc_10c0:
  %0 = call i8* @dlerror(), !insn.addr !7
  ret i8* %0, !insn.addr !7
}

define i32 @function_10d0(i8* %s) local_unnamed_addr {
dec_label_pc_10d0:
  %0 = call i32 @strlen(i8* %s), !insn.addr !8
  ret i32 %0, !insn.addr !8
}

define void @function_10e0() local_unnamed_addr {
dec_label_pc_10e0:
  call void @__stack_chk_fail(), !insn.addr !9
  ret void, !insn.addr !9
}

define i32 @function_10f0(i8* %s, i32 %maxlen, i8* %format, ...) local_unnamed_addr {
dec_label_pc_10f0:
  %0 = call i32 (i8*, i32, i8*, ...) @snprintf(i8* %s, i32 %maxlen, i8* %format), !insn.addr !10
  ret i32 %0, !insn.addr !10
}

define i8* @function_1100(i8* %dest, i8* %src, i32 %n) local_unnamed_addr {
dec_label_pc_1100:
  %0 = call i8* @strncat(i8* %dest, i8* %src, i32 %n), !insn.addr !11
  ret i8* %0, !insn.addr !11
}

define i64* @function_1110(i8* %file, i32 %mode) local_unnamed_addr {
dec_label_pc_1110:
  %0 = call i64* @dlopen(i8* %file, i32 %mode), !insn.addr !12
  ret i64* %0, !insn.addr !12
}

define i32 @function_1120(%_IO_FILE* %stream, i8* %format, ...) local_unnamed_addr {
dec_label_pc_1120:
  %0 = call i32 (%_IO_FILE*, i8*, ...) @fprintf(%_IO_FILE* %stream, i8* %format), !insn.addr !13
  ret i32 %0, !insn.addr !13
}

define i32 @function_1130(i64* %handle) local_unnamed_addr {
dec_label_pc_1130:
  %0 = call i32 @dlclose(i64* %handle), !insn.addr !14
  ret i32 %0, !insn.addr !14
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_1140:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !15
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !15
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !15
  %3 = call i32 @__libc_start_main(i64 5358, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !15
  %4 = call i64 @__asm_hlt(), !insn.addr !16
  unreachable, !insn.addr !16
}

define i64 @deregister_tm_clones() local_unnamed_addr {
dec_label_pc_1170:
  ret i64 16400, !insn.addr !17
}

define i64 @register_tm_clones() local_unnamed_addr {
dec_label_pc_11a0:
  ret i64 0, !insn.addr !18
}

define i64 @__do_global_dtors_aux() local_unnamed_addr {
dec_label_pc_11e0:
  %0 = alloca i64
  %1 = load i64, i64* %0
  %2 = load i8, i8* @global_var_4028, align 1, !insn.addr !19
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
  store i8 1, i8* @global_var_4028, align 1, !insn.addr !26
  ret i64 %9, !insn.addr !27

dec_label_pc_1218:                                ; preds = %dec_label_pc_11e0
  ret i64 %1, !insn.addr !28

; uselistorder directives
  uselistorder i8 0, { 1, 0 }
  uselistorder i8* @global_var_4028, { 1, 0 }
}

define i64 @frame_dummy() local_unnamed_addr {
dec_label_pc_1220:
  %0 = call i64 @register_tm_clones(), !insn.addr !29
  ret i64 %0, !insn.addr !29
}

define i64 @function_bad(i64 %arg1) local_unnamed_addr {
dec_label_pc_1229:
  %rax.0.reg2mem = alloca i64, !insn.addr !30
  %stack_var_-280 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !31
  %1 = bitcast i64* %stack_var_-280 to i8*, !insn.addr !32
  %2 = inttoptr i64 %arg1 to i8*, !insn.addr !32
  %3 = call i32 (i8*, i32, i8*, ...) @snprintf(i8* nonnull %1, i32 256, i8* getelementptr inbounds ([8 x i8], [8 x i8]* @global_var_2004, i64 0, i64 0), i8* %2), !insn.addr !32
  %4 = call i64* @dlopen(i8* nonnull %1, i32 1), !insn.addr !33
  %5 = icmp eq i64* %4, null, !insn.addr !34
  %6 = icmp eq i1 %5, false, !insn.addr !35
  br i1 %6, label %dec_label_pc_12c5, label %dec_label_pc_129d, !insn.addr !35

dec_label_pc_129d:                                ; preds = %dec_label_pc_1229
  %7 = call i8* @dlerror(), !insn.addr !36
  %8 = load %_IO_FILE*, %_IO_FILE** @global_var_4020, align 8, !insn.addr !37
  %9 = call i32 (%_IO_FILE*, i8*, ...) @fprintf(%_IO_FILE* %8, i8* getelementptr inbounds ([27 x i8], [27 x i8]* @global_var_200c, i64 0, i64 0), i8* %7), !insn.addr !38
  br label %dec_label_pc_12d4, !insn.addr !39

dec_label_pc_12c5:                                ; preds = %dec_label_pc_1229
  %10 = call i32 @dlclose(i64* %4), !insn.addr !40
  br label %dec_label_pc_12d4, !insn.addr !40

dec_label_pc_12d4:                                ; preds = %dec_label_pc_12c5, %dec_label_pc_129d
  %11 = call i64 @__readfsqword(i64 40), !insn.addr !41
  %12 = icmp eq i64 %0, %11, !insn.addr !41
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !42
  br i1 %12, label %dec_label_pc_12e8, label %dec_label_pc_12e3, !insn.addr !42

dec_label_pc_12e3:                                ; preds = %dec_label_pc_12d4
  call void @__stack_chk_fail(), !insn.addr !43
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !43
  br label %dec_label_pc_12e8, !insn.addr !43

dec_label_pc_12e8:                                ; preds = %dec_label_pc_12e3, %dec_label_pc_12d4
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !44
}

define i64 @function_good(i64 %arg1) local_unnamed_addr {
dec_label_pc_12ea:
  %rax.0.reg2mem = alloca i64, !insn.addr !45
  %stack_var_-280 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !46
  store i64 7091318039310988591, i64* %stack_var_-280, align 8, !insn.addr !47
  %1 = bitcast i64* %stack_var_-280 to i8*, !insn.addr !48
  %2 = call i32 @strlen(i8* nonnull %1), !insn.addr !48
  %3 = sub i32 255, %2, !insn.addr !49
  %4 = inttoptr i64 %arg1 to i8*, !insn.addr !50
  %5 = call i8* @strncat(i8* nonnull %1, i8* %4, i32 %3), !insn.addr !50
  %6 = call i64* @dlopen(i8* nonnull %1, i32 1), !insn.addr !51
  %7 = icmp eq i64* %6, null, !insn.addr !52
  %8 = icmp eq i1 %7, false, !insn.addr !53
  br i1 %8, label %dec_label_pc_14c9, label %dec_label_pc_14a1, !insn.addr !53

dec_label_pc_14a1:                                ; preds = %dec_label_pc_12ea
  %9 = call i8* @dlerror(), !insn.addr !54
  %10 = load %_IO_FILE*, %_IO_FILE** @global_var_4020, align 8, !insn.addr !55
  %11 = call i32 (%_IO_FILE*, i8*, ...) @fprintf(%_IO_FILE* %10, i8* getelementptr inbounds ([27 x i8], [27 x i8]* @global_var_200c, i64 0, i64 0), i8* %9), !insn.addr !56
  br label %dec_label_pc_14d8, !insn.addr !57

dec_label_pc_14c9:                                ; preds = %dec_label_pc_12ea
  %12 = call i32 @dlclose(i64* %6), !insn.addr !58
  br label %dec_label_pc_14d8, !insn.addr !58

dec_label_pc_14d8:                                ; preds = %dec_label_pc_14c9, %dec_label_pc_14a1
  %13 = call i64 @__readfsqword(i64 40), !insn.addr !59
  %14 = icmp eq i64 %0, %13, !insn.addr !59
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !60
  br i1 %14, label %dec_label_pc_14ec, label %dec_label_pc_14e7, !insn.addr !60

dec_label_pc_14e7:                                ; preds = %dec_label_pc_14d8
  call void @__stack_chk_fail(), !insn.addr !61
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !61
  br label %dec_label_pc_14ec, !insn.addr !61

dec_label_pc_14ec:                                ; preds = %dec_label_pc_14e7, %dec_label_pc_14d8
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !62

; uselistorder directives
  uselistorder void ()* @__stack_chk_fail, { 1, 0, 2 }
  uselistorder i32 (i64*)* @dlclose, { 1, 0, 2 }
  uselistorder %_IO_FILE** @global_var_4020, { 1, 0 }
  uselistorder i8* ()* @dlerror, { 1, 0, 2 }
  uselistorder i64* (i8*, i32)* @dlopen, { 1, 0, 2 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_14ee:
  %storemerge.reg2mem = alloca i64, !insn.addr !63
  %0 = trunc i64 %argc to i32, !insn.addr !64
  %1 = icmp sgt i32 %0, 1, !insn.addr !65
  store i64 1, i64* %storemerge.reg2mem, !insn.addr !65
  br i1 %1, label %dec_label_pc_150e, label %dec_label_pc_1535, !insn.addr !65

dec_label_pc_150e:                                ; preds = %dec_label_pc_14ee
  %2 = ptrtoint i8** %argv to i64, !insn.addr !66
  %3 = add i64 %2, 8, !insn.addr !67
  %4 = inttoptr i64 %3 to i64*, !insn.addr !68
  %5 = load i64, i64* %4, align 8, !insn.addr !68
  %6 = call i64 @function_bad(i64 %5), !insn.addr !69
  %7 = call i64 @function_good(i64 ptrtoint ([11 x i8]* @global_var_2027 to i64)), !insn.addr !70
  store i64 0, i64* %storemerge.reg2mem, !insn.addr !71
  br label %dec_label_pc_1535, !insn.addr !71

dec_label_pc_1535:                                ; preds = %dec_label_pc_14ee, %dec_label_pc_150e
  %storemerge.reload = load i64, i64* %storemerge.reg2mem
  ret i64 %storemerge.reload, !insn.addr !72

; uselistorder directives
  uselistorder i64* %storemerge.reg2mem, { 0, 2, 1 }
  uselistorder i64 0, { 0, 1, 2, 5, 6, 7, 8, 9, 4, 3, 10 }
  uselistorder label %dec_label_pc_1535, { 1, 0 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_1538:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !73

; uselistorder directives
  uselistorder i32 1, { 1, 8, 2, 6, 9, 3, 7, 10, 4, 0, 11, 5 }
}

declare i8* @dlerror() local_unnamed_addr

declare i32 @strlen(i8*) local_unnamed_addr

declare void @__stack_chk_fail() local_unnamed_addr

declare i32 @snprintf(i8*, i32, i8*, ...) local_unnamed_addr

declare i8* @strncat(i8*, i8*, i32) local_unnamed_addr

declare i64* @dlopen(i8*, i32) local_unnamed_addr

declare i32 @fprintf(%_IO_FILE*, i8*, ...) local_unnamed_addr

declare i32 @dlclose(i64*) local_unnamed_addr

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
!32 = !{i64 4723}
!33 = !{i64 4743}
!34 = !{i64 4755}
!35 = !{i64 4763}
!36 = !{i64 4765}
!37 = !{i64 4773}
!38 = !{i64 4798}
!39 = !{i64 4803}
!40 = !{i64 4815}
!41 = !{i64 4824}
!42 = !{i64 4833}
!43 = !{i64 4835}
!44 = !{i64 4841}
!45 = !{i64 4842}
!46 = !{i64 4864}
!47 = !{i64 4894}
!48 = !{i64 5206}
!49 = !{i64 5216}
!50 = !{i64 5239}
!51 = !{i64 5259}
!52 = !{i64 5271}
!53 = !{i64 5279}
!54 = !{i64 5281}
!55 = !{i64 5289}
!56 = !{i64 5314}
!57 = !{i64 5319}
!58 = !{i64 5331}
!59 = !{i64 5340}
!60 = !{i64 5349}
!61 = !{i64 5351}
!62 = !{i64 5357}
!63 = !{i64 5358}
!64 = !{i64 5370}
!65 = !{i64 5381}
!66 = !{i64 5390}
!67 = !{i64 5394}
!68 = !{i64 5398}
!69 = !{i64 5404}
!70 = !{i64 5419}
!71 = !{i64 5424}
!72 = !{i64 5430}
!73 = !{i64 5444}
