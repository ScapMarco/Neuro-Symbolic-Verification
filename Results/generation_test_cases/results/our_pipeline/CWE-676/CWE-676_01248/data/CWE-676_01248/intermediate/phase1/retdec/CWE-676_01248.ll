source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

%_IO_FILE = type { i32 }
%_TYPEDEF___mbstate_t = type { i32, i64 }

@global_var_2004 = constant [18 x i8] c"Conversion error\0A\00"
@global_var_2016 = constant [22 x i8] c"Converted string: %s\0A\00"
@global_var_202c = constant [16 x i8] c"Input too long\0A\00"
@global_var_203c = constant [26 x i8] c"Usage: %s <input_string>\0A\00"
@0 = external global i32
@global_var_4028 = local_unnamed_addr global i8 0
@global_var_4020 = local_unnamed_addr global %_IO_FILE* null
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

define void @function_10c0(i64* %d) local_unnamed_addr {
dec_label_pc_10c0:
  call void @__cxa_finalize(i64* %d), !insn.addr !6
  ret void, !insn.addr !6
}

define void @function_10d0(i64* %ptr) local_unnamed_addr {
dec_label_pc_10d0:
  call void @free(i64* %ptr), !insn.addr !7
  ret void, !insn.addr !7
}

define i32 @function_10e0(i8* %dst, i32** %src, i32 %nwc, i32 %len, %_TYPEDEF___mbstate_t* %ps) local_unnamed_addr {
dec_label_pc_10e0:
  %0 = call i32 @wcsnrtombs(i8* %dst, i32** %src, i32 %nwc, i32 %len, %_TYPEDEF___mbstate_t* %ps), !insn.addr !8
  ret i32 %0, !insn.addr !8
}

define i32 @function_10f0(i32* %pwcs, i8* %s, i32 %n) local_unnamed_addr {
dec_label_pc_10f0:
  %0 = call i32 @mbstowcs(i32* %pwcs, i8* %s, i32 %n), !insn.addr !9
  ret i32 %0, !insn.addr !9
}

define void @function_1100() local_unnamed_addr {
dec_label_pc_1100:
  call void @__stack_chk_fail(), !insn.addr !10
  ret void, !insn.addr !10
}

define i32 @function_1110(i8* %format, ...) local_unnamed_addr {
dec_label_pc_1110:
  %0 = call i32 (i8*, ...) @printf(i8* %format), !insn.addr !11
  ret i32 %0, !insn.addr !11
}

define i32 @function_1120(i32* %s) local_unnamed_addr {
dec_label_pc_1120:
  %0 = call i32 @wcslen(i32* %s), !insn.addr !12
  ret i32 %0, !insn.addr !12
}

define i32 @function_1130(%_IO_FILE* %stream, i8* %format, ...) local_unnamed_addr {
dec_label_pc_1130:
  %0 = call i32 (%_IO_FILE*, i8*, ...) @fprintf(%_IO_FILE* %stream, i8* %format), !insn.addr !13
  ret i32 %0, !insn.addr !13
}

define i64* @function_1140(i32 %size) local_unnamed_addr {
dec_label_pc_1140:
  %0 = call i64* @malloc(i32 %size), !insn.addr !14
  ret i64* %0, !insn.addr !14
}

