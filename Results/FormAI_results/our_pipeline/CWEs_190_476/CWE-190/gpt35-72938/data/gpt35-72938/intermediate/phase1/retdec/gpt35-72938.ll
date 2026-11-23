source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

%stat = type { i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32 }

@global_var_4010 = global i64 0
@global_var_2004 = constant [15 x i8] c"input_file.txt\00"
@0 = external global i32
@global_var_3e8 = global i32 0
@global_var_3e7 = global i1 false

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

define void @function_10e0() local_unnamed_addr {
dec_label_pc_10e0:
  call void @__stack_chk_fail(), !insn.addr !8
  ret void, !insn.addr !8
}

define i32 @function_10f0(i32 %fd) local_unnamed_addr {
dec_label_pc_10f0:
  %0 = call i32 @close(i32 %fd), !insn.addr !9
  ret i32 %0, !insn.addr !9
}

define i32 @function_1100(i32 %fd, i64* %buf, i32 %nbytes) local_unnamed_addr {
dec_label_pc_1100:
  %0 = call i32 @read(i32 %fd, i64* %buf, i32 %nbytes), !insn.addr !10
  ret i32 %0, !insn.addr !10
}

define i64* @function_1110(i32 %size) local_unnamed_addr {
dec_label_pc_1110:
  %0 = call i64* @malloc(i32 %size), !insn.addr !11
  ret i64* %0, !insn.addr !11
}

define i32 @function_1120(i32* %newthread, i64* %attr, i64* (i64*)* %start_routine, i64* %arg) local_unnamed_addr {
dec_label_pc_1120:
  %0 = call i32 @pthread_create(i32* %newthread, i64* %attr, i64* (i64*)* %start_routine, i64* %arg), !insn.addr !12
  ret i32 %0, !insn.addr !12
}

define i32 @function_1130(i8* %file, i32 %oflag, ...) local_unnamed_addr {
dec_label_pc_1130:
  %0 = call i32 (i8*, i32, ...) @open(i8* %file, i32 %oflag), !insn.addr !13
  ret i32 %0, !insn.addr !13
}

define i32 @function_1140(i32 %th, i64** %thread_return) local_unnamed_addr {
dec_label_pc_1140:
  %0 = call i32 @pthread_join(i32 %th, i64** %thread_return), !insn.addr !14
  ret i32 %0, !insn.addr !14
}

