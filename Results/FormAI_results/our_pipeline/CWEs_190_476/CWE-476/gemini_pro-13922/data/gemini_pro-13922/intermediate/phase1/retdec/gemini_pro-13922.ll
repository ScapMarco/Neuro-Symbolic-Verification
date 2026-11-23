source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

@global_var_4010 = global i64 0
@global_var_2008 = constant [34 x i8] c"Found value %d in the hash table\0A\00"
@global_var_2030 = constant [38 x i8] c"Value %d not found in the hash table\0A\00"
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

define void @function_1060(i64* %d) local_unnamed_addr {
dec_label_pc_1060:
  call void @__cxa_finalize(i64* %d), !insn.addr !6
  ret void, !insn.addr !6
}

define void @function_1070(i64* %ptr) local_unnamed_addr {
dec_label_pc_1070:
  call void @free(i64* %ptr), !insn.addr !7
  ret void, !insn.addr !7
}

define i32 @function_1080(i8* %format, ...) local_unnamed_addr {
dec_label_pc_1080:
  %0 = call i32 (i8*, ...) @printf(i8* %format), !insn.addr !8
  ret i32 %0, !insn.addr !8
}

define i64* @function_1090(i32 %size) local_unnamed_addr {
dec_label_pc_1090:
  %0 = call i64* @malloc(i32 %size), !insn.addr !9
  ret i64* %0, !insn.addr !9
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_10a0:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !10
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !10
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !10
  %3 = call i32 @__libc_start_main(i64 5108, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !10
  %4 = call i64 @__asm_hlt(), !insn.addr !11
  unreachable, !insn.addr !11
}

define i64 @deregister_tm_clones() local_unnamed_addr {
dec_label_pc_10d0:
  ret i64 ptrtoint (i64* @global_var_4010 to i64), !insn.addr !12
}

define i64 @register_tm_clones() local_unnamed_addr {
dec_label_pc_1100:
  ret i64 0, !insn.addr !13
}

define i64 @__do_global_dtors_aux() local_unnamed_addr {
dec_label_pc_1140:
  %0 = alloca i64
  %1 = load i64, i64* %0
  %2 = load i8, i8* bitcast (i64* @global_var_4010 to i8*), align 8, !insn.addr !14
  %3 = icmp eq i8 %2, 0, !insn.addr !14
  %4 = icmp eq i1 %3, false, !insn.addr !15
  br i1 %4, label %dec_label_pc_1178, label %dec_label_pc_114d, !insn.addr !15

dec_label_pc_114d:                                ; preds = %dec_label_pc_1140
  %5 = load i64, i64* inttoptr (i64 16376 to i64*), align 8, !insn.addr !16
  %6 = icmp eq i64 %5, 0, !insn.addr !16
  br i1 %6, label %dec_label_pc_1167, label %dec_label_pc_115b, !insn.addr !17

dec_label_pc_115b:                                ; preds = %dec_label_pc_114d
  %7 = load i64, i64* inttoptr (i64 16392 to i64*), align 8, !insn.addr !18
  %8 = inttoptr i64 %7 to i64*, !insn.addr !19
  call void @__cxa_finalize(i64* %8), !insn.addr !19
  br label %dec_label_pc_1167, !insn.addr !19

dec_label_pc_1167:                                ; preds = %dec_label_pc_115b, %dec_label_pc_114d
  %9 = call i64 @deregister_tm_clones(), !insn.addr !20
  store i8 1, i8* bitcast (i64* @global_var_4010 to i8*), align 8, !insn.addr !21
  ret i64 %9, !insn.addr !22

dec_label_pc_1178:                                ; preds = %dec_label_pc_1140
  ret i64 %1, !insn.addr !23
}

define i64 @frame_dummy() local_unnamed_addr {
dec_label_pc_1180:
  %0 = call i64 @register_tm_clones(), !insn.addr !24
  ret i64 %0, !insn.addr !24
}

define i64 @add_element(i64 %arg1, i64 %arg2) local_unnamed_addr {
dec_label_pc_1189:
  %0 = trunc i64 %arg2 to i32, !insn.addr !25
  %1 = call i64* @malloc(i32 16), !insn.addr !26
  %2 = ptrtoint i64* %1 to i64, !insn.addr !26
  %3 = bitcast i64* %1 to i32*, !insn.addr !27
  store i32 %0, i32* %3, align 4, !insn.addr !27
  %4 = add i64 %2, 8, !insn.addr !28
  %5 = inttoptr i64 %4 to i64*, !insn.addr !28
  store i64 %arg1, i64* %5, align 8, !insn.addr !28
  ret i64 %2, !insn.addr !29
}

define i64 @create_hash_table(i64 %arg1) local_unnamed_addr {
dec_label_pc_11c5:
  %indvars.iv.next5.reg2mem = alloca i64, !insn.addr !30
  %0 = trunc i64 %arg1 to i32, !insn.addr !31
  %1 = call i64* @malloc(i32 16), !insn.addr !32
  %2 = ptrtoint i64* %1 to i64, !insn.addr !32
  %3 = bitcast i64* %1 to i32*, !insn.addr !33
  store i32 %0, i32* %3, align 4, !insn.addr !33
  %4 = mul i32 %0, 8, !insn.addr !34
  %5 = call i64* @malloc(i32 %4), !insn.addr !34
  %6 = ptrtoint i64* %5 to i64, !insn.addr !34
  %7 = add i64 %2, 8, !insn.addr !35
  %8 = inttoptr i64 %7 to i64*, !insn.addr !35
  store i64 %6, i64* %8, align 8, !insn.addr !35
  %9 = icmp sgt i32 %0, 0, !insn.addr !36
  br i1 %9, label %dec_label_pc_1210.preheader, label %dec_label_pc_1238, !insn.addr !36

dec_label_pc_1210.preheader:                      ; preds = %dec_label_pc_11c5
  store i64 0, i64* %5, align 8, !insn.addr !37
  %wide.trip.count = and i64 %arg1, 4294967295
  %exitcond4 = icmp eq i64 %wide.trip.count, 1
  store i64 1, i64* %indvars.iv.next5.reg2mem, !insn.addr !36
  br i1 %exitcond4, label %dec_label_pc_1238, label %dec_label_pc_1210.dec_label_pc_1210_crit_edge, !insn.addr !36

dec_label_pc_1210.dec_label_pc_1210_crit_edge:    ; preds = %dec_label_pc_1210.preheader, %dec_label_pc_1210.dec_label_pc_1210_crit_edge
  %indvars.iv.next5.reload = load i64, i64* %indvars.iv.next5.reg2mem
  %.pre = load i64, i64* %8, align 8
  %10 = mul i64 %indvars.iv.next5.reload, 8, !insn.addr !38
  %11 = add i64 %10, %.pre, !insn.addr !39
  %12 = inttoptr i64 %11 to i64*, !insn.addr !37
  store i64 0, i64* %12, align 8, !insn.addr !37
  %indvars.iv.next = add nuw nsw i64 %indvars.iv.next5.reload, 1
  %exitcond = icmp eq i64 %indvars.iv.next, %wide.trip.count
  store i64 %indvars.iv.next, i64* %indvars.iv.next5.reg2mem, !insn.addr !36
  br i1 %exitcond, label %dec_label_pc_1238, label %dec_label_pc_1210.dec_label_pc_1210_crit_edge, !insn.addr !36

dec_label_pc_1238:                                ; preds = %dec_label_pc_1210.preheader, %dec_label_pc_1210.dec_label_pc_1210_crit_edge, %dec_label_pc_11c5
  ret i64 %2, !insn.addr !40

; uselistorder directives
  uselistorder i64 %wide.trip.count, { 1, 0 }
  uselistorder i32 %0, { 1, 0, 2 }
  uselistorder i64* %indvars.iv.next5.reg2mem, { 2, 0, 1 }
  uselistorder i64* (i32)* @malloc, { 2, 1, 0, 3 }
  uselistorder label %dec_label_pc_1238, { 1, 0, 2 }
  uselistorder label %dec_label_pc_1210.dec_label_pc_1210_crit_edge, { 1, 0 }
}

define i64 @hash_function(i64 %arg1, i64 %arg2) local_unnamed_addr {
dec_label_pc_123e:
  %0 = trunc i64 %arg1 to i32, !insn.addr !41
  %1 = ashr i32 %0, 31, !insn.addr !41
  %2 = and i64 %arg1, 4294967295, !insn.addr !42
  %3 = zext i32 %1 to i64, !insn.addr !42
  %4 = mul i64 %3, 4294967296, !insn.addr !42
  %5 = or i64 %4, %2, !insn.addr !42
  %6 = and i64 %arg2, 4294967295, !insn.addr !42
  %7 = srem i64 %5, %6, !insn.addr !42
  %8 = and i64 %7, 4294967295, !insn.addr !43
  ret i64 %8, !insn.addr !44
}

define i64 @insert_value(i64 %arg1, i64 %arg2) local_unnamed_addr {
dec_label_pc_1257:
  %0 = alloca i64
  %1 = load i64, i64* %0
  %2 = and i64 %1, 4294967295, !insn.addr !45
  %3 = and i64 %arg2, 4294967295, !insn.addr !46
  %4 = call i64 @hash_function(i64 %3, i64 %2), !insn.addr !47
  %5 = add i64 %arg1, 8, !insn.addr !48
  %6 = inttoptr i64 %5 to i64*, !insn.addr !48
  %7 = load i64, i64* %6, align 8, !insn.addr !48
  %sext = mul i64 %4, 4294967296
  %8 = ashr exact i64 %sext, 29, !insn.addr !49
  %9 = add i64 %8, %7, !insn.addr !50
  %10 = inttoptr i64 %9 to i64*, !insn.addr !51
  %11 = load i64, i64* %10, align 8, !insn.addr !51
  %12 = call i64 @add_element(i64 %11, i64 %3), !insn.addr !52
  store i64 %12, i64* %10, align 8, !insn.addr !53
  ret i64 %12, !insn.addr !54

; uselistorder directives
  uselistorder i64 %12, { 1, 0 }
}

define i64 @search_value(i64 %arg1, i64 %arg2) local_unnamed_addr {
dec_label_pc_12c5:
  %0 = alloca i64
  %storemerge.reg2mem = alloca i64, !insn.addr !55
  %storemerge4.in7.reg2mem = alloca i64, !insn.addr !55
  %1 = load i64, i64* %0
  %2 = and i64 %1, 4294967295, !insn.addr !56
  %3 = and i64 %arg2, 4294967295, !insn.addr !57
  %4 = call i64 @hash_function(i64 %3, i64 %2), !insn.addr !58
  %5 = add i64 %arg1, 8, !insn.addr !59
  %6 = inttoptr i64 %5 to i64*, !insn.addr !59
  %7 = load i64, i64* %6, align 8, !insn.addr !59
  %sext3 = mul i64 %4, 4294967296
  %8 = ashr exact i64 %sext3, 29, !insn.addr !60
  %9 = add i64 %8, %7, !insn.addr !61
  %storemerge4.in.in5 = inttoptr i64 %9 to i64*
  %storemerge4.in6 = load i64, i64* %storemerge4.in.in5, align 8
  %10 = icmp eq i64 %storemerge4.in6, 0, !insn.addr !62
  %11 = icmp eq i1 %10, false, !insn.addr !63
  store i64 0, i64* %storemerge.reg2mem, !insn.addr !63
  br i1 %11, label %dec_label_pc_130b.lr.ph, label %dec_label_pc_1335, !insn.addr !63

dec_label_pc_130b.lr.ph:                          ; preds = %dec_label_pc_12c5
  %12 = trunc i64 %arg2 to i32, !insn.addr !64
  store i64 %storemerge4.in6, i64* %storemerge4.in7.reg2mem
  br label %dec_label_pc_130b

dec_label_pc_130b:                                ; preds = %dec_label_pc_130b.lr.ph, %dec_label_pc_1329
  %storemerge4.in7.reload = load i64, i64* %storemerge4.in7.reg2mem
  %storemerge4 = inttoptr i64 %storemerge4.in7.reload to i32*
  %13 = load i32, i32* %storemerge4, align 4, !insn.addr !65
  %14 = icmp eq i32 %13, %12, !insn.addr !64
  %15 = icmp eq i1 %14, false, !insn.addr !66
  store i64 1, i64* %storemerge.reg2mem, !insn.addr !66
  br i1 %15, label %dec_label_pc_1329, label %dec_label_pc_1335, !insn.addr !66

dec_label_pc_1329:                                ; preds = %dec_label_pc_130b
  %16 = add i64 %storemerge4.in7.reload, 8, !insn.addr !67
  %storemerge4.in.in = inttoptr i64 %16 to i64*
  %storemerge4.in = load i64, i64* %storemerge4.in.in, align 8
  %17 = icmp eq i64 %storemerge4.in, 0, !insn.addr !62
  %18 = icmp eq i1 %17, false, !insn.addr !63
  store i64 %storemerge4.in, i64* %storemerge4.in7.reg2mem, !insn.addr !63
  store i64 0, i64* %storemerge.reg2mem, !insn.addr !63
  br i1 %18, label %dec_label_pc_130b, label %dec_label_pc_1335, !insn.addr !63

dec_label_pc_1335:                                ; preds = %dec_label_pc_130b, %dec_label_pc_1329, %dec_label_pc_12c5
  %storemerge.reload = load i64, i64* %storemerge.reg2mem
  ret i64 %storemerge.reload, !insn.addr !68

; uselistorder directives
  uselistorder i64* %storemerge4.in7.reg2mem, { 1, 0, 2 }
  uselistorder label %dec_label_pc_1335, { 1, 0, 2 }
  uselistorder label %dec_label_pc_130b, { 1, 0 }
}

define i64 @delete_value(i64 %arg1, i64 %arg2) local_unnamed_addr {
dec_label_pc_1337:
  %0 = alloca i64
  %rax.1.reg2mem = alloca i64, !insn.addr !69
  %stack_var_-24.01016.reg2mem = alloca i64, !insn.addr !69
  %stack_var_-24.010.lcssa20.reg2mem = alloca i64, !insn.addr !69
  %stack_var_-24.010.lcssa21.reg2mem = alloca i64, !insn.addr !69
  %.reg2mem = alloca i64, !insn.addr !69
  %1 = load i64, i64* %0
  %2 = and i64 %1, 4294967295, !insn.addr !70
  %3 = and i64 %arg2, 4294967295, !insn.addr !71
  %4 = call i64 @hash_function(i64 %3, i64 %2), !insn.addr !72
  %5 = add i64 %arg1, 8, !insn.addr !73
  %6 = inttoptr i64 %5 to i64*, !insn.addr !73
  %7 = load i64, i64* %6, align 8, !insn.addr !73
  %sext2 = mul i64 %4, 4294967296
  %8 = ashr exact i64 %sext2, 29, !insn.addr !74
  %9 = add i64 %8, %7
  %stack_var_-24.0.in7 = inttoptr i64 %9 to i64*
  %stack_var_-24.08 = load i64, i64* %stack_var_-24.0.in7, align 8
  %10 = icmp eq i64 %stack_var_-24.08, 0, !insn.addr !75
  %11 = icmp eq i1 %10, false, !insn.addr !76
  store i64 %stack_var_-24.08, i64* %rax.1.reg2mem, !insn.addr !76
  br i1 %11, label %dec_label_pc_1385.lr.ph, label %dec_label_pc_13f2, !insn.addr !76

dec_label_pc_1385.lr.ph:                          ; preds = %dec_label_pc_1337
  %12 = trunc i64 %arg2 to i32, !insn.addr !77
  %13 = inttoptr i64 %stack_var_-24.08 to i32*, !insn.addr !78
  %14 = load i32, i32* %13, align 4, !insn.addr !78
  %15 = icmp eq i32 %14, %12, !insn.addr !77
  %16 = icmp eq i1 %15, false, !insn.addr !79
  store i64 %stack_var_-24.08, i64* %stack_var_-24.01016.reg2mem, !insn.addr !79
  br i1 %16, label %dec_label_pc_13d7, label %dec_label_pc_1390.thread, !insn.addr !79

dec_label_pc_1390.thread:                         ; preds = %dec_label_pc_1385.lr.ph
  %17 = add i64 %stack_var_-24.08, 8
  %18 = inttoptr i64 %17 to i64*
  %19 = load i64, i64* %18, align 8
  store i64 %19, i64* %.reg2mem
  store i64 %stack_var_-24.08, i64* %stack_var_-24.010.lcssa21.reg2mem
  br label %dec_label_pc_1397

dec_label_pc_1385:                                ; preds = %dec_label_pc_13d7
  %20 = inttoptr i64 %stack_var_-24.0 to i32*, !insn.addr !78
  %21 = load i32, i32* %20, align 4, !insn.addr !78
  %22 = icmp eq i32 %21, %12, !insn.addr !77
  %23 = icmp eq i1 %22, false, !insn.addr !79
  store i64 %stack_var_-24.0, i64* %stack_var_-24.01016.reg2mem, !insn.addr !79
  br i1 %23, label %dec_label_pc_13d7, label %dec_label_pc_1390, !insn.addr !79

dec_label_pc_1390:                                ; preds = %dec_label_pc_1385
  %24 = icmp eq i64 %stack_var_-24.01016.reload, 0, !insn.addr !80
  %25 = icmp eq i1 %24, false, !insn.addr !81
  %26 = add i64 %stack_var_-24.0, 8
  %27 = inttoptr i64 %26 to i64*
  %28 = load i64, i64* %27, align 8
  store i64 %28, i64* %.reg2mem, !insn.addr !81
  store i64 %stack_var_-24.0, i64* %stack_var_-24.010.lcssa21.reg2mem, !insn.addr !81
  br i1 %25, label %dec_label_pc_13b9, label %dec_label_pc_1397, !insn.addr !81

dec_label_pc_1397:                                ; preds = %dec_label_pc_1390.thread, %dec_label_pc_1390
  %stack_var_-24.010.lcssa21.reload = load i64, i64* %stack_var_-24.010.lcssa21.reg2mem
  %.reload = load i64, i64* %.reg2mem
  store i64 %.reload, i64* %stack_var_-24.0.in7, align 8, !insn.addr !82
  store i64 %stack_var_-24.010.lcssa21.reload, i64* %stack_var_-24.010.lcssa20.reg2mem, !insn.addr !83
  br label %dec_label_pc_13c9, !insn.addr !83

dec_label_pc_13b9:                                ; preds = %dec_label_pc_1390
  %29 = add i64 %stack_var_-24.01016.reload, 8, !insn.addr !84
  %30 = inttoptr i64 %29 to i64*, !insn.addr !84
  store i64 %28, i64* %30, align 8, !insn.addr !84
  store i64 %stack_var_-24.0, i64* %stack_var_-24.010.lcssa20.reg2mem, !insn.addr !84
  br label %dec_label_pc_13c9, !insn.addr !84

dec_label_pc_13c9:                                ; preds = %dec_label_pc_13b9, %dec_label_pc_1397
  %stack_var_-24.010.lcssa20.reload = load i64, i64* %stack_var_-24.010.lcssa20.reg2mem
  %31 = inttoptr i64 %stack_var_-24.010.lcssa20.reload to i64*, !insn.addr !85
  call void @free(i64* %31), !insn.addr !85
  store i64 ptrtoint (i32* @0 to i64), i64* %rax.1.reg2mem, !insn.addr !86
  br label %dec_label_pc_13f2, !insn.addr !86

dec_label_pc_13d7:                                ; preds = %dec_label_pc_1385.lr.ph, %dec_label_pc_1385
  %stack_var_-24.01016.reload = load i64, i64* %stack_var_-24.01016.reg2mem
  %32 = add i64 %stack_var_-24.01016.reload, 8, !insn.addr !87
  %stack_var_-24.0.in = inttoptr i64 %32 to i64*
  %stack_var_-24.0 = load i64, i64* %stack_var_-24.0.in, align 8
  %33 = icmp eq i64 %stack_var_-24.0, 0, !insn.addr !75
  %34 = icmp eq i1 %33, false, !insn.addr !76
  store i64 %stack_var_-24.0, i64* %rax.1.reg2mem, !insn.addr !76
  br i1 %34, label %dec_label_pc_1385, label %dec_label_pc_13f2, !insn.addr !76

dec_label_pc_13f2:                                ; preds = %dec_label_pc_13d7, %dec_label_pc_1337, %dec_label_pc_13c9
  %rax.1.reload = load i64, i64* %rax.1.reg2mem
  ret i64 %rax.1.reload, !insn.addr !88

; uselistorder directives
  uselistorder i64 %stack_var_-24.0, { 0, 6, 5, 1, 4, 3, 2 }
  uselistorder i64 %stack_var_-24.01016.reload, { 0, 2, 1 }
  uselistorder i64 %28, { 1, 0 }
  uselistorder i32 %12, { 1, 0 }
  uselistorder i64 %stack_var_-24.08, { 2, 3, 1, 4, 0, 5 }
  uselistorder i64* %stack_var_-24.010.lcssa20.reg2mem, { 0, 2, 1 }
  uselistorder i64* %stack_var_-24.01016.reg2mem, { 0, 2, 1 }
  uselistorder i64* %rax.1.reg2mem, { 0, 1, 3, 2 }
  uselistorder i1 false, { 5, 3, 4, 0, 1, 7, 6, 2, 8 }
  uselistorder i64 (i64, i64)* @hash_function, { 2, 1, 0 }
  uselistorder i64 4294967295, { 4, 0, 5, 1, 6, 2, 7, 8, 9, 3 }
  uselistorder label %dec_label_pc_13f2, { 0, 2, 1 }
  uselistorder label %dec_label_pc_13d7, { 1, 0 }
  uselistorder label %dec_label_pc_1397, { 1, 0 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_13f4:
  %0 = call i64 @create_hash_table(i64 10), !insn.addr !89
  %1 = call i64 @insert_value(i64 %0, i64 1), !insn.addr !90
  %2 = call i64 @insert_value(i64 %0, i64 2), !insn.addr !91
  %3 = call i64 @insert_value(i64 %0, i64 3), !insn.addr !92
  %4 = call i64 @insert_value(i64 %0, i64 4), !insn.addr !93
  %5 = call i64 @insert_value(i64 %0, i64 5), !insn.addr !94
  %6 = call i64 @search_value(i64 %0, i64 3), !insn.addr !95
  %7 = trunc i64 %6 to i32, !insn.addr !96
  %8 = icmp eq i32 %7, 0, !insn.addr !96
  br i1 %8, label %dec_label_pc_149a, label %dec_label_pc_147f, !insn.addr !97

dec_label_pc_147f:                                ; preds = %dec_label_pc_13f4
  %9 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([34 x i8], [34 x i8]* @global_var_2008, i64 0, i64 0), i64 3), !insn.addr !98
  br label %dec_label_pc_14b3, !insn.addr !99

dec_label_pc_149a:                                ; preds = %dec_label_pc_13f4
  %10 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([38 x i8], [38 x i8]* @global_var_2030, i64 0, i64 0), i64 3), !insn.addr !100
  br label %dec_label_pc_14b3, !insn.addr !100

dec_label_pc_14b3:                                ; preds = %dec_label_pc_149a, %dec_label_pc_147f
  %11 = call i64 @delete_value(i64 %0, i64 2), !insn.addr !101
  %12 = call i64 @search_value(i64 %0, i64 2), !insn.addr !102
  %13 = trunc i64 %12 to i32, !insn.addr !103
  %14 = icmp eq i32 %13, 0, !insn.addr !103
  br i1 %14, label %dec_label_pc_14fb, label %dec_label_pc_14e0, !insn.addr !104

dec_label_pc_14e0:                                ; preds = %dec_label_pc_14b3
  %15 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([34 x i8], [34 x i8]* @global_var_2008, i64 0, i64 0), i64 2), !insn.addr !105
  br label %dec_label_pc_1514, !insn.addr !106

