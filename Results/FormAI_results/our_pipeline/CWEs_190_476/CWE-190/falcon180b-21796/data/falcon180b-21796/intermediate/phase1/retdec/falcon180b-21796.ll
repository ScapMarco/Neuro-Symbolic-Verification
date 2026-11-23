source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

%_IO_FILE = type { i32 }

@global_var_2008 = constant [31 x i8] c"Enter the title of the ebook: \00"
@global_var_2027 = constant [3 x i8] c"%s\00"
@global_var_2030 = constant [32 x i8] c"Enter the author of the ebook: \00"
@global_var_2050 = constant [28 x i8] c"Enter the number of pages: \00"
@global_var_206c = constant [3 x i8] c"%d\00"
@global_var_2070 = constant [49 x i8] c"Error: could not allocate memory for ebook text.\00"
@global_var_20a1 = constant [22 x i8] c"Enter the ebook text:\00"
@global_var_20b7 = constant [17 x i8] c"Reading ebook...\00"
@global_var_20c8 = constant [10 x i8] c"Page %d:\0A\00"
@0 = external global i32
@global_var_4010 = global %_IO_FILE* null
@global_var_4018 = local_unnamed_addr global i8 0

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

define void @function_10e0() local_unnamed_addr {
dec_label_pc_10e0:
  call void @__stack_chk_fail(), !insn.addr !9
  ret void, !insn.addr !9
}

define i32 @function_10f0(i8* %format, ...) local_unnamed_addr {
dec_label_pc_10f0:
  %0 = call i32 (i8*, ...) @printf(i8* %format), !insn.addr !10
  ret i32 %0, !insn.addr !10
}

define i8* @function_1100(i8* %s, i32 %n, %_IO_FILE* %stream) local_unnamed_addr {
dec_label_pc_1100:
  %0 = call i8* @fgets(i8* %s, i32 %n, %_IO_FILE* %stream), !insn.addr !11
  ret i8* %0, !insn.addr !11
}

define i64* @function_1110(i32 %size) local_unnamed_addr {
dec_label_pc_1110:
  %0 = call i64* @malloc(i32 %size), !insn.addr !12
  ret i64* %0, !insn.addr !12
}

define i32 @function_1120(i8* %format, ...) local_unnamed_addr {
dec_label_pc_1120:
  %0 = call i32 (i8*, ...) @scanf(i8* %format), !insn.addr !13
  ret i32 %0, !insn.addr !13
}

define void @function_1130(i32 %status) local_unnamed_addr {
dec_label_pc_1130:
  call void @exit(i32 %status), !insn.addr !14
  ret void, !insn.addr !14
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_1140:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !15
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !15
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !15
  %3 = call i32 @__libc_start_main(i64 4649, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !15
  %4 = call i64 @__asm_hlt(), !insn.addr !16
  unreachable, !insn.addr !16
}

define i64 @deregister_tm_clones() local_unnamed_addr {
dec_label_pc_1170:
  ret i64 ptrtoint (%_IO_FILE** @global_var_4010 to i64), !insn.addr !17
}

define i64 @register_tm_clones() local_unnamed_addr {
dec_label_pc_11a0:
  ret i64 0, !insn.addr !18
}

define i64 @__do_global_dtors_aux() local_unnamed_addr {
dec_label_pc_11e0:
  %0 = alloca i64
  %1 = load i64, i64* %0
  %2 = load i8, i8* @global_var_4018, align 1, !insn.addr !19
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
  store i8 1, i8* @global_var_4018, align 1, !insn.addr !26
  ret i64 %9, !insn.addr !27

dec_label_pc_1218:                                ; preds = %dec_label_pc_11e0
  ret i64 %1, !insn.addr !28

; uselistorder directives
  uselistorder i8 0, { 1, 0 }
  uselistorder i8* @global_var_4018, { 1, 0 }
}

define i64 @frame_dummy() local_unnamed_addr {
dec_label_pc_1220:
  %0 = call i64 @register_tm_clones(), !insn.addr !29
  ret i64 %0, !insn.addr !29
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_1229:
  %rax.0.reg2mem = alloca i64, !insn.addr !30
  %storemerge2.reg2mem = alloca i32, !insn.addr !30
  %storemerge13.reg2mem = alloca i32, !insn.addr !30
  %stack_var_-40 = alloca i64, align 8
  %stack_var_-120 = alloca i64, align 8
  %stack_var_-200 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !31
  %1 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([31 x i8], [31 x i8]* @global_var_2008, i64 0, i64 0)), !insn.addr !32
  %2 = call i32 (i8*, ...) @scanf(i8* getelementptr inbounds ([3 x i8], [3 x i8]* @global_var_2027, i64 0, i64 0), i64* nonnull %stack_var_-200), !insn.addr !33
  %3 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([32 x i8], [32 x i8]* @global_var_2030, i64 0, i64 0)), !insn.addr !34
  %4 = call i32 (i8*, ...) @scanf(i8* getelementptr inbounds ([3 x i8], [3 x i8]* @global_var_2027, i64 0, i64 0), i64* nonnull %stack_var_-120), !insn.addr !35
  %5 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([28 x i8], [28 x i8]* @global_var_2050, i64 0, i64 0)), !insn.addr !36
  %6 = call i32 (i8*, ...) @scanf(i8* getelementptr inbounds ([3 x i8], [3 x i8]* @global_var_206c, i64 0, i64 0), i64* nonnull %stack_var_-40), !insn.addr !37
  %7 = load i64, i64* %stack_var_-40, align 8, !insn.addr !38
  %8 = trunc i64 %7 to i32, !insn.addr !39
  %9 = mul i32 %8, 80, !insn.addr !40
  %10 = call i64* @malloc(i32 %9), !insn.addr !41
  %11 = icmp eq i64* %10, null, !insn.addr !42
  %12 = icmp eq i1 %11, false, !insn.addr !43
  br i1 %12, label %dec_label_pc_1324, label %dec_label_pc_130b, !insn.addr !43