define i32 @function_1150(i32 %fd, %stat* %buf) local_unnamed_addr {
dec_label_pc_1150:
  %0 = call i32 @fstat(i32 %fd, %stat* %buf), !insn.addr !15
  ret i32 %0, !insn.addr !15
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_1160:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !16
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !16
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !16
  %3 = call i32 @__libc_start_main(i64 4707, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !16
  %4 = call i64 @__asm_hlt(), !insn.addr !17
  unreachable, !insn.addr !17
}

define i64 @deregister_tm_clones() local_unnamed_addr {
dec_label_pc_1190:
  ret i64 ptrtoint (i64* @global_var_4010 to i64), !insn.addr !18
}

define i64 @register_tm_clones() local_unnamed_addr {
dec_label_pc_11c0:
  ret i64 0, !insn.addr !19
}

define i64 @__do_global_dtors_aux() local_unnamed_addr {
dec_label_pc_1200:
  %0 = alloca i64
  %1 = load i64, i64* %0
  %2 = load i8, i8* bitcast (i64* @global_var_4010 to i8*), align 8, !insn.addr !20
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
  store i8 1, i8* bitcast (i64* @global_var_4010 to i8*), align 8, !insn.addr !27
  ret i64 %9, !insn.addr !28

dec_label_pc_1238:                                ; preds = %dec_label_pc_1200
  ret i64 %1, !insn.addr !29
}

define i64 @frame_dummy() local_unnamed_addr {
dec_label_pc_1240:
  %0 = call i64 @register_tm_clones(), !insn.addr !30
  ret i64 %0, !insn.addr !30
}

define i64 @compression_task(i64 %arg1) local_unnamed_addr {
dec_label_pc_1249:
  ret i64 %arg1, !insn.addr !31
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_1263:
  %0 = alloca i32
  %rax.0.reg2mem = alloca i64, !insn.addr !32
  %indvars.iv.reg2mem = alloca i64, !insn.addr !32
  %stack_var_-8256.27.reg2mem = alloca i32, !insn.addr !32
  %stack_var_-8252.29.reg2mem = alloca i32, !insn.addr !32
  %stack_var_-8252.1.lcssa.reg2mem = alloca i32, !insn.addr !32
  %stack_var_-8256.1.lcssa.reg2mem = alloca i32, !insn.addr !32
  %stack_var_-8252.0.reg2mem = alloca i32, !insn.addr !32
  %stack_var_-8256.0.reg2mem = alloca i32, !insn.addr !32
  %storemerge411.reg2mem = alloca i32, !insn.addr !32
  %storemerge5.lcssa.reg2mem = alloca i32, !insn.addr !32
  %storemerge510.reg2mem = alloca i32, !insn.addr !32
  %indvars.iv17.reg2mem = alloca i64, !insn.addr !32
  %stack_var_-8256.112.reg2mem = alloca i32, !insn.addr !32
  %stack_var_-8252.113.reg2mem = alloca i32, !insn.addr !32
  %storemerge314.reg2mem = alloca i32, !insn.addr !32
  %stack_var_-8216 = alloca i64, align 8
  %1 = load i32, i32* %0
  %stack_var_-8224 = alloca i64, align 8
  %2 = load i32, i32* %0
  %stack_var_-8168 = alloca i64, align 8
  %stack_var_-8 = alloca i64, align 8
  %3 = ptrtoint i64* %stack_var_-8 to i64, !insn.addr !33
  %4 = call i64 @__readfsqword(i64 40), !insn.addr !34
  %5 = call i32 (i8*, i32, ...) @open(i8* getelementptr inbounds ([15 x i8], [15 x i8]* @global_var_2004, i64 0, i64 0), i32 0), !insn.addr !35
  %6 = bitcast i64* %stack_var_-8168 to %stat*, !insn.addr !36
  %7 = call i32 @fstat(i32 %5, %stat* nonnull %6), !insn.addr !36
  %8 = add i32 %2, 1, !insn.addr !37
  %9 = call i64* @malloc(i32 %8), !insn.addr !38
  %10 = ptrtoint i64* %9 to i64, !insn.addr !38
  %11 = call i32 @read(i32 %5, i64* %9, i32 %2), !insn.addr !39
  %12 = sext i32 %2 to i64, !insn.addr !40
  %13 = add i64 %10, %12, !insn.addr !41
  %14 = inttoptr i64 %13 to i8*, !insn.addr !42
  store i8 0, i8* %14, align 1, !insn.addr !42
  %15 = call i32 @close(i32 %5), !insn.addr !43
  %16 = call i64* @malloc(i32 8000), !insn.addr !44
  %17 = ptrtoint i64* %16 to i64, !insn.addr !44
  %18 = icmp sgt i32 %2, 0, !insn.addr !45
  store i32 0, i32* %stack_var_-8256.1.lcssa.reg2mem, !insn.addr !45
  store i32 0, i32* %stack_var_-8252.1.lcssa.reg2mem, !insn.addr !45
  br i1 %18, label %dec_label_pc_1371.lr.ph, label %dec_label_pc_1660.preheader, !insn.addr !45

dec_label_pc_1371.lr.ph:                          ; preds = %dec_label_pc_1263
  %19 = bitcast i64* %stack_var_-8224 to i32*
  %20 = add i64 %3, -8016
  %21 = bitcast i64* %stack_var_-8216 to i64**
  %22 = add i64 %17, -8
  store i32 0, i32* %storemerge314.reg2mem
  store i32 0, i32* %stack_var_-8252.113.reg2mem
  store i32 0, i32* %stack_var_-8256.112.reg2mem
  br label %dec_label_pc_1371

dec_label_pc_1371:                                ; preds = %dec_label_pc_1371.lr.ph, %dec_label_pc_156c
  %stack_var_-8256.112.reload = load i32, i32* %stack_var_-8256.112.reg2mem
  %stack_var_-8252.113.reload = load i32, i32* %stack_var_-8252.113.reg2mem
  %storemerge314.reload = load i32, i32* %storemerge314.reg2mem
  %23 = call i64* @malloc(i32 101), !insn.addr !46
  %24 = ptrtoint i64* %23 to i64, !insn.addr !46
  store i64 0, i64* %indvars.iv17.reg2mem
  store i32 0, i32* %storemerge510.reg2mem
  br label %dec_label_pc_13d1

dec_label_pc_138e:                                ; preds = %dec_label_pc_13d1
  %storemerge510.reload = load i32, i32* %storemerge510.reg2mem
  %25 = sext i32 %34 to i64, !insn.addr !47
  %26 = add i64 %25, %10, !insn.addr !48
  %27 = add i64 %indvars.iv17.reload, %24, !insn.addr !49
  %28 = inttoptr i64 %26 to i8*, !insn.addr !50
  %29 = load i8, i8* %28, align 1, !insn.addr !50
  %30 = inttoptr i64 %27 to i8*, !insn.addr !51
  store i8 %29, i8* %30, align 1, !insn.addr !51
  %indvars.iv.next18 = add nuw nsw i64 %indvars.iv17.reload, 1
  %31 = add nuw nsw i32 %storemerge510.reload, 1, !insn.addr !52
  %32 = icmp ugt i64 %indvars.iv17.reload, 98, !insn.addr !53
  store i64 %indvars.iv.next18, i64* %indvars.iv17.reg2mem, !insn.addr !53
  store i32 %31, i32* %storemerge510.reg2mem, !insn.addr !53
  store i32 %31, i32* %storemerge5.lcssa.reg2mem, !insn.addr !53
  br i1 %32, label %dec_label_pc_13e7, label %dec_label_pc_13d1, !insn.addr !53

dec_label_pc_13d1:                                ; preds = %dec_label_pc_1371, %dec_label_pc_138e
  %indvars.iv17.reload = load i64, i64* %indvars.iv17.reg2mem
  %33 = trunc i64 %indvars.iv17.reload to i32
  %34 = add i32 %storemerge314.reload, %33, !insn.addr !54
  %35 = zext i32 %34 to i64, !insn.addr !54
  %36 = icmp sgt i64 %12, %35, !insn.addr !55
  store i32 %33, i32* %storemerge5.lcssa.reg2mem, !insn.addr !55
  br i1 %36, label %dec_label_pc_138e, label %dec_label_pc_13e7, !insn.addr !55

dec_label_pc_13e7:                                ; preds = %dec_label_pc_138e, %dec_label_pc_13d1
  %storemerge5.lcssa.reload = load i32, i32* %storemerge5.lcssa.reg2mem
  %37 = sext i32 %storemerge5.lcssa.reload to i64, !insn.addr !56
  %38 = add i64 %37, %24, !insn.addr !57
  %39 = inttoptr i64 %38 to i8*, !insn.addr !58
  store i8 0, i8* %39, align 1, !insn.addr !58
  %40 = call i32 @pthread_create(i32* nonnull %19, i64* null, i64* (i64*)* inttoptr (i64 4681 to i64* (i64*)*), i64* %23), !insn.addr !59
  %41 = icmp eq i32 %40, 0, !insn.addr !60
  %42 = icmp eq i1 %41, false, !insn.addr !61
  br i1 %42, label %dec_label_pc_155d, label %dec_label_pc_142a, !insn.addr !61

dec_label_pc_142a:                                ; preds = %dec_label_pc_13e7
  %43 = add i32 %stack_var_-8252.113.reload, 1, !insn.addr !62
  %44 = load i64, i64* %stack_var_-8224, align 8, !insn.addr !63
  %45 = sext i32 %stack_var_-8252.113.reload to i64, !insn.addr !64
  %46 = mul i64 %45, 8, !insn.addr !65
  %47 = add i64 %46, %20, !insn.addr !65
  %48 = inttoptr i64 %47 to i64*, !insn.addr !65
  store i64 %44, i64* %48, align 8, !insn.addr !65
  %49 = add i32 %stack_var_-8256.112.reload, 1, !insn.addr !66
  %50 = sext i32 %stack_var_-8256.112.reload to i64, !insn.addr !67
  %51 = mul i64 %50, 8, !insn.addr !68
  %52 = add i64 %51, %17, !insn.addr !69
  %53 = inttoptr i64 %52 to i64*, !insn.addr !70
  store i64 %24, i64* %53, align 8, !insn.addr !70
  %54 = icmp eq i32 %49, ptrtoint (i32* @global_var_3e8 to i32), !insn.addr !71
  %55 = icmp eq i1 %54, false, !insn.addr !72
  store i32 %49, i32* %stack_var_-8256.0.reg2mem, !insn.addr !72
  store i32 %43, i32* %stack_var_-8252.0.reg2mem, !insn.addr !72
  br i1 %55, label %dec_label_pc_156c, label %dec_label_pc_1487, !insn.addr !72

dec_label_pc_1487:                                ; preds = %dec_label_pc_142a
  %56 = call i32 @pthread_join(i32 %1, i64** nonnull %21), !insn.addr !73
  %57 = load i64, i64* %stack_var_-8216, align 8, !insn.addr !74
  %58 = load i64, i64* %16, align 8, !insn.addr !75
  %59 = inttoptr i64 %58 to i64*, !insn.addr !76
  call void @free(i64* %59), !insn.addr !76
  store i32 1, i32* %storemerge411.reg2mem, !insn.addr !77
  br i1 icmp slt (i32 ptrtoint (i1* @global_var_3e7 to i32), i32 1), label %dec_label_pc_153e, label %dec_label_pc_14cc, !insn.addr !77

dec_label_pc_14cc:                                ; preds = %dec_label_pc_1487, %dec_label_pc_14cc
  %storemerge411.reload = load i32, i32* %storemerge411.reg2mem
  %60 = sext i32 %storemerge411.reload to i64, !insn.addr !78
  %61 = mul i64 %60, 8, !insn.addr !79
  %62 = add i64 %61, %17, !insn.addr !80
  %63 = add i64 %22, %61, !insn.addr !81
  %64 = inttoptr i64 %62 to i64*, !insn.addr !82
  %65 = load i64, i64* %64, align 8, !insn.addr !82
  %66 = inttoptr i64 %63 to i64*, !insn.addr !83
  store i64 %65, i64* %66, align 8, !insn.addr !83
  %67 = add i32 %storemerge411.reload, -1, !insn.addr !84
  %68 = add i64 %61, %20, !insn.addr !85
  %69 = inttoptr i64 %68 to i64*, !insn.addr !85
  %70 = load i64, i64* %69, align 8, !insn.addr !85
  %71 = sext i32 %67 to i64, !insn.addr !86
  %72 = mul i64 %71, 8, !insn.addr !87
  %73 = add i64 %72, %20, !insn.addr !87
  %74 = inttoptr i64 %73 to i64*, !insn.addr !87
  store i64 %70, i64* %74, align 8, !insn.addr !87
  %75 = add i32 %storemerge411.reload, 1, !insn.addr !88
  %76 = icmp sgt i32 %75, ptrtoint (i1* @global_var_3e7 to i32), !insn.addr !77
  store i32 %75, i32* %storemerge411.reg2mem, !insn.addr !77
  br i1 %76, label %dec_label_pc_153e, label %dec_label_pc_14cc, !insn.addr !77

dec_label_pc_153e:                                ; preds = %dec_label_pc_14cc, %dec_label_pc_1487
  %77 = inttoptr i64 %57 to i64*, !insn.addr !89
  call void @free(i64* %77), !insn.addr !89
  store i32 %stack_var_-8256.112.reload, i32* %stack_var_-8256.0.reg2mem, !insn.addr !90
  store i32 %stack_var_-8252.113.reload, i32* %stack_var_-8252.0.reg2mem, !insn.addr !90
  br label %dec_label_pc_156c, !insn.addr !90

dec_label_pc_155d:                                ; preds = %dec_label_pc_13e7
  call void @free(i64* %23), !insn.addr !91
  store i32 %stack_var_-8256.112.reload, i32* %stack_var_-8256.0.reg2mem, !insn.addr !91
  store i32 %stack_var_-8252.113.reload, i32* %stack_var_-8252.0.reg2mem, !insn.addr !91
  br label %dec_label_pc_156c, !insn.addr !91

dec_label_pc_156c:                                ; preds = %dec_label_pc_155d, %dec_label_pc_153e, %dec_label_pc_142a
  %stack_var_-8252.0.reload = load i32, i32* %stack_var_-8252.0.reg2mem
  %stack_var_-8256.0.reload = load i32, i32* %stack_var_-8256.0.reg2mem
  %78 = add i32 %storemerge314.reload, 100, !insn.addr !92
  %79 = icmp slt i32 %78, %2, !insn.addr !45
  store i32 %78, i32* %storemerge314.reg2mem, !insn.addr !45
  store i32 %stack_var_-8252.0.reload, i32* %stack_var_-8252.113.reg2mem, !insn.addr !45
  store i32 %stack_var_-8256.0.reload, i32* %stack_var_-8256.112.reg2mem, !insn.addr !45
  store i32 %stack_var_-8256.0.reload, i32* %stack_var_-8256.1.lcssa.reg2mem, !insn.addr !45
  store i32 %stack_var_-8252.0.reload, i32* %stack_var_-8252.1.lcssa.reg2mem, !insn.addr !45
  br i1 %79, label %dec_label_pc_1371, label %dec_label_pc_1660.preheader, !insn.addr !45

dec_label_pc_1660.preheader:                      ; preds = %dec_label_pc_156c, %dec_label_pc_1263
  %stack_var_-8252.1.lcssa.reload = load i32, i32* %stack_var_-8252.1.lcssa.reg2mem
  %80 = icmp eq i32 %stack_var_-8252.1.lcssa.reload, 0, !insn.addr !93
  %81 = icmp slt i32 %stack_var_-8252.1.lcssa.reload, 0, !insn.addr !93
  %82 = icmp eq i1 %81, false, !insn.addr !94
  %83 = icmp eq i1 %80, false, !insn.addr !94
  %84 = icmp eq i1 %82, %83, !insn.addr !94
  br i1 %84, label %dec_label_pc_158a.lr.ph, label %dec_label_pc_166d, !insn.addr !94

dec_label_pc_158a.lr.ph:                          ; preds = %dec_label_pc_1660.preheader
  %stack_var_-8256.1.lcssa.reload = load i32, i32* %stack_var_-8256.1.lcssa.reg2mem
  %85 = bitcast i64* %stack_var_-8216 to i64**, !insn.addr !95
  %86 = add i64 %17, -8
  %87 = add i64 %3, -8016
  store i32 %stack_var_-8252.1.lcssa.reload, i32* %stack_var_-8252.29.reg2mem
  store i32 %stack_var_-8256.1.lcssa.reload, i32* %stack_var_-8256.27.reg2mem
  br label %dec_label_pc_158a

dec_label_pc_158a:                                ; preds = %dec_label_pc_158a.lr.ph, %dec_label_pc_1643
  %stack_var_-8256.27.reload = load i32, i32* %stack_var_-8256.27.reg2mem
  %stack_var_-8252.29.reload = load i32, i32* %stack_var_-8252.29.reg2mem
  %88 = call i32 @pthread_join(i32 %1, i64** nonnull %85), !insn.addr !95
  %89 = load i64, i64* %stack_var_-8216, align 8, !insn.addr !96
  %90 = load i64, i64* %16, align 8, !insn.addr !97
  %91 = inttoptr i64 %90 to i64*, !insn.addr !98
  call void @free(i64* %91), !insn.addr !98
  %92 = icmp sgt i32 %stack_var_-8256.27.reload, 1, !insn.addr !99
  br i1 %92, label %dec_label_pc_15cf.preheader, label %dec_label_pc_1643, !insn.addr !99

dec_label_pc_15cf.preheader:                      ; preds = %dec_label_pc_158a
  %wide.trip.count = zext i32 %stack_var_-8256.27.reload to i64
  store i64 1, i64* %indvars.iv.reg2mem
  br label %dec_label_pc_15cf

dec_label_pc_15cf:                                ; preds = %dec_label_pc_15cf.preheader, %dec_label_pc_15cf
  %indvars.iv.reload = load i64, i64* %indvars.iv.reg2mem
  %93 = mul i64 %indvars.iv.reload, 8, !insn.addr !100
  %94 = add i64 %93, %17, !insn.addr !101
  %95 = add i64 %86, %93, !insn.addr !102
  %96 = inttoptr i64 %94 to i64*, !insn.addr !103
  %97 = load i64, i64* %96, align 8, !insn.addr !103
  %98 = inttoptr i64 %95 to i64*, !insn.addr !104
  store i64 %97, i64* %98, align 8, !insn.addr !104
  %99 = add i64 %93, %87
  %100 = inttoptr i64 %99 to i64*, !insn.addr !105
  %101 = load i64, i64* %100, align 8, !insn.addr !105
  %102 = add i64 %99, -8, !insn.addr !106
  %103 = inttoptr i64 %102 to i64*, !insn.addr !106
  store i64 %101, i64* %103, align 8, !insn.addr !106
  %indvars.iv.next = add nuw nsw i64 %indvars.iv.reload, 1
  %exitcond = icmp eq i64 %indvars.iv.next, %wide.trip.count
  store i64 %indvars.iv.next, i64* %indvars.iv.reg2mem, !insn.addr !99
  br i1 %exitcond, label %dec_label_pc_1643, label %dec_label_pc_15cf, !insn.addr !99

dec_label_pc_1643:                                ; preds = %dec_label_pc_15cf, %dec_label_pc_158a
  %104 = add i32 %stack_var_-8256.27.reload, -1, !insn.addr !107
  %105 = add i32 %stack_var_-8252.29.reload, -1, !insn.addr !108
  %106 = inttoptr i64 %89 to i64*, !insn.addr !109
  call void @free(i64* %106), !insn.addr !109
  %107 = icmp eq i32 %105, 0, !insn.addr !93
  %108 = icmp slt i32 %105, 0, !insn.addr !93
  %109 = icmp eq i1 %108, false, !insn.addr !94
  %110 = icmp eq i1 %107, false, !insn.addr !94
  %111 = icmp eq i1 %109, %110, !insn.addr !94
  store i32 %105, i32* %stack_var_-8252.29.reg2mem, !insn.addr !94
  store i32 %104, i32* %stack_var_-8256.27.reg2mem, !insn.addr !94
  br i1 %111, label %dec_label_pc_158a, label %dec_label_pc_166d, !insn.addr !94

dec_label_pc_166d:                                ; preds = %dec_label_pc_1643, %dec_label_pc_1660.preheader
  call void @free(i64* %16), !insn.addr !110
  call void @free(i64* %9), !insn.addr !111
  %112 = call i64 @__readfsqword(i64 40), !insn.addr !112
  %113 = icmp eq i64 %4, %112, !insn.addr !112
  store i64 0, i64* %rax.0.reg2mem, !insn.addr !113
  br i1 %113, label %dec_label_pc_16a4, label %dec_label_pc_169f, !insn.addr !113

dec_label_pc_169f:                                ; preds = %dec_label_pc_166d
  call void @__stack_chk_fail(), !insn.addr !114
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.0.reg2mem, !insn.addr !114
  br label %dec_label_pc_16a4, !insn.addr !114

dec_label_pc_16a4:                                ; preds = %dec_label_pc_169f, %dec_label_pc_166d
  %rax.0.reload = load i64, i64* %rax.0.reg2mem
  ret i64 %rax.0.reload, !insn.addr !115

; uselistorder directives
  uselistorder i64 %93, { 2, 0, 1 }
  uselistorder i32 %stack_var_-8256.27.reload, { 1, 2, 0 }
  uselistorder i32 %stack_var_-8252.1.lcssa.reload, { 0, 2, 1 }
  uselistorder i64 %61, { 2, 0, 1 }
  uselistorder i32 %34, { 1, 0 }
  uselistorder i64 %indvars.iv17.reload, { 1, 3, 0, 2 }
  uselistorder i64 %24, { 2, 0, 1 }
  uselistorder i32 %stack_var_-8252.113.reload, { 1, 0, 3, 2 }
  uselistorder i32 %stack_var_-8256.112.reload, { 1, 0, 3, 2 }
  uselistorder i64 %17, { 0, 4, 1, 2, 3 }
  uselistorder i64* %16, { 2, 1, 0, 3 }
  uselistorder i64 %12, { 1, 0 }
  uselistorder i32 %2, { 3, 4, 0, 1, 2 }
  uselistorder i64* %stack_var_-8224, { 1, 0 }
  uselistorder i32 %1, { 1, 0 }
  uselistorder i64* %stack_var_-8216, { 2, 0, 3, 1 }
  uselistorder i32* %storemerge314.reg2mem, { 1, 0, 2 }
  uselistorder i32* %stack_var_-8252.113.reg2mem, { 1, 0, 2 }
  uselistorder i32* %stack_var_-8256.112.reg2mem, { 1, 0, 2 }
  uselistorder i32* %storemerge510.reg2mem, { 1, 0, 2 }
  uselistorder i32* %storemerge5.lcssa.reg2mem, { 0, 2, 1 }
  uselistorder i32* %storemerge411.reg2mem, { 2, 0, 1 }
  uselistorder i32* %stack_var_-8256.0.reg2mem, { 0, 3, 1, 2 }
  uselistorder i32* %stack_var_-8252.0.reg2mem, { 0, 3, 1, 2 }
  uselistorder i32* %stack_var_-8252.29.reg2mem, { 1, 0, 2 }
  uselistorder i32* %stack_var_-8256.27.reg2mem, { 1, 0, 2 }
  uselistorder i64* %indvars.iv.reg2mem, { 2, 0, 1 }
  uselistorder i32* %0, { 1, 0 }
  uselistorder i32 -1, { 1, 2, 0 }
  uselistorder i32 ptrtoint (i1* @global_var_3e7 to i32), { 1, 0 }
  uselistorder void (i64*)* @free, { 4, 3, 6, 5, 2, 1, 0, 7 }
  uselistorder i1 false, { 4, 2, 0, 1, 5, 6, 7, 3 }
  uselistorder i64 1, { 2, 0, 1 }
  uselistorder i64* (i32)* @malloc, { 2, 1, 0, 3 }
  uselistorder i32 0, { 11, 12, 7, 8, 13, 2, 3, 4, 5, 0, 1, 6, 9, 10 }
  uselistorder i64 0, { 0, 1, 4, 5, 7, 3, 2, 8, 6 }
  uselistorder label %dec_label_pc_15cf, { 1, 0 }
  uselistorder label %dec_label_pc_158a, { 1, 0 }
  uselistorder label %dec_label_pc_14cc, { 1, 0 }
  uselistorder label %dec_label_pc_13e7, { 1, 0 }
  uselistorder label %dec_label_pc_13d1, { 1, 0 }
  uselistorder label %dec_label_pc_1371, { 1, 0 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_16a8:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !116

; uselistorder directives
  uselistorder i32 1, { 1, 20, 29, 21, 11, 22, 23, 30, 31, 27, 26, 25, 24, 18, 17, 16, 15, 14, 13, 12, 10, 9, 8, 7, 6, 5, 4, 3, 2, 0, 28, 19 }
}

declare void @free(i64*) local_unnamed_addr

declare void @__stack_chk_fail() local_unnamed_addr

declare i32 @close(i32) local_unnamed_addr

declare i32 @read(i32, i64*, i32) local_unnamed_addr

declare i64* @malloc(i32) local_unnamed_addr

declare i32 @pthread_create(i32*, i64*, i64* (i64*)*, i64*) local_unnamed_addr

declare i32 @open(i8*, i32, ...) local_unnamed_addr

declare i32 @pthread_join(i32, i64**) local_unnamed_addr

declare i32 @fstat(i32, %stat*) local_unnamed_addr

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
!31 = !{i64 4706}
!32 = !{i64 4707}
!33 = !{i64 4712}
!34 = !{i64 4743}
!35 = !{i64 4778}
!36 = !{i64 4807}
!37 = !{i64 4831}
!38 = !{i64 4839}
!39 = !{i64 4880}
!40 = !{i64 4891}
!41 = !{i64 4901}
!42 = !{i64 4904}
!43 = !{i64 4920}
!44 = !{i64 4930}
!45 = !{i64 5503}
!46 = !{i64 4982}
!47 = !{i64 5020}
!48 = !{i64 5030}
!49 = !{i64 5049}
!50 = !{i64 5052}
!51 = !{i64 5055}
!52 = !{i64 5057}
!53 = !{i64 5071}
!54 = !{i64 5085}
!55 = !{i64 5093}
!56 = !{i64 5101}
!57 = !{i64 5111}
!58 = !{i64 5114}
!59 = !{i64 5149}
!60 = !{i64 5154}
!61 = !{i64 5156}
!62 = !{i64 5168}
!63 = !{i64 5177}
!64 = !{i64 5184}
!65 = !{i64 5186}
!66 = !{i64 5200}
!67 = !{i64 5209}
!68 = !{i64 5211}
!69 = !{i64 5226}
!70 = !{i64 5236}
!71 = !{i64 5239}
!72 = !{i64 5249}
!73 = !{i64 5275}
!74 = !{i64 5280}
!75 = !{i64 5301}
!76 = !{i64 5307}
!77 = !{i64 5436}
!78 = !{i64 5330}
!79 = !{i64 5332}
!80 = !{i64 5347}
!81 = !{i64 5374}
!82 = !{i64 5377}
!83 = !{i64 5380}
!84 = !{i64 5389}
!85 = !{i64 5400}
!86 = !{i64 5408}
!87 = !{i64 5411}
!88 = !{i64 5419}
!89 = !{i64 5462}
!90 = !{i64 5467}
!91 = !{i64 5479}
!92 = !{i64 5484}
!93 = !{i64 5728}
!94 = !{i64 5735}
!95 = !{i64 5534}
!96 = !{i64 5539}
!97 = !{i64 5560}
!98 = !{i64 5566}
!99 = !{i64 5697}
!100 = !{i64 5591}
!101 = !{i64 5606}
!102 = !{i64 5633}
!103 = !{i64 5636}
!104 = !{i64 5639}
!105 = !{i64 5659}
!106 = !{i64 5670}
!107 = !{i64 5699}
!108 = !{i64 5706}
!109 = !{i64 5723}
!110 = !{i64 5751}
!111 = !{i64 5766}
!112 = !{i64 5780}
!113 = !{i64 5789}
!114 = !{i64 5791}
!115 = !{i64 5797}
!116 = !{i64 5812}
