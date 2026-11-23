source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

%_IO_FILE = type { i32 }

@global_var_200a = constant [5 x i8] c"fork\00"
@global_var_200f = constant [7 x i8] c"execvp\00"
@global_var_2018 = constant [34 x i8] c"Welcome to the Imagination Shell!\00"
@global_var_203a = constant [3 x i8] c"> \00"
@global_var_203d = constant [25 x i8] c"Error executing command.\00"
@0 = external global i32
@global_var_4010 = global %_IO_FILE* null
@global_var_4018 = local_unnamed_addr global i8 0
@global_var_800 = global i32 16264
@1 = internal constant [2 x i8] c" \00"
@2 = constant i8* getelementptr inbounds ([2 x i8], [2 x i8]* @1, i64 0, i64 0)
@global_var_2008 = constant [2 x i8] c" \00"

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

define void @function_10f0(i64* %d) local_unnamed_addr {
dec_label_pc_10f0:
  call void @__cxa_finalize(i64* %d), !insn.addr !6
  ret void, !insn.addr !6
}

define void @function_1100(i64* %ptr) local_unnamed_addr {
dec_label_pc_1100:
  call void @free(i64* %ptr), !insn.addr !7
  ret void, !insn.addr !7
}

define i32 @function_1110(i8* %s) local_unnamed_addr {
dec_label_pc_1110:
  %0 = call i32 @puts(i8* %s), !insn.addr !8
  ret i32 %0, !insn.addr !8
}

define void @function_1120() local_unnamed_addr {
dec_label_pc_1120:
  call void @__stack_chk_fail(), !insn.addr !9
  ret void, !insn.addr !9
}

define i32 @function_1130(i8* %format, ...) local_unnamed_addr {
dec_label_pc_1130:
  %0 = call i32 (i8*, ...) @printf(i8* %format), !insn.addr !10
  ret i32 %0, !insn.addr !10
}

define i8* @function_1140(i8* %s, i32 %n, %_IO_FILE* %stream) local_unnamed_addr {
dec_label_pc_1140:
  %0 = call i8* @fgets(i8* %s, i32 %n, %_IO_FILE* %stream), !insn.addr !11
  ret i8* %0, !insn.addr !11
}

define i64* @function_1150(i32 %size) local_unnamed_addr {
dec_label_pc_1150:
  %0 = call i64* @malloc(i32 %size), !insn.addr !12
  ret i64* %0, !insn.addr !12
}

define i32 @function_1160(i32 %pid, i32* %stat_loc, i32 %options) local_unnamed_addr {
dec_label_pc_1160:
  %0 = call i32 @waitpid(i32 %pid, i32* %stat_loc, i32 %options), !insn.addr !13
  ret i32 %0, !insn.addr !13
}

define void @function_1170(i8* %s) local_unnamed_addr {
dec_label_pc_1170:
  call void @perror(i8* %s), !insn.addr !14
  ret void, !insn.addr !14
}

define i8* @function_1180(i8* %s, i8* %delim) local_unnamed_addr {
dec_label_pc_1180:
  %0 = call i8* @strtok(i8* %s, i8* %delim), !insn.addr !15
  ret i8* %0, !insn.addr !15
}

define i32 @function_1190(i8* %file, [1 x i8*] %argv) local_unnamed_addr {
dec_label_pc_1190:
  %0 = call i32 @execvp(i8* %file, [1 x i8*] %argv), !insn.addr !16
  ret i32 %0, !insn.addr !16
}

define void @function_11a0(i32 %status) local_unnamed_addr {
dec_label_pc_11a0:
  call void @exit(i32 %status), !insn.addr !17
  ret void, !insn.addr !17
}