define i32 @function_1150(i64* %ptr, i32 %size, i32 %n, %_IO_FILE* %s) local_unnamed_addr {
dec_label_pc_1150:
  %0 = call i32 @fwrite(i64* %ptr, i32 %size, i32 %n, %_IO_FILE* %s), !insn.addr !15
  ret i32 %0, !insn.addr !15
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_1160:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !16
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !16
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !16
  %3 = call i32 @__libc_start_main(i64 5217, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !16
  %4 = call i64 @__asm_hlt(), !insn.addr !17
  unreachable, !insn.addr !17
}

define i64 @deregister_tm_clones() local_unnamed_addr {
dec_label_pc_1190:
  ret i64 16400, !insn.addr !18
}

define i64 @register_tm_clones() local_unnamed_addr {
dec_label_pc_11c0:
  ret i64 0, !insn.addr !19
}

define i64 @__do_global_dtors_aux() local_unnamed_addr {
dec_label_pc_1200:
  %0 = alloca i64
  %1 = load i64, i64* %0
  %2 = load i8, i8* @global_var_4028, align 1, !insn.addr !20
  %3 = icmp eq i8 %2, 0, !insn.addr !20
  %4 = icmp eq i1 %3, false, !insn.addr !21
  br i1 %4, label %dec_label_pc_1238, label %dec_label_pc_120d, !insn.addr !21

dec_label_pc_120d:                                ; preds = %dec_label_pc_1200
  %5 = load i64, i64* inttoptr (i64 16376 to i64*), align 8, !insn.addr !22
  %6 = icmp eq i64 %5, 0, !insn.addr !22
  br i1 %6, label %dec_label_pc_1227, label %dec_label_pc_121b, !insn.addr !23

dec_label_pc_121b:                                ; preds = %dec_label_pc_120d
  %7 = load i64, i64* inttoptr (i64 16392 to i64*), align 8, !insn.addr !24
  %8 = inttoptr i64 %7 to i64*, !insn.addr !25
  call void @__cxa_finalize(i64* %8), !insn.addr !25
  br label %dec_label_pc_1227, !insn.addr !25

dec_label_pc_1227:                                ; preds = %dec_label_pc_121b, %dec_label_pc_120d
  %9 = call i64 @deregister_tm_clones(), !insn.addr !26
  store i8 1, i8* @global_var_4028, align 1, !insn.addr !27
  ret i64 %9, !insn.addr !28

dec_label_pc_1238:                                ; preds = %dec_label_pc_1200
  ret i64 %1, !insn.addr !29

; uselistorder directives
  uselistorder i8 0, { 1, 0 }
  uselistorder i8* @global_var_4028, { 1, 0 }
}

define i64 @frame_dummy() local_unnamed_addr {
dec_label_pc_1240:
  %0 = call i64 @register_tm_clones(), !insn.addr !30
  ret i64 %0, !insn.addr !30
}

define i64 @function_bad(i64 %arg1) local_unnamed_addr {
dec_label_pc_1249:
  %rax.0.reg2mem = alloca i64, !insn.addr !31
  %stack_var_-120 = alloca i64, align 8
  %stack_var_-160 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !32
  store i64 %arg1, i64* %stack_var_-160, align 8, !insn.addr !33
  %1 = inttoptr i64 %arg1 to i32*, !insn.addr !34
  %2 = call i32 @wcslen(i32* %1), !insn.addr !34
  %3 = bitcast i64* %stack_var_-120 to i8*, !insn.addr !35
  %4 = bitcast i64* %stack_var_-160 to i32**, !insn.addr !35
  %5 = call i32 @wcsnrtombs(i8* nonnull %3, i32** nonnull %4, i32 %2, i32 100, %_TYPEDEF___mbstate_t* null), !insn.addr !35
  %6 = icmp eq i32 %5, -1, !insn.addr !36
  %7 = icmp eq i1 %6, false, !insn.addr !37
  br i1 %7, label %dec_label_pc_1305, label %dec_label_pc_12e0, !insn.addr !37

dec_label_pc_12e0:                                ; preds = %dec_label_pc_1249
  %8 = load %_IO_FILE*, %_IO_FILE** @global_var_4020, align 8, !insn.addr !38
  %9 = call i32 @fwrite(i64* bitcast ([18 x i8]* @global_var_2004 to i64*), i32 1, i32 17, %_IO_FILE* %8), !insn.addr !39
  br label %dec_label_pc_1320, !insn.addr !40

dec_label_pc_1305:                                ; preds = %dec_label_pc_1249
  %10 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([22 x i8], [22 x i8]* @global_var_2016, i64 0, i64 0), i64* nonnull %stack_var_-120), !insn.addr !41
  br label %dec_label_pc_1320, !insn.addr !41

dec_label_pc_1320:                                ; preds = %dec_label_pc_1305, %dec_label_pc_12e0
  %11 = call i64 @__readfsqword(i64 40), !insn.addr !42
  %12 = icmp eq i64 %0, %11, !insn.addr !42
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !43
  br i1 %12, label %dec_label_pc_1335, label %dec_label_pc_1330, !insn.addr !43

dec_label_pc_1330:                                ; preds = %dec_label_pc_1320
  call void @__stack_chk_fail(), !insn.addr !44
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !44
  br label %dec_label_pc_1335, !insn.addr !44

dec_label_pc_1335:                                ; preds = %dec_label_pc_1330, %dec_label_pc_1320
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !45
}