dec_label_pc_14fb:                                ; preds = %dec_label_pc_14b3
  %16 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([38 x i8], [38 x i8]* @global_var_2030, i64 0, i64 0), i64 2), !insn.addr !107
  br label %dec_label_pc_1514, !insn.addr !107

dec_label_pc_1514:                                ; preds = %dec_label_pc_14fb, %dec_label_pc_14e0
  %17 = add i64 %0, 8, !insn.addr !108
  %18 = inttoptr i64 %17 to i64*, !insn.addr !108
  %19 = load i64, i64* %18, align 8, !insn.addr !108
  %20 = inttoptr i64 %19 to i64*, !insn.addr !109
  call void @free(i64* %20), !insn.addr !109
  %21 = inttoptr i64 %0 to i64*, !insn.addr !110
  call void @free(i64* %21), !insn.addr !110
  ret i64 0, !insn.addr !111

; uselistorder directives
  uselistorder i64 %0, { 1, 0, 3, 2, 4, 5, 6, 7, 8, 9 }
  uselistorder void (i64*)* @free, { 2, 1, 0, 3 }
  uselistorder i64 8, { 2, 3, 4, 5, 1, 6, 7, 8, 9, 0, 10, 11 }
  uselistorder i8* getelementptr inbounds ([38 x i8], [38 x i8]* @global_var_2030, i64 0, i64 0), { 1, 0 }
  uselistorder i32 (i8*, ...)* @printf, { 3, 2, 1, 0, 4 }
  uselistorder i64 0, { 3, 8, 9, 10, 11, 15, 14, 6, 0, 12, 1, 7, 16, 5, 17, 4, 2, 18, 13 }
  uselistorder i32 0, { 1, 2, 0 }
  uselistorder i64 (i64, i64)* @search_value, { 1, 0 }
  uselistorder i64 (i64, i64)* @insert_value, { 4, 3, 2, 1, 0 }
  uselistorder i64 1, { 4, 0, 3, 1, 2 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_1538:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !112

; uselistorder directives
  uselistorder i32 1, { 4, 9, 8, 7, 6, 5, 3, 11, 10, 2, 1, 12, 0, 14, 13 }
}