dec_label_pc_130b:                                ; preds = %dec_label_pc_1229
  %13 = call i32 @puts(i8* getelementptr inbounds ([49 x i8], [49 x i8]* @global_var_2070, i64 0, i64 0)), !insn.addr !44
  call void @exit(i32 1), !insn.addr !45
  unreachable, !insn.addr !45

dec_label_pc_1324:                                ; preds = %dec_label_pc_1229
  %14 = ptrtoint i64* %10 to i64, !insn.addr !41
  %15 = call i32 @puts(i8* getelementptr inbounds ([22 x i8], [22 x i8]* @global_var_20a1, i64 0, i64 0)), !insn.addr !46
  %16 = load i64, i64* %stack_var_-40, align 8, !insn.addr !47
  %17 = and i64 %16, 4294967295, !insn.addr !47
  %18 = icmp eq i64 %17, 0, !insn.addr !48
  store i32 0, i32* %storemerge13.reg2mem, !insn.addr !48
  br i1 %18, label %dec_label_pc_1381, label %dec_label_pc_133f, !insn.addr !48

dec_label_pc_133f:                                ; preds = %dec_label_pc_1324, %dec_label_pc_133f
  %storemerge13.reload = load i32, i32* %storemerge13.reg2mem
  %19 = load %_IO_FILE*, %_IO_FILE** @global_var_4010, align 8, !insn.addr !49
  %20 = mul i32 %storemerge13.reload, 80, !insn.addr !50
  %21 = sext i32 %20 to i64, !insn.addr !51
  %22 = add i64 %21, %14, !insn.addr !52
  %23 = inttoptr i64 %22 to i8*, !insn.addr !53
  %24 = call i8* @fgets(i8* %23, i32 80, %_IO_FILE* %19), !insn.addr !53
  %25 = add i32 %storemerge13.reload, 1, !insn.addr !54
  %26 = load i64, i64* %stack_var_-40, align 8, !insn.addr !47
  %27 = and i64 %26, 4294967295, !insn.addr !47
  %28 = sext i32 %25 to i64, !insn.addr !48
  %29 = icmp sgt i64 %27, %28, !insn.addr !48
  store i32 %25, i32* %storemerge13.reg2mem, !insn.addr !48
  br i1 %29, label %dec_label_pc_133f, label %dec_label_pc_1381, !insn.addr !48

dec_label_pc_1381:                                ; preds = %dec_label_pc_133f, %dec_label_pc_1324
  %30 = call i32 @puts(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @global_var_20b7, i64 0, i64 0)), !insn.addr !55
  %31 = load i64, i64* %stack_var_-40, align 8, !insn.addr !56
  %32 = and i64 %31, 4294967295, !insn.addr !56
  %33 = icmp eq i64 %32, 0, !insn.addr !57
  store i32 0, i32* %storemerge2.reg2mem, !insn.addr !57
  br i1 %33, label %dec_label_pc_13ee, label %dec_label_pc_139c, !insn.addr !57