define i32 @function_11b0() local_unnamed_addr {
dec_label_pc_11b0:
  %0 = call i32 @fork(), !insn.addr !18
  ret i32 %0, !insn.addr !18
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_11c0:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !19
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !19
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !19
  %3 = call i32 @__libc_start_main(i64 5183, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !19
  %4 = call i64 @__asm_hlt(), !insn.addr !20
  unreachable, !insn.addr !20
}

define i64 @deregister_tm_clones() local_unnamed_addr {
dec_label_pc_11f0:
  ret i64 ptrtoint (%_IO_FILE** @global_var_4010 to i64), !insn.addr !21
}

define i64 @register_tm_clones() local_unnamed_addr {
dec_label_pc_1220:
  ret i64 0, !insn.addr !22
}

define i64 @__do_global_dtors_aux() local_unnamed_addr {
dec_label_pc_1260:
  %0 = alloca i64
  %1 = load i64, i64* %0
  %2 = load i8, i8* @global_var_4018, align 1, !insn.addr !23
  %3 = icmp eq i8 %2, 0, !insn.addr !23
  %4 = icmp eq i1 %3, false, !insn.addr !24
  br i1 %4, label %dec_label_pc_1298, label %dec_label_pc_126d, !insn.addr !24

dec_label_pc_126d:                                ; preds = %dec_label_pc_1260
  %5 = load i64, i64* inttoptr (i64 16376 to i64*), align 8, !insn.addr !25
  %6 = icmp eq i64 %5, 0, !insn.addr !25
  br i1 %6, label %dec_label_pc_1287, label %dec_label_pc_127b, !insn.addr !26

dec_label_pc_127b:                                ; preds = %dec_label_pc_126d
  %7 = load i64, i64* inttoptr (i64 16392 to i64*), align 8, !insn.addr !27
  %8 = inttoptr i64 %7 to i64*, !insn.addr !28
  call void @__cxa_finalize(i64* %8), !insn.addr !28
  br label %dec_label_pc_1287, !insn.addr !28

dec_label_pc_1287:                                ; preds = %dec_label_pc_127b, %dec_label_pc_126d
  %9 = call i64 @deregister_tm_clones(), !insn.addr !29
  store i8 1, i8* @global_var_4018, align 1, !insn.addr !30
  ret i64 %9, !insn.addr !31

dec_label_pc_1298:                                ; preds = %dec_label_pc_1260
  ret i64 %1, !insn.addr !32

; uselistorder directives
  uselistorder i8 0, { 1, 0 }
  uselistorder i8* @global_var_4018, { 1, 0 }
}

define i64 @frame_dummy() local_unnamed_addr {
dec_label_pc_12a0:
  %0 = call i64 @register_tm_clones(), !insn.addr !33
  ret i64 %0, !insn.addr !33
}

define i64 @split_line(i64 %arg1) local_unnamed_addr {
dec_label_pc_12a9:
  %.lcssa.reg2mem = alloca i64, !insn.addr !34
  %stack_var_-24.0.in1.reg2mem = alloca i8*, !insn.addr !34
  %storemerge2.reg2mem = alloca i32, !insn.addr !34
  %.reg2mem = alloca i64, !insn.addr !34
  %0 = call i64* @malloc(i32 ptrtoint (i32* @global_var_800 to i32)), !insn.addr !35
  %1 = ptrtoint i64* %0 to i64, !insn.addr !35
  %2 = inttoptr i64 %arg1 to i8*, !insn.addr !36
  %3 = call i8* @strtok(i8* %2, i8* getelementptr inbounds ([2 x i8], [2 x i8]* @global_var_2008, i64 0, i64 0)), !insn.addr !36
  %4 = icmp eq i8* %3, null, !insn.addr !37
  %5 = icmp eq i1 %4, false, !insn.addr !38
  store i64 0, i64* %.reg2mem, !insn.addr !38
  store i32 0, i32* %storemerge2.reg2mem, !insn.addr !38
  store i8* %3, i8** %stack_var_-24.0.in1.reg2mem, !insn.addr !38
  store i64 0, i64* %.lcssa.reg2mem, !insn.addr !38
  br i1 %5, label %dec_label_pc_12ea, label %dec_label_pc_1328, !insn.addr !38

dec_label_pc_12ea:                                ; preds = %dec_label_pc_12a9, %dec_label_pc_12ea
  %stack_var_-24.0.in1.reload = load i8*, i8** %stack_var_-24.0.in1.reg2mem
  %storemerge2.reload = load i32, i32* %storemerge2.reg2mem
  %.reload = load i64, i64* %.reg2mem
  %stack_var_-24.0 = ptrtoint i8* %stack_var_-24.0.in1.reload to i64
  %6 = add i64 %.reload, %1, !insn.addr !39
  %7 = inttoptr i64 %6 to i64*, !insn.addr !40
  store i64 %stack_var_-24.0, i64* %7, align 8, !insn.addr !40
  %8 = call i8* @strtok(i8* null, i8* getelementptr inbounds ([2 x i8], [2 x i8]* @global_var_2008, i64 0, i64 0)), !insn.addr !41
  %9 = add i32 %storemerge2.reload, 1, !insn.addr !42
  %10 = icmp eq i8* %8, null, !insn.addr !37
  %11 = icmp eq i1 %10, false, !insn.addr !38
  %12 = sext i32 %9 to i64
  %13 = mul i64 %12, 8
  store i64 %13, i64* %.reg2mem, !insn.addr !38
  store i32 %9, i32* %storemerge2.reg2mem, !insn.addr !38
  store i8* %8, i8** %stack_var_-24.0.in1.reg2mem, !insn.addr !38
  store i64 %13, i64* %.lcssa.reg2mem, !insn.addr !38
  br i1 %11, label %dec_label_pc_12ea, label %dec_label_pc_1328, !insn.addr !38

dec_label_pc_1328:                                ; preds = %dec_label_pc_12ea, %dec_label_pc_12a9
  %.lcssa.reload = load i64, i64* %.lcssa.reg2mem
  %14 = add i64 %.lcssa.reload, %1, !insn.addr !43
  %15 = inttoptr i64 %14 to i64*, !insn.addr !44
  store i64 0, i64* %15, align 8, !insn.addr !44
  ret i64 %1, !insn.addr !45

; uselistorder directives
  uselistorder i64 %1, { 2, 0, 1 }
  uselistorder i64* %.reg2mem, { 2, 0, 1 }
  uselistorder i32* %storemerge2.reg2mem, { 2, 0, 1 }
  uselistorder i8** %stack_var_-24.0.in1.reg2mem, { 2, 0, 1 }
  uselistorder i8* null, { 1, 2, 0 }
  uselistorder i8* (i8*, i8*)* @strtok, { 1, 0, 2 }
  uselistorder label %dec_label_pc_12ea, { 1, 0 }
}

define i64 @execute_command(i64 %arg1) local_unnamed_addr {
dec_label_pc_1349:
  %rax.1.reg2mem = alloca i64, !insn.addr !46
  %rax.0.reg2mem = alloca i64, !insn.addr !46
  %stack_var_-24 = alloca i32, align 4
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !47
  %1 = call i32 @fork(), !insn.addr !48
  %2 = icmp eq i32 %1, -1, !insn.addr !49
  %3 = icmp eq i1 %2, false, !insn.addr !50
  br i1 %3, label %dec_label_pc_138c, label %dec_label_pc_1376, !insn.addr !50

dec_label_pc_1376:                                ; preds = %dec_label_pc_1349
  call void @perror(i8* getelementptr inbounds ([5 x i8], [5 x i8]* @global_var_200a, i64 0, i64 0)), !insn.addr !51
  store i64 1, i64* %rax.0.reg2mem, !insn.addr !52
  br label %dec_label_pc_13f1, !insn.addr !52

dec_label_pc_138c:                                ; preds = %dec_label_pc_1349
  %4 = icmp eq i32 %1, 0, !insn.addr !53
  %5 = icmp eq i1 %4, false, !insn.addr !54
  br i1 %5, label %dec_label_pc_13c1, label %dec_label_pc_1392, !insn.addr !54

dec_label_pc_1392:                                ; preds = %dec_label_pc_138c
  %6 = inttoptr i64 %arg1 to i8*, !insn.addr !55
  %7 = insertvalue [1 x i8*] undef, i8* %6, 0, !insn.addr !55
  %8 = call i32 @execvp(i8* %6, [1 x i8*] %7), !insn.addr !55
  call void @perror(i8* getelementptr inbounds ([7 x i8], [7 x i8]* @global_var_200f, i64 0, i64 0)), !insn.addr !56
  call void @exit(i32 1), !insn.addr !57
  unreachable, !insn.addr !57

dec_label_pc_13c1:                                ; preds = %dec_label_pc_138c
  %9 = call i32 @waitpid(i32 %1, i32* nonnull %stack_var_-24, i32 0), !insn.addr !58
  %10 = load i32, i32* %stack_var_-24, align 4, !insn.addr !59
  %11 = urem i32 %10, 128, !insn.addr !60
  %12 = icmp eq i32 %11, 0, !insn.addr !61
  %13 = icmp eq i1 %12, false, !insn.addr !62
  store i64 1, i64* %rax.0.reg2mem, !insn.addr !62
  br i1 %13, label %dec_label_pc_13f1, label %dec_label_pc_13e1, !insn.addr !62

dec_label_pc_13e1:                                ; preds = %dec_label_pc_13c1
  %14 = udiv i32 %10, 256
  %15 = urem i32 %14, 256
  %16 = zext i32 %15 to i64, !insn.addr !63
  store i64 %16, i64* %rax.0.reg2mem, !insn.addr !64
  br label %dec_label_pc_13f1, !insn.addr !64

dec_label_pc_13f1:                                ; preds = %dec_label_pc_13c1, %dec_label_pc_13e1, %dec_label_pc_1376
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  %17 = call i64 @__readfsqword(i64 40), !insn.addr !65
  %18 = icmp eq i64 %0, %17, !insn.addr !65
  store i64 %rax.0.reload, i64* %rax.1.reg2mem, !insn.addr !66
  br i1 %18, label %dec_label_pc_1405, label %dec_label_pc_1400, !insn.addr !66

dec_label_pc_1400:                                ; preds = %dec_label_pc_13f1
  call void @__stack_chk_fail(), !insn.addr !67
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.1.reg2mem, !insn.addr !67
  br label %dec_label_pc_1405, !insn.addr !67

dec_label_pc_1405:                                ; preds = %dec_label_pc_1400, %dec_label_pc_13f1
  %rax.1.reload = load i64, i64* %rax.1.reg2mem
  ret i64 %rax.1.reload, !insn.addr !68

; uselistorder directives
  uselistorder i8* %6, { 1, 0 }
  uselistorder i64* %rax.0.reg2mem, { 0, 3, 1, 2 }
  uselistorder void (i8*)* @perror, { 1, 0, 2 }
  uselistorder i1 false, { 1, 2, 3, 4, 0, 5 }
  uselistorder label %dec_label_pc_13f1, { 1, 0, 2 }
}

define i64 @read_line() local_unnamed_addr {
dec_label_pc_1407:
  %0 = call i64* @malloc(i32 256), !insn.addr !69
  %1 = ptrtoint i64* %0 to i64, !insn.addr !69
  %2 = load %_IO_FILE*, %_IO_FILE** @global_var_4010, align 8, !insn.addr !70
  %3 = bitcast i64* %0 to i8*, !insn.addr !71
  %4 = call i8* @fgets(i8* %3, i32 256, %_IO_FILE* %2), !insn.addr !71
  ret i64 %1, !insn.addr !72

; uselistorder directives
  uselistorder %_IO_FILE** @global_var_4010, { 1, 0 }
  uselistorder i64* (i32)* @malloc, { 1, 0, 2 }
  uselistorder i32 256, { 2, 3, 1, 0 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_143f:
  %0 = call i32 @puts(i8* getelementptr inbounds ([34 x i8], [34 x i8]* @global_var_2018, i64 0, i64 0)), !insn.addr !73
  br label %dec_label_pc_145a, !insn.addr !73

dec_label_pc_145a:                                ; preds = %dec_label_pc_14b0, %dec_label_pc_143f
  %1 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([3 x i8], [3 x i8]* @global_var_203a, i64 0, i64 0)), !insn.addr !74
  %2 = call i64 @read_line(), !insn.addr !75
  %3 = call i64 @split_line(i64 %2), !insn.addr !76
  %4 = call i64 @execute_command(i64 %3), !insn.addr !77
  %5 = trunc i64 %4 to i32, !insn.addr !78
  %6 = icmp eq i32 %5, 0, !insn.addr !79
  br i1 %6, label %dec_label_pc_14b0, label %dec_label_pc_14a1, !insn.addr !80

dec_label_pc_14a1:                                ; preds = %dec_label_pc_145a
  %7 = call i32 @puts(i8* getelementptr inbounds ([25 x i8], [25 x i8]* @global_var_203d, i64 0, i64 0)), !insn.addr !81
  br label %dec_label_pc_14b0, !insn.addr !81

dec_label_pc_14b0:                                ; preds = %dec_label_pc_14a1, %dec_label_pc_145a
  %8 = inttoptr i64 %3 to i64*, !insn.addr !82
  call void @free(i64* %8), !insn.addr !82
  br label %dec_label_pc_145a, !insn.addr !83

; uselistorder directives
  uselistorder i32 0, { 2, 3, 1, 4, 0 }
  uselistorder i32 (i8*)* @puts, { 1, 0, 2 }
  uselistorder i64 0, { 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 0, 1, 3, 4, 19, 5, 2, 20, 6, 7 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_14c0:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !84

; uselistorder directives
  uselistorder i32 1, { 1, 9, 10, 3, 2, 12, 7, 6, 5, 4, 0, 11, 8 }
}

declare void @free(i64*) local_unnamed_addr

declare i32 @puts(i8*) local_unnamed_addr

declare void @__stack_chk_fail() local_unnamed_addr

declare i32 @printf(i8*, ...) local_unnamed_addr

declare i8* @fgets(i8*, i32, %_IO_FILE*) local_unnamed_addr

declare i64* @malloc(i32) local_unnamed_addr

declare i32 @waitpid(i32, i32*, i32) local_unnamed_addr

declare void @perror(i8*) local_unnamed_addr

declare i8* @strtok(i8*, i8*) local_unnamed_addr

declare i32 @execvp(i8*, [1 x i8*]) local_unnamed_addr

declare void @exit(i32) local_unnamed_addr

declare i32 @fork() local_unnamed_addr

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
!6 = !{i64 4340}
!7 = !{i64 4356}
!8 = !{i64 4372}
!9 = !{i64 4388}
!10 = !{i64 4404}
!11 = !{i64 4420}
!12 = !{i64 4436}
!13 = !{i64 4452}
!14 = !{i64 4468}
!15 = !{i64 4484}
!16 = !{i64 4500}
!17 = !{i64 4516}
!18 = !{i64 4532}
!19 = !{i64 4575}
!20 = !{i64 4581}
!21 = !{i64 4632}
!22 = !{i64 4696}
!23 = !{i64 4708}
!24 = !{i64 4715}
!25 = !{i64 4718}
!26 = !{i64 4729}
!27 = !{i64 4731}
!28 = !{i64 4738}
!29 = !{i64 4743}
!30 = !{i64 4748}
!31 = !{i64 4756}
!32 = !{i64 4760}
!33 = !{i64 4772}
!34 = !{i64 4777}
!35 = !{i64 4798}
!36 = !{i64 4824}
!37 = !{i64 4897}
!38 = !{i64 4902}
!39 = !{i64 4859}
!40 = !{i64 4866}
!41 = !{i64 4884}
!42 = !{i64 4893}
!43 = !{i64 4921}
!44 = !{i64 4924}
!45 = !{i64 4936}
!46 = !{i64 4937}
!47 = !{i64 4953}
!48 = !{i64 4968}
!49 = !{i64 4976}
!50 = !{i64 4980}
!51 = !{i64 4992}
!52 = !{i64 5002}
!53 = !{i64 5004}
!54 = !{i64 5008}
!55 = !{i64 5027}
!56 = !{i64 5042}
!57 = !{i64 5052}
!58 = !{i64 5074}
!59 = !{i64 5079}
!60 = !{i64 5082}
!61 = !{i64 5085}
!62 = !{i64 5087}
!63 = !{i64 5095}
!64 = !{i64 5098}
!65 = !{i64 5109}
!66 = !{i64 5118}
!67 = !{i64 5120}
!68 = !{i64 5126}
!69 = !{i64 5144}
!70 = !{i64 5153}
!71 = !{i64 5172}
!72 = !{i64 5182}
!73 = !{i64 5205}
!74 = !{i64 5225}
!75 = !{i64 5235}
!76 = !{i64 5251}
!77 = !{i64 5267}
!78 = !{i64 5272}
!79 = !{i64 5275}
!80 = !{i64 5279}
!81 = !{i64 5291}
!82 = !{i64 5303}
!83 = !{i64 5308}
!84 = !{i64 5324}
