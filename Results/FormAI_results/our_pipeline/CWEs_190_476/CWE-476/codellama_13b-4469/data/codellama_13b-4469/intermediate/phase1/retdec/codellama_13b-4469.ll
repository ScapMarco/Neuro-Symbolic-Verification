source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

%_IO_FILE = type { i32 }

@global_var_2004 = constant [22 x i8] c"Enter the plaintext: \00"
@global_var_201a = constant [20 x i8] c"Encrypted text: %s\0A\00"
@global_var_202e = constant [20 x i8] c"Decrypted text: %s\0A\00"
@0 = external global i32
@global_var_4010 = global %_IO_FILE* null
@global_var_4018 = local_unnamed_addr global i8 0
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
  %0 = call i32 @strlen(i8* %s), !insn.addr !8
  ret i32 %0, !insn.addr !8
}

define i32 @function_10e0(i8* %format, ...) local_unnamed_addr {
dec_label_pc_10e0:
  %0 = call i32 (i8*, ...) @printf(i8* %format), !insn.addr !9
  ret i32 %0, !insn.addr !9
}

define void @function_10f0(i32 %seed) local_unnamed_addr {
dec_label_pc_10f0:
  call void @srand(i32 %seed), !insn.addr !10
  ret void, !insn.addr !10
}

define i8* @function_1100(i8* %s, i32 %n, %_IO_FILE* %stream) local_unnamed_addr {
dec_label_pc_1100:
  %0 = call i8* @fgets(i8* %s, i32 %n, %_IO_FILE* %stream), !insn.addr !11
  ret i8* %0, !insn.addr !11
}

define i32 @function_1110(i32* %timer) local_unnamed_addr {
dec_label_pc_1110:
  %0 = call i32 @time(i32* %timer), !insn.addr !12
  ret i32 %0, !insn.addr !12
}

define i64* @function_1120(i32 %size) local_unnamed_addr {
dec_label_pc_1120:
  %0 = call i64* @malloc(i32 %size), !insn.addr !13
  ret i64* %0, !insn.addr !13
}