define i64 @function_good(i64 %arg1) local_unnamed_addr {
dec_label_pc_1337:
  %rax.0.reg2mem = alloca i64, !insn.addr !46
  %stack_var_-120 = alloca i64, align 8
  %stack_var_-160 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !47
  store i64 %arg1, i64* %stack_var_-160, align 8, !insn.addr !48
  %1 = inttoptr i64 %arg1 to i32*, !insn.addr !49
  %2 = call i32 @wcslen(i32* %1), !insn.addr !49
  %3 = icmp ult i32 %2, 101
  br i1 %3, label %dec_label_pc_13c8, label %dec_label_pc_13a0, !insn.addr !50

dec_label_pc_13a0:                                ; preds = %dec_label_pc_1337
  %4 = load %_IO_FILE*, %_IO_FILE** @global_var_4020, align 8, !insn.addr !51
  %5 = call i32 @fwrite(i64* bitcast ([16 x i8]* @global_var_202c to i64*), i32 1, i32 15, %_IO_FILE* %4), !insn.addr !52
  br label %dec_label_pc_144b, !insn.addr !53

dec_label_pc_13c8:                                ; preds = %dec_label_pc_1337
  %6 = bitcast i64* %stack_var_-120 to i8*
  %7 = call i32 @wcslen(i32* %1), !insn.addr !54
  %8 = bitcast i64* %stack_var_-160 to i32**, !insn.addr !55
  %9 = call i32 @wcsnrtombs(i8* nonnull %6, i32** nonnull %8, i32 %7, i32 100, %_TYPEDEF___mbstate_t* null), !insn.addr !55
  %10 = icmp eq i32 %9, -1, !insn.addr !56
  %11 = icmp eq i1 %10, false, !insn.addr !57
  br i1 %11, label %dec_label_pc_1430, label %dec_label_pc_140b, !insn.addr !57

dec_label_pc_140b:                                ; preds = %dec_label_pc_13c8
  %12 = load %_IO_FILE*, %_IO_FILE** @global_var_4020, align 8, !insn.addr !58
  %13 = call i32 @fwrite(i64* bitcast ([18 x i8]* @global_var_2004 to i64*), i32 1, i32 17, %_IO_FILE* %12), !insn.addr !59
  br label %dec_label_pc_144b, !insn.addr !60

dec_label_pc_1430:                                ; preds = %dec_label_pc_13c8
  %14 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([22 x i8], [22 x i8]* @global_var_2016, i64 0, i64 0), i64* nonnull %stack_var_-120), !insn.addr !61
  br label %dec_label_pc_144b, !insn.addr !61

dec_label_pc_144b:                                ; preds = %dec_label_pc_1430, %dec_label_pc_140b, %dec_label_pc_13a0
  %15 = call i64 @__readfsqword(i64 40), !insn.addr !62
  %16 = icmp eq i64 %0, %15, !insn.addr !62
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !63
  br i1 %16, label %dec_label_pc_145f, label %dec_label_pc_145a, !insn.addr !63

dec_label_pc_145a:                                ; preds = %dec_label_pc_144b
  call void @__stack_chk_fail(), !insn.addr !64
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !64
  br label %dec_label_pc_145f, !insn.addr !64

dec_label_pc_145f:                                ; preds = %dec_label_pc_145a, %dec_label_pc_144b
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !65