declare void @free(i64*) local_unnamed_addr

declare i32 @printf(i8*, ...) local_unnamed_addr

declare i64* @malloc(i32) local_unnamed_addr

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
!6 = !{i64 4196}
!7 = !{i64 4212}
!8 = !{i64 4228}
!9 = !{i64 4244}
!10 = !{i64 4287}
!11 = !{i64 4293}
!12 = !{i64 4344}
!13 = !{i64 4408}
!14 = !{i64 4420}
!15 = !{i64 4427}
!16 = !{i64 4430}
!17 = !{i64 4441}
!18 = !{i64 4443}
!19 = !{i64 4450}
!20 = !{i64 4455}
!21 = !{i64 4460}
!22 = !{i64 4468}
!23 = !{i64 4472}
!24 = !{i64 4484}
!25 = !{i64 4505}
!26 = !{i64 4513}
!27 = !{i64 4529}
!28 = !{i64 4539}
!29 = !{i64 4548}
!30 = !{i64 4549}
!31 = !{i64 4561}
!32 = !{i64 4569}
!33 = !{i64 4585}
!34 = !{i64 4599}
!35 = !{i64 4611}
!36 = !{i64 4662}
!37 = !{i64 4645}
!38 = !{i64 4638}
!39 = !{i64 4642}
!40 = !{i64 4669}
!41 = !{i64 4687}
!42 = !{i64 4688}
!43 = !{i64 4691}
!44 = !{i64 4694}
!45 = !{i64 4724}
!46 = !{i64 4726}
!47 = !{i64 4728}
!48 = !{i64 4740}
!49 = !{i64 4750}
!50 = !{i64 4754}
!51 = !{i64 4757}
!52 = !{i64 4790}
!53 = !{i64 4795}
!54 = !{i64 4804}
!55 = !{i64 4805}
!56 = !{i64 4833}
!57 = !{i64 4835}
!58 = !{i64 4837}
!59 = !{i64 4849}
!60 = !{i64 4859}
!61 = !{i64 4863}
!62 = !{i64 4905}
!63 = !{i64 4910}
!64 = !{i64 4881}
!65 = !{i64 4879}
!66 = !{i64 4884}
!67 = !{i64 4897}
!68 = !{i64 4918}
!69 = !{i64 4919}
!70 = !{i64 4947}
!71 = !{i64 4949}
!72 = !{i64 4951}
!73 = !{i64 4963}
!74 = !{i64 4973}
!75 = !{i64 5099}
!76 = !{i64 5104}
!77 = !{i64 5003}
!78 = !{i64 5001}
!79 = !{i64 5006}
!80 = !{i64 5008}
!81 = !{i64 5013}
!82 = !{i64 5044}
!83 = !{i64 5047}
!84 = !{i64 5061}
!85 = !{i64 5072}
!86 = !{i64 5077}
!87 = !{i64 5091}
!88 = !{i64 5107}
!89 = !{i64 5125}
!90 = !{i64 5146}
!91 = !{i64 5163}
!92 = !{i64 5180}
!93 = !{i64 5197}
!94 = !{i64 5214}
!95 = !{i64 5238}
!96 = !{i64 5243}
!97 = !{i64 5245}
!98 = !{i64 5267}
!99 = !{i64 5272}
!100 = !{i64 5294}
!101 = !{i64 5318}
!102 = !{i64 5335}
!103 = !{i64 5340}
!104 = !{i64 5342}
!105 = !{i64 5364}
!106 = !{i64 5369}
!107 = !{i64 5391}
!108 = !{i64 5400}
!109 = !{i64 5407}
!110 = !{i64 5419}
!111 = !{i64 5430}
!112 = !{i64 5444}