define i32 @function_1130() local_unnamed_addr {
dec_label_pc_1130:
  %0 = call i32 @rand(), !insn.addr !14
  ret i32 %0, !insn.addr !14
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_1140:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !15
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !15
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !15
  %3 = call i32 @__libc_start_main(i64 4994, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !15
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
  uselistorder i8* @global_var_4018, { 1, 0 }
}

define i64 @frame_dummy() local_unnamed_addr {
dec_label_pc_1220:
  %0 = call i64 @register_tm_clones(), !insn.addr !29
  ret i64 %0, !insn.addr !29
}

define i64 @generateRandomNumber() local_unnamed_addr {
dec_label_pc_1229:
  %0 = call i32 @time(i32* null), !insn.addr !30
  call void @srand(i32 %0), !insn.addr !31
  %1 = call i32 @rand(), !insn.addr !32
  %2 = sdiv i32 %1, 1073741823, !insn.addr !33
  %3 = mul i32 %2, -1000000000
  %4 = add i32 %3, %1, !insn.addr !34
  %5 = zext i32 %4 to i64, !insn.addr !35
  ret i64 %5, !insn.addr !36

; uselistorder directives
  uselistorder i32 %1, { 1, 0 }
}

define i64 @encryptCaesar(i64 %arg1, i64 %arg2) local_unnamed_addr {
dec_label_pc_126d:
  %indvars.iv.reg2mem = alloca i64, !insn.addr !37
  %0 = inttoptr i64 %arg1 to i8*, !insn.addr !38
  %1 = call i32 @strlen(i8* %0), !insn.addr !38
  %2 = add i32 %1, 1, !insn.addr !39
  %3 = call i64* @malloc(i32 %2), !insn.addr !40
  %4 = ptrtoint i64* %3 to i64, !insn.addr !40
  %5 = icmp sgt i32 %1, 0, !insn.addr !41
  br i1 %5, label %dec_label_pc_12ac.lr.ph, label %dec_label_pc_12e1, !insn.addr !41

dec_label_pc_12ac.lr.ph:                          ; preds = %dec_label_pc_126d
  %6 = trunc i64 %arg2 to i8
  %wide.trip.count = zext i32 %1 to i64
  store i64 0, i64* %indvars.iv.reg2mem
  br label %dec_label_pc_12ac

dec_label_pc_12ac:                                ; preds = %dec_label_pc_12ac, %dec_label_pc_12ac.lr.ph
  %indvars.iv.reload = load i64, i64* %indvars.iv.reg2mem
  %7 = add i64 %indvars.iv.reload, %arg1, !insn.addr !42
  %8 = inttoptr i64 %7 to i8*, !insn.addr !43
  %9 = load i8, i8* %8, align 1, !insn.addr !43
  %10 = add i64 %indvars.iv.reload, %4, !insn.addr !44
  %11 = add i8 %9, %6, !insn.addr !45
  %12 = inttoptr i64 %10 to i8*, !insn.addr !45
  store i8 %11, i8* %12, align 1, !insn.addr !45
  %indvars.iv.next = add nuw nsw i64 %indvars.iv.reload, 1
  %exitcond = icmp eq i64 %indvars.iv.next, %wide.trip.count
  store i64 %indvars.iv.next, i64* %indvars.iv.reg2mem, !insn.addr !41
  br i1 %exitcond, label %dec_label_pc_12e1, label %dec_label_pc_12ac, !insn.addr !41

dec_label_pc_12e1:                                ; preds = %dec_label_pc_12ac, %dec_label_pc_126d
  %13 = sext i32 %1 to i64, !insn.addr !46
  %14 = add i64 %4, %13, !insn.addr !47
  %15 = inttoptr i64 %14 to i8*, !insn.addr !48
  store i8 0, i8* %15, align 1, !insn.addr !48
  ret i64 %4, !insn.addr !49

; uselistorder directives
  uselistorder i64 %indvars.iv.reload, { 0, 2, 1 }
  uselistorder i64 %4, { 2, 0, 1 }
  uselistorder i32 %1, { 2, 0, 1, 3 }
  uselistorder i64* %indvars.iv.reg2mem, { 1, 0, 2 }
}

define i64 @decryptCaesar(i64 %arg1, i64 %arg2) local_unnamed_addr {
dec_label_pc_12f7:
  %indvars.iv.reg2mem = alloca i64, !insn.addr !50
  %0 = inttoptr i64 %arg1 to i8*, !insn.addr !51
  %1 = call i32 @strlen(i8* %0), !insn.addr !51
  %2 = add i32 %1, 1, !insn.addr !52
  %3 = call i64* @malloc(i32 %2), !insn.addr !53
  %4 = ptrtoint i64* %3 to i64, !insn.addr !53
  %5 = icmp sgt i32 %1, 0, !insn.addr !54
  br i1 %5, label %dec_label_pc_1336.lr.ph, label %dec_label_pc_136c, !insn.addr !54

dec_label_pc_1336.lr.ph:                          ; preds = %dec_label_pc_12f7
  %6 = trunc i64 %arg2 to i8, !insn.addr !55
  %wide.trip.count = zext i32 %1 to i64
  store i64 0, i64* %indvars.iv.reg2mem
  br label %dec_label_pc_1336

dec_label_pc_1336:                                ; preds = %dec_label_pc_1336, %dec_label_pc_1336.lr.ph
  %indvars.iv.reload = load i64, i64* %indvars.iv.reg2mem
  %7 = add i64 %indvars.iv.reload, %arg1, !insn.addr !56
  %8 = inttoptr i64 %7 to i8*, !insn.addr !57
  %9 = load i8, i8* %8, align 1, !insn.addr !57
  %10 = sub i8 %9, %6, !insn.addr !58
  %11 = add i64 %indvars.iv.reload, %4, !insn.addr !59
  %12 = inttoptr i64 %11 to i8*, !insn.addr !60
  store i8 %10, i8* %12, align 1, !insn.addr !60
  %indvars.iv.next = add nuw nsw i64 %indvars.iv.reload, 1
  %exitcond = icmp eq i64 %indvars.iv.next, %wide.trip.count
  store i64 %indvars.iv.next, i64* %indvars.iv.reg2mem, !insn.addr !54
  br i1 %exitcond, label %dec_label_pc_136c, label %dec_label_pc_1336, !insn.addr !54

dec_label_pc_136c:                                ; preds = %dec_label_pc_1336, %dec_label_pc_12f7
  %13 = sext i32 %1 to i64, !insn.addr !61
  %14 = add i64 %4, %13, !insn.addr !62
  %15 = inttoptr i64 %14 to i8*, !insn.addr !63
  store i8 0, i8* %15, align 1, !insn.addr !63
  ret i64 %4, !insn.addr !64

; uselistorder directives
  uselistorder i64 %indvars.iv.reload, { 0, 2, 1 }
  uselistorder i64 %4, { 2, 0, 1 }
  uselistorder i32 %1, { 2, 0, 1, 3 }
  uselistorder i64* %indvars.iv.reg2mem, { 1, 0, 2 }
  uselistorder i8 0, { 1, 2, 3, 0 }
  uselistorder i32 (i8*)* @strlen, { 1, 0, 2 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_1382:
  %0 = call i64 @generateRandomNumber(), !insn.addr !65
  %1 = call i64* @malloc(i32 ptrtoint (i32* @global_var_3e8 to i32)), !insn.addr !66
  %2 = ptrtoint i64* %1 to i64, !insn.addr !66
  %3 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([22 x i8], [22 x i8]* @global_var_2004, i64 0, i64 0)), !insn.addr !67
  %4 = load %_IO_FILE*, %_IO_FILE** @global_var_4010, align 8, !insn.addr !68
  %5 = bitcast i64* %1 to i8*, !insn.addr !69
  %6 = call i8* @fgets(i8* %5, i32 ptrtoint (i32* @global_var_3e8 to i32), %_IO_FILE* %4), !insn.addr !69
  %7 = and i64 %0, 4294967295, !insn.addr !70
  %8 = call i64 @encryptCaesar(i64 %2, i64 %7), !insn.addr !71
  %9 = inttoptr i64 %8 to i8*, !insn.addr !72
  %10 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([20 x i8], [20 x i8]* @global_var_201a, i64 0, i64 0), i8* %9), !insn.addr !72
  %11 = call i64 @decryptCaesar(i64 %8, i64 %7), !insn.addr !73
  %12 = inttoptr i64 %11 to i8*, !insn.addr !74
  %13 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([20 x i8], [20 x i8]* @global_var_202e, i64 0, i64 0), i8* %12), !insn.addr !74
  call void @free(i64* %1), !insn.addr !75
  %14 = inttoptr i64 %8 to i64*, !insn.addr !76
  call void @free(i64* %14), !insn.addr !76
  %15 = inttoptr i64 %11 to i64*, !insn.addr !77
  call void @free(i64* %15), !insn.addr !77
  ret i64 0, !insn.addr !78