dec_label_pc_139c:                                ; preds = %dec_label_pc_1381, %dec_label_pc_139c
  %storemerge2.reload = load i32, i32* %storemerge2.reg2mem
  %34 = add i32 %storemerge2.reload, 1, !insn.addr !58
  %35 = zext i32 %34 to i64, !insn.addr !59
  %36 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([10 x i8], [10 x i8]* @global_var_20c8, i64 0, i64 0), i64 %35), !insn.addr !60
  %37 = mul i32 %storemerge2.reload, 80, !insn.addr !61
  %38 = sext i32 %37 to i64, !insn.addr !62
  %39 = add i64 %38, %14, !insn.addr !63
  %40 = inttoptr i64 %39 to i8*, !insn.addr !64
  %41 = call i32 @puts(i8* %40), !insn.addr !64
  %42 = load i64, i64* %stack_var_-40, align 8, !insn.addr !56
  %43 = and i64 %42, 4294967295, !insn.addr !56
  %44 = sext i32 %34 to i64, !insn.addr !57
  %45 = icmp sgt i64 %43, %44, !insn.addr !57
  store i32 %34, i32* %storemerge2.reg2mem, !insn.addr !57
  br i1 %45, label %dec_label_pc_139c, label %dec_label_pc_13ee, !insn.addr !57

dec_label_pc_13ee:                                ; preds = %dec_label_pc_139c, %dec_label_pc_1381
  call void @free(i64* %10), !insn.addr !65
  %46 = call i64 @__readfsqword(i64 40), !insn.addr !66
  %47 = icmp eq i64 %0, %46, !insn.addr !66
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !67
  br i1 %47, label %dec_label_pc_1413, label %dec_label_pc_140e, !insn.addr !67

dec_label_pc_140e:                                ; preds = %dec_label_pc_13ee
  call void @__stack_chk_fail(), !insn.addr !68
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !68
  br label %dec_label_pc_1413, !insn.addr !68

dec_label_pc_1413:                                ; preds = %dec_label_pc_140e, %dec_label_pc_13ee
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !69

; uselistorder directives
  uselistorder i32 %storemerge2.reload, { 1, 0 }
  uselistorder i32 %storemerge13.reload, { 1, 0 }
  uselistorder i64* %10, { 0, 2, 1 }
  uselistorder i64* %stack_var_-40, { 3, 1, 4, 0, 5, 2 }
  uselistorder i32* %storemerge13.reg2mem, { 2, 0, 1 }
  uselistorder i32* %storemerge2.reg2mem, { 2, 0, 1 }
  uselistorder %_IO_FILE** @global_var_4010, { 1, 0 }
  uselistorder i64 4294967295, { 2, 1, 3, 0 }
  uselistorder i32 (i8*)* @puts, { 3, 2, 1, 0, 4 }
  uselistorder i32 80, { 2, 3, 1, 0 }
  uselistorder i32 (i8*, ...)* @scanf, { 2, 1, 0, 3 }
  uselistorder i32 (i8*, ...)* @printf, { 3, 2, 1, 0, 4 }
  uselistorder i64 0, { 0, 5, 6, 3, 7, 8, 4, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 2, 1, 24 }
  uselistorder label %dec_label_pc_139c, { 1, 0 }
  uselistorder label %dec_label_pc_133f, { 1, 0 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_1418:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !70

; uselistorder directives
  uselistorder i32 1, { 1, 11, 12, 6, 9, 8, 7, 4, 3, 2, 0, 10, 5 }
}

declare void @free(i64*) local_unnamed_addr

declare i32 @puts(i8*) local_unnamed_addr

declare void @__stack_chk_fail() local_unnamed_addr

declare i32 @printf(i8*, ...) local_unnamed_addr

declare i8* @fgets(i8*, i32, %_IO_FILE*) local_unnamed_addr

declare i64* @malloc(i32) local_unnamed_addr

declare i32 @scanf(i8*, ...) local_unnamed_addr

declare void @exit(i32) local_unnamed_addr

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
!31 = !{i64 4664}
!32 = !{i64 4694}
!33 = !{i64 4724}
!34 = !{i64 4744}
!35 = !{i64 4778}
!36 = !{i64 4798}
!37 = !{i64 4834}
!38 = !{i64 4839}
!39 = !{i64 4842}
!40 = !{i64 4849}
!41 = !{i64 4857}
!42 = !{i64 4870}
!43 = !{i64 4873}
!44 = !{i64 4885}
!45 = !{i64 4895}
!46 = !{i64 4910}
!47 = !{i64 4982}
!48 = !{i64 4991}
!49 = !{i64 4927}
!50 = !{i64 4951}
!51 = !{i64 4954}
!52 = !{i64 4956}
!53 = !{i64 4970}
!54 = !{i64 4975}
!55 = !{i64 5003}
!56 = !{i64 5091}
!57 = !{i64 5100}
!58 = !{i64 5026}
!59 = !{i64 5029}
!60 = !{i64 5046}
!61 = !{i64 5068}
!62 = !{i64 5071}
!63 = !{i64 5073}
!64 = !{i64 5079}
!65 = !{i64 5109}
!66 = !{i64 5123}
!67 = !{i64 5132}
!68 = !{i64 5134}
!69 = !{i64 5140}
!70 = !{i64 5156}
