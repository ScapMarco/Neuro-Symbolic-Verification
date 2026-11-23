source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

@global_var_4010 = global i64 0
@global_var_2004 = constant [5 x i8] c"read\00"
@global_var_2009 = constant [6 x i8] c"write\00"
@global_var_200f = constant [10 x i8] c"audio.wav\00"
@global_var_2019 = constant [5 x i8] c"open\00"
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

define void @function_10d0(i64* %d) local_unnamed_addr {
dec_label_pc_10d0:
  call void @__cxa_finalize(i64* %d), !insn.addr !6
  ret void, !insn.addr !6
}

define i32 @function_10e0(i32 %fd, i64* %buf, i32 %n) local_unnamed_addr {
dec_label_pc_10e0:
  %0 = call i32 @write(i32 %fd, i64* %buf, i32 %n), !insn.addr !7
  ret i32 %0, !insn.addr !7
}

define void @function_10f0() local_unnamed_addr {
dec_label_pc_10f0:
  call void @__stack_chk_fail(), !insn.addr !8
  ret void, !insn.addr !8
}

define i32 @function_1100(i32 %fd, i64* %buf, i32 %nbytes) local_unnamed_addr {
dec_label_pc_1100:
  %0 = call i32 @read(i32 %fd, i64* %buf, i32 %nbytes), !insn.addr !9
  ret i32 %0, !insn.addr !9
}

define i64* @function_1110(i32 %nmemb, i32 %size) local_unnamed_addr {
dec_label_pc_1110:
  %0 = call i64* @calloc(i32 %nmemb, i32 %size), !insn.addr !10
  ret i64* %0, !insn.addr !10
}

define i32 @function_1120(i32* %newthread, i64* %attr, i64* (i64*)* %start_routine, i64* %arg) local_unnamed_addr {
dec_label_pc_1120:
  %0 = call i32 @pthread_create(i32* %newthread, i64* %attr, i64* (i64*)* %start_routine, i64* %arg), !insn.addr !11
  ret i32 %0, !insn.addr !11
}

define i32 @function_1130(i8* %file, i32 %oflag, ...) local_unnamed_addr {
dec_label_pc_1130:
  %0 = call i32 (i8*, i32, ...) @open(i8* %file, i32 %oflag), !insn.addr !12
  ret i32 %0, !insn.addr !12
}

define void @function_1140(i8* %s) local_unnamed_addr {
dec_label_pc_1140:
  call void @perror(i8* %s), !insn.addr !13
  ret void, !insn.addr !13
}

define void @function_1150(i32 %status) local_unnamed_addr {
dec_label_pc_1150:
  call void @exit(i32 %status), !insn.addr !14
  ret void, !insn.addr !14
}

define i32 @function_1160(i32 %th, i64** %thread_return) local_unnamed_addr {
dec_label_pc_1160:
  %0 = call i32 @pthread_join(i32 %th, i64** %thread_return), !insn.addr !15
  ret i32 %0, !insn.addr !15
}