; uselistorder directives
  uselistorder void (i64*)* @free, { 1, 2, 0, 3 }
  uselistorder %_IO_FILE** @global_var_4010, { 1, 0 }
  uselistorder i32 (i8*, ...)* @printf, { 2, 1, 0, 3 }
  uselistorder i64 0, { 3, 5, 6, 7, 8, 9, 10, 0, 1, 11, 4, 2, 12 }
  uselistorder i64* (i32)* @malloc, { 2, 1, 0, 3 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_1460:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !79

; uselistorder directives
  uselistorder i32 1, { 1, 6, 2, 7, 3, 0, 5, 4 }
}

declare void @free(i64*) local_unnamed_addr

declare i32 @strlen(i8*) local_unnamed_addr

declare i32 @printf(i8*, ...) local_unnamed_addr

declare void @srand(i32) local_unnamed_addr

declare i8* @fgets(i8*, i32, %_IO_FILE*) local_unnamed_addr

declare i32 @time(i32*) local_unnamed_addr

declare i64* @malloc(i32) local_unnamed_addr

declare i32 @rand() local_unnamed_addr

declare i32 @__libc_start_main(i64, i32, i8**, void ()*, void ()*, void ()*) local_unnamed_addr

declare void @__gmon_start__() local_unnamed_addr

declare void @__cxa_finalize(i64*) local_unnamed_addr

declare i64 @__asm_hlt() local_unnamed_addr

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
!30 = !{i64 4662}
!31 = !{i64 4669}
!32 = !{i64 4674}
!33 = !{i64 4701}
!34 = !{i64 4709}
!35 = !{i64 4713}
!36 = !{i64 4716}
!37 = !{i64 4717}
!38 = !{i64 4743}
!39 = !{i64 4754}
!40 = !{i64 4762}
!41 = !{i64 4831}
!42 = !{i64 4790}
!43 = !{i64 4793}
!44 = !{i64 4814}
!45 = !{i64 4819}
!46 = !{i64 4836}
!47 = !{i64 4843}
!48 = !{i64 4846}
!49 = !{i64 4854}
!50 = !{i64 4855}
!51 = !{i64 4881}
!52 = !{i64 4892}
!53 = !{i64 4900}
!54 = !{i64 4970}
!55 = !{i64 4936}
!56 = !{i64 4928}
!57 = !{i64 4931}
!58 = !{i64 4941}
!59 = !{i64 4953}
!60 = !{i64 4958}
!61 = !{i64 4975}
!62 = !{i64 4982}
!63 = !{i64 4985}
!64 = !{i64 4993}
!65 = !{i64 5011}
!66 = !{i64 5024}
!67 = !{i64 5048}
!68 = !{i64 5053}
!69 = !{i64 5072}
!70 = !{i64 5084}
!71 = !{i64 5089}
!72 = !{i64 5120}
!73 = !{i64 5137}
!74 = !{i64 5168}
!75 = !{i64 5180}
!76 = !{i64 5192}
!77 = !{i64 5204}
!78 = !{i64 5215}
!79 = !{i64 5228}