; uselistorder directives
  uselistorder void ()* @__stack_chk_fail, { 1, 0, 2 }
  uselistorder i32 (i64*, i32, i32, %_IO_FILE*)* @fwrite, { 2, 1, 0, 3 }
  uselistorder i32 (i32*)* @wcslen, { 2, 1, 0, 3 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_1461:
  %rax.0.reg2mem = alloca i64, !insn.addr !66
  %0 = trunc i64 %argc to i32, !insn.addr !67
  %1 = icmp eq i32 %0, 2, !insn.addr !68
  br i1 %1, label %dec_label_pc_14a6, label %dec_label_pc_147a, !insn.addr !69

dec_label_pc_147a:                                ; preds = %dec_label_pc_1461
  %2 = load %_IO_FILE*, %_IO_FILE** @global_var_4020, align 8, !insn.addr !70
  %3 = call i32 (%_IO_FILE*, i8*, ...) @fprintf(%_IO_FILE* %2, i8* getelementptr inbounds ([26 x i8], [26 x i8]* @global_var_203c, i64 0, i64 0), i8** %argv), !insn.addr !71
  store i64 1, i64* %rax.0.reg2mem, !insn.addr !72
  br label %dec_label_pc_150a, !insn.addr !72

dec_label_pc_14a6:                                ; preds = %dec_label_pc_1461
  %4 = call i64* @malloc(i32 4000), !insn.addr !73
  %5 = icmp eq i64* %4, null, !insn.addr !74
  %6 = icmp eq i1 %5, false, !insn.addr !75
  store i64 1, i64* %rax.0.reg2mem, !insn.addr !75
  br i1 %6, label %dec_label_pc_14c2, label %dec_label_pc_150a, !insn.addr !75

dec_label_pc_14c2:                                ; preds = %dec_label_pc_14a6
  %7 = bitcast i64* %4 to i32*
  %8 = ptrtoint i8** %argv to i64, !insn.addr !76
  %9 = add i64 %8, 8, !insn.addr !77
  %10 = inttoptr i64 %9 to i64*, !insn.addr !78
  %11 = load i64, i64* %10, align 8, !insn.addr !78
  %12 = inttoptr i64 %11 to i8*, !insn.addr !79
  %13 = call i32 @mbstowcs(i32* %7, i8* %12, i32 ptrtoint (i32* @global_var_3e8 to i32)), !insn.addr !79
  %14 = ptrtoint i64* %4 to i64, !insn.addr !80
  %15 = call i64 @function_bad(i64 %14), !insn.addr !81
  %16 = call i64 @function_good(i64 %14), !insn.addr !82
  call void @free(i64* %4), !insn.addr !83
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !84
  br label %dec_label_pc_150a, !insn.addr !84

dec_label_pc_150a:                                ; preds = %dec_label_pc_14a6, %dec_label_pc_14c2, %dec_label_pc_147a
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !85

; uselistorder directives
  uselistorder i64 %14, { 1, 0 }
  uselistorder i64* %4, { 0, 1, 3, 2 }
  uselistorder i64* %rax.0.reg2mem, { 0, 3, 1, 2 }
  uselistorder i64 0, { 0, 5, 6, 1, 2, 7, 8, 9, 4, 3, 10 }
  uselistorder %_IO_FILE** @global_var_4020, { 3, 2, 1, 0 }
  uselistorder i8** %argv, { 1, 0 }
  uselistorder label %dec_label_pc_150a, { 1, 0, 2 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_150c:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !86

; uselistorder directives
  uselistorder i32 1, { 1, 2, 6, 7, 10, 9, 3, 8, 12, 11, 4, 0, 13, 5 }
}

declare void @free(i64*) local_unnamed_addr

declare i32 @wcsnrtombs(i8*, i32**, i32, i32, %_TYPEDEF___mbstate_t*) local_unnamed_addr

declare i32 @mbstowcs(i32*, i8*, i32) local_unnamed_addr

declare void @__stack_chk_fail() local_unnamed_addr

declare i32 @printf(i8*, ...) local_unnamed_addr

declare i32 @wcslen(i32*) local_unnamed_addr

declare i32 @fprintf(%_IO_FILE*, i8*, ...) local_unnamed_addr

declare i64* @malloc(i32) local_unnamed_addr

declare i32 @fwrite(i64*, i32, i32, %_IO_FILE*) local_unnamed_addr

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
!6 = !{i64 4292}
!7 = !{i64 4308}
!8 = !{i64 4324}
!9 = !{i64 4340}
!10 = !{i64 4356}
!11 = !{i64 4372}
!12 = !{i64 4388}
!13 = !{i64 4404}
!14 = !{i64 4420}
!15 = !{i64 4436}
!16 = !{i64 4479}
!17 = !{i64 4485}
!18 = !{i64 4536}
!19 = !{i64 4600}
!20 = !{i64 4612}
!21 = !{i64 4619}
!22 = !{i64 4622}
!23 = !{i64 4633}
!24 = !{i64 4635}
!25 = !{i64 4642}
!26 = !{i64 4647}
!27 = !{i64 4652}
!28 = !{i64 4660}
!29 = !{i64 4664}
!30 = !{i64 4676}
!31 = !{i64 4681}
!32 = !{i64 4703}
!33 = !{i64 4739}
!34 = !{i64 4775}
!35 = !{i64 4816}
!36 = !{i64 4825}
!37 = !{i64 4830}
!38 = !{i64 4832}
!39 = !{i64 4862}
!40 = !{i64 4867}
!41 = !{i64 4891}
!42 = !{i64 4901}
!43 = !{i64 4910}
!44 = !{i64 4912}
!45 = !{i64 4918}
!46 = !{i64 4919}
!47 = !{i64 4941}
!48 = !{i64 4977}
!49 = !{i64 5013}
!50 = !{i64 5022}
!51 = !{i64 5024}
!52 = !{i64 5054}
!53 = !{i64 5059}
!54 = !{i64 5074}
!55 = !{i64 5115}
!56 = !{i64 5124}
!57 = !{i64 5129}
!58 = !{i64 5131}
!59 = !{i64 5161}
!60 = !{i64 5166}
!61 = !{i64 5190}
!62 = !{i64 5199}
!63 = !{i64 5208}
!64 = !{i64 5210}
!65 = !{i64 5216}
!66 = !{i64 5217}
!67 = !{i64 5229}
!68 = !{i64 5236}
!69 = !{i64 5240}
!70 = !{i64 5249}
!71 = !{i64 5274}
!72 = !{i64 5284}
!73 = !{i64 5291}
!74 = !{i64 5300}
!75 = !{i64 5305}
!76 = !{i64 5314}
!77 = !{i64 5318}
!78 = !{i64 5322}
!79 = !{i64 5340}
!80 = !{i64 5345}
!81 = !{i64 5352}
!82 = !{i64 5364}
!83 = !{i64 5376}
!84 = !{i64 5381}
!85 = !{i64 5387}
!86 = !{i64 5400}