define i32 @function_1170(i32 %seconds) local_unnamed_addr {
dec_label_pc_1170:
  %0 = call i32 @sleep(i32 %seconds), !insn.addr !16
  ret i32 %0, !insn.addr !16
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_1180:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !17
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !17
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !17
  %3 = call i32 @__libc_start_main(i64 4855, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !17
  %4 = call i64 @__asm_hlt(), !insn.addr !18
  unreachable, !insn.addr !18
}

define i64 @deregister_tm_clones() local_unnamed_addr {
dec_label_pc_11b0:
  ret i64 ptrtoint (i64* @global_var_4010 to i64), !insn.addr !19
}

define i64 @register_tm_clones() local_unnamed_addr {
dec_label_pc_11e0:
  ret i64 0, !insn.addr !20
}

define i64 @__do_global_dtors_aux() local_unnamed_addr {
dec_label_pc_1220:
  %0 = alloca i64
  %1 = load i64, i64* %0
  %2 = load i8, i8* bitcast (i64* @global_var_4010 to i8*), align 8, !insn.addr !21
  %3 = icmp eq i8 %2, 0, !insn.addr !21
  %4 = icmp eq i1 %3, false, !insn.addr !22
  br i1 %4, label %dec_label_pc_1258, label %dec_label_pc_122d, !insn.addr !22

dec_label_pc_122d:                                ; preds = %dec_label_pc_1220
  %5 = load i64, i64* inttoptr (i64 16376 to i64*), align 8, !insn.addr !23
  %6 = icmp eq i64 %5, 0, !insn.addr !23
  br i1 %6, label %dec_label_pc_1247, label %dec_label_pc_123b, !insn.addr !24

dec_label_pc_123b:                                ; preds = %dec_label_pc_122d
  %7 = load i64, i64* inttoptr (i64 16392 to i64*), align 8, !insn.addr !25
  %8 = inttoptr i64 %7 to i64*, !insn.addr !26
  call void @__cxa_finalize(i64* %8), !insn.addr !26
  br label %dec_label_pc_1247, !insn.addr !26

dec_label_pc_1247:                                ; preds = %dec_label_pc_123b, %dec_label_pc_122d
  %9 = call i64 @deregister_tm_clones(), !insn.addr !27
  store i8 1, i8* bitcast (i64* @global_var_4010 to i8*), align 8, !insn.addr !28
  ret i64 %9, !insn.addr !29

dec_label_pc_1258:                                ; preds = %dec_label_pc_1220
  ret i64 %1, !insn.addr !30
}

define i64 @frame_dummy() local_unnamed_addr {
dec_label_pc_1260:
  %0 = call i64 @register_tm_clones(), !insn.addr !31
  ret i64 %0, !insn.addr !31
}

define i64 @audio_thread(i64 %arg1) local_unnamed_addr {
dec_label_pc_1269:
  %0 = alloca i64
  %1 = load i64, i64* %0
  %2 = add i64 %arg1, 8, !insn.addr !32
  %3 = inttoptr i64 %2 to i64*, !insn.addr !32
  %4 = trunc i64 %1 to i32
  br label %dec_label_pc_1281, !insn.addr !33

dec_label_pc_1281:                                ; preds = %dec_label_pc_12ba, %dec_label_pc_1269
  %5 = load i64, i64* %3, align 8, !insn.addr !32
  %6 = inttoptr i64 %5 to i64*, !insn.addr !34
  %7 = call i32 @read(i32 %4, i64* %6, i32 4096), !insn.addr !34
  %8 = icmp slt i32 %7, 0, !insn.addr !35
  %9 = icmp eq i1 %8, false, !insn.addr !36
  br i1 %9, label %dec_label_pc_12ba, label %dec_label_pc_12a9, !insn.addr !36

dec_label_pc_12a9:                                ; preds = %dec_label_pc_1281
  call void @perror(i8* getelementptr inbounds ([5 x i8], [5 x i8]* @global_var_2004, i64 0, i64 0)), !insn.addr !37
  br label %dec_label_pc_12f0, !insn.addr !38

dec_label_pc_12ba:                                ; preds = %dec_label_pc_1281
  %10 = load i64, i64* %3, align 8, !insn.addr !39
  %11 = inttoptr i64 %10 to i64*, !insn.addr !40
  %12 = call i32 @write(i32 %4, i64* %11, i32 %7), !insn.addr !40
  %13 = icmp slt i32 %12, 0, !insn.addr !41
  %14 = icmp eq i1 %13, false, !insn.addr !42
  br i1 %14, label %dec_label_pc_1281, label %dec_label_pc_12e1, !insn.addr !42

dec_label_pc_12e1:                                ; preds = %dec_label_pc_12ba
  call void @perror(i8* getelementptr inbounds ([6 x i8], [6 x i8]* @global_var_2009, i64 0, i64 0)), !insn.addr !43
  br label %dec_label_pc_12f0, !insn.addr !43

dec_label_pc_12f0:                                ; preds = %dec_label_pc_12e1, %dec_label_pc_12a9
  ret i64 0, !insn.addr !44

; uselistorder directives
  uselistorder i32 %4, { 1, 0 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_12f7:
  %rax.0.reg2mem = alloca i64, !insn.addr !45
  %stack_var_-32 = alloca i32, align 4
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !46
  %1 = call i32 (i8*, i32, ...) @open(i8* getelementptr inbounds ([10 x i8], [10 x i8]* @global_var_200f, i64 0, i64 0), i32 0), !insn.addr !47
  %2 = icmp slt i32 %1, 0, !insn.addr !48
  %3 = icmp eq i1 %2, false, !insn.addr !49
  br i1 %3, label %dec_label_pc_1354, label %dec_label_pc_133b, !insn.addr !49

dec_label_pc_133b:                                ; preds = %dec_label_pc_12f7
  call void @perror(i8* getelementptr inbounds ([5 x i8], [5 x i8]* @global_var_2019, i64 0, i64 0)), !insn.addr !50
  call void @exit(i32 1), !insn.addr !51
  unreachable, !insn.addr !51

dec_label_pc_1354:                                ; preds = %dec_label_pc_12f7
  %4 = call i64* @calloc(i32 1, i32 16), !insn.addr !52
  %5 = ptrtoint i64* %4 to i64, !insn.addr !52
  %6 = bitcast i64* %4 to i32*, !insn.addr !53
  store i32 %1, i32* %6, align 4, !insn.addr !53
  %7 = call i64* @calloc(i32 1, i32 4096), !insn.addr !54
  %8 = ptrtoint i64* %7 to i64, !insn.addr !54
  %9 = add i64 %5, 8, !insn.addr !55
  %10 = inttoptr i64 %9 to i64*, !insn.addr !55
  store i64 %8, i64* %10, align 8, !insn.addr !55
  %11 = call i32 @pthread_create(i32* nonnull %stack_var_-32, i64* null, i64* (i64*)* inttoptr (i64 4713 to i64* (i64*)*), i64* %4), !insn.addr !56
  %12 = call i32 @sleep(i32 10), !insn.addr !57
  %13 = load i32, i32* %stack_var_-32, align 4, !insn.addr !58
  %14 = call i32 @pthread_join(i32 %13, i64** null), !insn.addr !59
  %15 = call i64 @__readfsqword(i64 40), !insn.addr !60
  %16 = icmp eq i64 %0, %15, !insn.addr !60
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !61
  br i1 %16, label %dec_label_pc_13dd, label %dec_label_pc_13d8, !insn.addr !61

dec_label_pc_13d8:                                ; preds = %dec_label_pc_1354
  call void @__stack_chk_fail(), !insn.addr !62
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !62
  br label %dec_label_pc_13dd, !insn.addr !62

dec_label_pc_13dd:                                ; preds = %dec_label_pc_13d8, %dec_label_pc_1354
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !63

; uselistorder directives
  uselistorder i64* (i32, i32)* @calloc, { 1, 0, 2 }
  uselistorder i32 0, { 3, 0, 1, 2 }
  uselistorder i64 0, { 0, 4, 5, 6, 7, 2, 8, 9, 10, 11, 13, 3, 1, 14, 12 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_13e0:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !64

; uselistorder directives
  uselistorder i32 1, { 2, 5, 6, 7, 8, 3, 1, 0, 9, 4 }
}

declare i32 @write(i32, i64*, i32) local_unnamed_addr

declare void @__stack_chk_fail() local_unnamed_addr

declare i32 @read(i32, i64*, i32) local_unnamed_addr

declare i64* @calloc(i32, i32) local_unnamed_addr

declare i32 @pthread_create(i32*, i64*, i64* (i64*)*, i64*) local_unnamed_addr

declare i32 @open(i8*, i32, ...) local_unnamed_addr

declare void @perror(i8*) local_unnamed_addr

declare void @exit(i32) local_unnamed_addr

declare i32 @pthread_join(i32, i64**) local_unnamed_addr

declare i32 @sleep(i32) local_unnamed_addr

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
!6 = !{i64 4308}
!7 = !{i64 4324}
!8 = !{i64 4340}
!9 = !{i64 4356}
!10 = !{i64 4372}
!11 = !{i64 4388}
!12 = !{i64 4404}
!13 = !{i64 4420}
!14 = !{i64 4436}
!15 = !{i64 4452}
!16 = !{i64 4468}
!17 = !{i64 4511}
!18 = !{i64 4517}
!19 = !{i64 4568}
!20 = !{i64 4632}
!21 = !{i64 4644}
!22 = !{i64 4651}
!23 = !{i64 4654}
!24 = !{i64 4665}
!25 = !{i64 4667}
!26 = !{i64 4674}
!27 = !{i64 4679}
!28 = !{i64 4684}
!29 = !{i64 4692}
!30 = !{i64 4696}
!31 = !{i64 4708}
!32 = !{i64 4741}
!33 = !{i64 4733}
!34 = !{i64 4761}
!35 = !{i64 4770}
!36 = !{i64 4775}
!37 = !{i64 4787}
!38 = !{i64 4792}
!39 = !{i64 4802}
!40 = !{i64 4817}
!41 = !{i64 4826}
!42 = !{i64 4831}
!43 = !{i64 4843}
!44 = !{i64 4854}
!45 = !{i64 4855}
!46 = !{i64 4874}
!47 = !{i64 4909}
!48 = !{i64 4917}
!49 = !{i64 4921}
!50 = !{i64 4933}
!51 = !{i64 4943}
!52 = !{i64 4958}
!53 = !{i64 4974}
!54 = !{i64 4986}
!55 = !{i64 4998}
!56 = !{i64 5028}
!57 = !{i64 5038}
!58 = !{i64 5043}
!59 = !{i64 5055}
!60 = !{i64 5069}
!61 = !{i64 5078}
!62 = !{i64 5080}
!63 = !{i64 5086}
!64 = !{i64 5100}
