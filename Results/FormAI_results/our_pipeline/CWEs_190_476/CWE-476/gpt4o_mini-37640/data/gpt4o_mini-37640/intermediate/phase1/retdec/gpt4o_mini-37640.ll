source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

@global_var_4010 = global i64 0
@global_var_2004 = constant [6 x i8] c"clear\00"
@global_var_200a = constant [4 x i8] c"%c \00"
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

define void @function_1090(i64* %d) local_unnamed_addr {
dec_label_pc_1090:
  call void @__cxa_finalize(i64* %d), !insn.addr !6
  ret void, !insn.addr !6
}

define void @function_10a0(i64* %ptr) local_unnamed_addr {
dec_label_pc_10a0:
  call void @free(i64* %ptr), !insn.addr !7
  ret void, !insn.addr !7
}

define i32 @function_10b0(i32 %c) local_unnamed_addr {
dec_label_pc_10b0:
  %0 = call i32 @putchar(i32 %c), !insn.addr !8
  ret i32 %0, !insn.addr !8
}

define i32 @function_10c0(i8* %command) local_unnamed_addr {
dec_label_pc_10c0:
  %0 = call i32 @system(i8* %command), !insn.addr !9
  ret i32 %0, !insn.addr !9
}

define i32 @function_10d0(i8* %format, ...) local_unnamed_addr {
dec_label_pc_10d0:
  %0 = call i32 (i8*, ...) @printf(i8* %format), !insn.addr !10
  ret i32 %0, !insn.addr !10
}

define i64* @function_10e0(i32 %size) local_unnamed_addr {
dec_label_pc_10e0:
  %0 = call i64* @malloc(i32 %size), !insn.addr !11
  ret i64* %0, !insn.addr !11
}

define i32 @function_10f0(i32 %useconds) local_unnamed_addr {
dec_label_pc_10f0:
  %0 = call i32 @usleep(i32 %useconds), !insn.addr !12
  ret i32 %0, !insn.addr !12
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_1100:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !13
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !13
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !13
  %3 = call i32 @__libc_start_main(i64 5741, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !13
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

define i64 @initialize_grid(i64* %arg1) local_unnamed_addr {
dec_label_pc_11e9:
  %indvars.iv.reg2mem = alloca i64, !insn.addr !28
  %rdi.03.reg2mem = alloca i64, !insn.addr !28
  %indvars.iv5.reg2mem = alloca i64, !insn.addr !28
  %0 = call i64* @malloc(i32 160), !insn.addr !29
  %1 = ptrtoint i64* %0 to i64, !insn.addr !29
  store i64 %1, i64* %arg1, align 8, !insn.addr !30
  store i64 0, i64* %indvars.iv5.reg2mem
  store i64 160, i64* %rdi.03.reg2mem
  br label %dec_label_pc_1217

dec_label_pc_1217:                                ; preds = %dec_label_pc_126e, %dec_label_pc_11e9
  %rdi.03.reload = load i64, i64* %rdi.03.reg2mem
  %indvars.iv5.reload = load i64, i64* %indvars.iv5.reg2mem
  %2 = mul i64 %indvars.iv5.reload, 8, !insn.addr !31
  %3 = add nuw nsw i64 %2, %rdi.03.reload, !insn.addr !32
  %4 = call i64* @malloc(i32 20), !insn.addr !33
  %5 = ptrtoint i64* %4 to i64, !insn.addr !33
  %6 = inttoptr i64 %3 to i64*, !insn.addr !34
  store i64 %5, i64* %6, align 8, !insn.addr !34
  %7 = add nuw nsw i64 %2, 20, !insn.addr !35
  %8 = inttoptr i64 %7 to i64*, !insn.addr !36
  store i64 0, i64* %indvars.iv.reg2mem
  br label %dec_label_pc_1242

dec_label_pc_1242:                                ; preds = %dec_label_pc_1242, %dec_label_pc_1217
  %indvars.iv.reload = load i64, i64* %indvars.iv.reg2mem
  %9 = load i64, i64* %8, align 8, !insn.addr !36
  %10 = add i64 %9, %indvars.iv.reload, !insn.addr !37
  %11 = inttoptr i64 %10 to i8*, !insn.addr !38
  store i8 46, i8* %11, align 1, !insn.addr !38
  %indvars.iv.next = add nuw nsw i64 %indvars.iv.reload, 1
  %exitcond = icmp eq i64 %indvars.iv.next, 20
  store i64 %indvars.iv.next, i64* %indvars.iv.reg2mem, !insn.addr !39
  br i1 %exitcond, label %dec_label_pc_126e, label %dec_label_pc_1242, !insn.addr !39

dec_label_pc_126e:                                ; preds = %dec_label_pc_1242
  %indvars.iv.next6 = add nuw nsw i64 %indvars.iv5.reload, 1
  %exitcond7 = icmp eq i64 %indvars.iv.next6, 20
  store i64 %indvars.iv.next6, i64* %indvars.iv5.reg2mem, !insn.addr !40
  store i64 20, i64* %rdi.03.reg2mem, !insn.addr !40
  br i1 %exitcond7, label %dec_label_pc_1278, label %dec_label_pc_1217, !insn.addr !40

dec_label_pc_1278:                                ; preds = %dec_label_pc_126e
  ret i64 %10, !insn.addr !41

; uselistorder directives
  uselistorder i64* %indvars.iv5.reg2mem, { 1, 0, 2 }
  uselistorder i64* %rdi.03.reg2mem, { 1, 0, 2 }
  uselistorder i64* %indvars.iv.reg2mem, { 1, 0, 2 }
}

define i64 @free_grid(i64 %arg1) local_unnamed_addr {
dec_label_pc_1280:
  %rdi.01.reg2mem = alloca i64, !insn.addr !42
  %indvars.iv.reg2mem = alloca i64, !insn.addr !42
  store i64 0, i64* %indvars.iv.reg2mem
  store i64 %arg1, i64* %rdi.01.reg2mem
  br label %dec_label_pc_1299

dec_label_pc_1299:                                ; preds = %dec_label_pc_1299, %dec_label_pc_1280
  %rdi.01.reload = load i64, i64* %rdi.01.reg2mem
  %indvars.iv.reload = load i64, i64* %indvars.iv.reg2mem
  %0 = mul i64 %indvars.iv.reload, 8, !insn.addr !43
  %1 = add i64 %0, %rdi.01.reload, !insn.addr !44
  %2 = inttoptr i64 %1 to i64*, !insn.addr !45
  %3 = load i64, i64* %2, align 8, !insn.addr !45
  %4 = inttoptr i64 %3 to i64*
  call void @free(i64* %4), !insn.addr !46
  %indvars.iv.next = add nuw nsw i64 %indvars.iv.reload, 1
  %exitcond = icmp eq i64 %indvars.iv.next, 20
  store i64 %indvars.iv.next, i64* %indvars.iv.reg2mem, !insn.addr !47
  store i64 %3, i64* %rdi.01.reg2mem, !insn.addr !47
  br i1 %exitcond, label %dec_label_pc_12c2, label %dec_label_pc_1299, !insn.addr !47

dec_label_pc_12c2:                                ; preds = %dec_label_pc_1299
  call void @free(i64* %4), !insn.addr !48
  ret i64 ptrtoint (i32* @0 to i64), !insn.addr !49

; uselistorder directives
  uselistorder i64* %indvars.iv.reg2mem, { 1, 0, 2 }
  uselistorder i64* %rdi.01.reg2mem, { 1, 0, 2 }
}

define i64 @print_grid(i64* %arg1) local_unnamed_addr {
dec_label_pc_12d4:
  %rdi.14.reg2mem = alloca i64, !insn.addr !50
  %indvars.iv6.reg2mem = alloca i64, !insn.addr !50
  %rdi.02.reg2mem = alloca i64, !insn.addr !50
  %indvars.iv.reg2mem = alloca i64, !insn.addr !50
  %0 = call i32 @system(i8* getelementptr inbounds ([6 x i8], [6 x i8]* @global_var_2004, i64 0, i64 0)), !insn.addr !51
  store i64 0, i64* %indvars.iv6.reg2mem
  store i64 ptrtoint ([6 x i8]* @global_var_2004 to i64), i64* %rdi.14.reg2mem
  br label %dec_label_pc_1344.preheader

dec_label_pc_1305:                                ; preds = %dec_label_pc_1305, %dec_label_pc_1344.preheader
  %rdi.02.reload = load i64, i64* %rdi.02.reg2mem
  %indvars.iv.reload = load i64, i64* %indvars.iv.reg2mem
  %1 = add i64 %rdi.02.reload, %9, !insn.addr !52
  %2 = inttoptr i64 %1 to i64*, !insn.addr !53
  %3 = load i64, i64* %2, align 8, !insn.addr !53
  %4 = add i64 %3, %indvars.iv.reload, !insn.addr !54
  %5 = inttoptr i64 %4 to i8*, !insn.addr !55
  %6 = load i8, i8* %5, align 1, !insn.addr !55
  %7 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([4 x i8], [4 x i8]* @global_var_200a, i64 0, i64 0), i8 %6), !insn.addr !56
  %indvars.iv.next = add nuw nsw i64 %indvars.iv.reload, 1
  %exitcond = icmp eq i64 %indvars.iv.next, 20
  store i64 %indvars.iv.next, i64* %indvars.iv.reg2mem, !insn.addr !57
  store i64 ptrtoint ([4 x i8]* @global_var_200a to i64), i64* %rdi.02.reg2mem, !insn.addr !57
  br i1 %exitcond, label %dec_label_pc_134a, label %dec_label_pc_1305, !insn.addr !57

dec_label_pc_134a:                                ; preds = %dec_label_pc_1305
  %8 = call i32 @putchar(i32 10), !insn.addr !58
  %indvars.iv.next7 = add nuw nsw i64 %indvars.iv6.reload, 1
  %exitcond8 = icmp eq i64 %indvars.iv.next7, 20
  store i64 %indvars.iv.next7, i64* %indvars.iv6.reg2mem, !insn.addr !59
  store i64 10, i64* %rdi.14.reg2mem, !insn.addr !59
  br i1 %exitcond8, label %dec_label_pc_135e, label %dec_label_pc_1344.preheader, !insn.addr !59

dec_label_pc_1344.preheader:                      ; preds = %dec_label_pc_134a, %dec_label_pc_12d4
  %rdi.14.reload = load i64, i64* %rdi.14.reg2mem
  %indvars.iv6.reload = load i64, i64* %indvars.iv6.reg2mem
  %9 = mul i64 %indvars.iv6.reload, 8, !insn.addr !60
  store i64 0, i64* %indvars.iv.reg2mem
  store i64 %rdi.14.reload, i64* %rdi.02.reg2mem
  br label %dec_label_pc_1305

dec_label_pc_135e:                                ; preds = %dec_label_pc_134a
  %rax.0 = sext i32 %8 to i64
  ret i64 %rax.0, !insn.addr !61

; uselistorder directives
  uselistorder i64 %indvars.iv6.reload, { 1, 0 }
  uselistorder i64* %indvars.iv.reg2mem, { 2, 1, 0 }
  uselistorder i64* %rdi.02.reg2mem, { 2, 1, 0 }
  uselistorder [4 x i8]* @global_var_200a, { 1, 0 }
  uselistorder [6 x i8]* @global_var_2004, { 1, 0 }
  uselistorder label %dec_label_pc_1305, { 1, 0 }
}

define i64 @count_alive_neighbors(i64 %arg1, i64 %arg2, i32 %arg3) local_unnamed_addr {
dec_label_pc_1362:
  %stack_var_-28.27.reg2mem = alloca i32, !insn.addr !62
  %indvars.iv9.reg2mem = alloca i64, !insn.addr !62
  %stack_var_-28.0.reg2mem = alloca i32, !insn.addr !62
  %stack_var_-28.14.reg2mem = alloca i32, !insn.addr !62
  %indvars.iv.reg2mem = alloca i64, !insn.addr !62
  %0 = trunc i64 %arg2 to i32
  %1 = add i32 %0, 20
  %2 = add i32 %arg3, 20
  store i64 -1, i64* %indvars.iv9.reg2mem
  store i32 0, i32* %stack_var_-28.27.reg2mem
  br label %dec_label_pc_1444.preheader

dec_label_pc_1393:                                ; preds = %dec_label_pc_1440, %dec_label_pc_1444.preheader
  %stack_var_-28.14.reload = load i32, i32* %stack_var_-28.14.reg2mem
  %indvars.iv.reload = load i64, i64* %indvars.iv.reg2mem
  %3 = or i64 %indvars.iv.reload, %indvars.iv9.reload
  %4 = trunc i64 %3 to i32
  %5 = icmp eq i32 %4, 0
  store i32 %stack_var_-28.14.reload, i32* %stack_var_-28.0.reg2mem, !insn.addr !63
  br i1 %5, label %dec_label_pc_1440, label %dec_label_pc_13a3, !insn.addr !63

dec_label_pc_13a3:                                ; preds = %dec_label_pc_1393
  %6 = trunc i64 %indvars.iv.reload to i32
  %7 = add i32 %2, %6, !insn.addr !64
  %8 = srem i32 %7, 20
  %9 = load i64, i64* %22, align 8, !insn.addr !65
  %10 = sext i32 %8 to i64, !insn.addr !66
  %11 = add i64 %9, %10, !insn.addr !67
  %12 = inttoptr i64 %11 to i8*, !insn.addr !68
  %13 = load i8, i8* %12, align 1, !insn.addr !68
  %14 = icmp eq i8 %13, 79, !insn.addr !69
  %15 = zext i1 %14 to i32
  %spec.select = add i32 %stack_var_-28.14.reload, %15
  store i32 %spec.select, i32* %stack_var_-28.0.reg2mem
  br label %dec_label_pc_1440

dec_label_pc_1440:                                ; preds = %dec_label_pc_13a3, %dec_label_pc_1393
  %stack_var_-28.0.reload = load i32, i32* %stack_var_-28.0.reg2mem
  %indvars.iv.next = add nsw i64 %indvars.iv.reload, 1
  %exitcond = icmp eq i64 %indvars.iv.next, 2
  store i64 %indvars.iv.next, i64* %indvars.iv.reg2mem, !insn.addr !70
  store i32 %stack_var_-28.0.reload, i32* %stack_var_-28.14.reg2mem, !insn.addr !70
  br i1 %exitcond, label %dec_label_pc_144e, label %dec_label_pc_1393, !insn.addr !70

dec_label_pc_144e:                                ; preds = %dec_label_pc_1440
  %indvars.iv.next10 = add nsw i64 %indvars.iv9.reload, 1
  %exitcond11 = icmp eq i64 %indvars.iv.next10, 2
  store i64 %indvars.iv.next10, i64* %indvars.iv9.reg2mem, !insn.addr !71
  store i32 %stack_var_-28.0.reload, i32* %stack_var_-28.27.reg2mem, !insn.addr !71
  br i1 %exitcond11, label %dec_label_pc_145c, label %dec_label_pc_1444.preheader, !insn.addr !71

dec_label_pc_1444.preheader:                      ; preds = %dec_label_pc_144e, %dec_label_pc_1362
  %stack_var_-28.27.reload = load i32, i32* %stack_var_-28.27.reg2mem
  %indvars.iv9.reload = load i64, i64* %indvars.iv9.reg2mem
  %16 = trunc i64 %indvars.iv9.reload to i32
  %17 = add i32 %1, %16
  %18 = srem i32 %17, 20
  %19 = sext i32 %18 to i64
  %20 = mul i64 %19, 8
  %21 = add i64 %20, %arg1
  %22 = inttoptr i64 %21 to i64*
  store i64 -1, i64* %indvars.iv.reg2mem
  store i32 %stack_var_-28.27.reload, i32* %stack_var_-28.14.reg2mem
  br label %dec_label_pc_1393

dec_label_pc_145c:                                ; preds = %dec_label_pc_144e
  %23 = zext i32 %stack_var_-28.0.reload to i64, !insn.addr !72
  ret i64 %23, !insn.addr !73

; uselistorder directives
  uselistorder i64 %indvars.iv9.reload, { 1, 2, 0 }
  uselistorder i32 %stack_var_-28.0.reload, { 1, 0, 2 }
  uselistorder i32 %stack_var_-28.14.reload, { 1, 0 }
  uselistorder i64* %indvars.iv.reg2mem, { 2, 1, 0 }
  uselistorder i32* %stack_var_-28.14.reg2mem, { 2, 1, 0 }
  uselistorder i32 0, { 1, 0 }
  uselistorder i64 -1, { 1, 0 }
  uselistorder label %dec_label_pc_1393, { 1, 0 }
}

define i64 @update_grid(i64* %arg1) local_unnamed_addr {
dec_label_pc_1461:
  %rdi.26.reg2mem = alloca i64, !insn.addr !74
  %indvars.iv.reg2mem = alloca i64, !insn.addr !74
  %indvars.iv10.reg2mem = alloca i64, !insn.addr !74
  %indvars.iv13.reg2mem = alloca i64, !insn.addr !74
  %0 = ptrtoint i64* %arg1 to i64
  %1 = call i64* @malloc(i32 160), !insn.addr !75
  %2 = ptrtoint i64* %1 to i64, !insn.addr !75
  store i64 0, i64* %indvars.iv13.reg2mem
  br label %dec_label_pc_148c

dec_label_pc_148c:                                ; preds = %dec_label_pc_1573, %dec_label_pc_1461
  %indvars.iv13.reload = load i64, i64* %indvars.iv13.reg2mem
  %3 = mul i64 %indvars.iv13.reload, 8, !insn.addr !76
  %4 = add i64 %3, %2, !insn.addr !77
  %5 = call i64* @malloc(i32 20), !insn.addr !78
  %6 = ptrtoint i64* %5 to i64, !insn.addr !78
  %7 = inttoptr i64 %4 to i64*, !insn.addr !79
  store i64 %6, i64* %7, align 8, !insn.addr !79
  %8 = add i64 %3, %0
  %9 = inttoptr i64 %8 to i64*
  store i64 0, i64* %indvars.iv10.reg2mem
  br label %dec_label_pc_14ba

dec_label_pc_14ba:                                ; preds = %dec_label_pc_1565, %dec_label_pc_148c
  %indvars.iv10.reload = load i64, i64* %indvars.iv10.reg2mem
  %10 = trunc i64 %indvars.iv10.reload to i32
  %11 = call i64 @count_alive_neighbors(i64 %0, i64 %indvars.iv13.reload, i32 %10), !insn.addr !80
  %12 = trunc i64 %11 to i32, !insn.addr !81
  %13 = load i64, i64* %9, align 8, !insn.addr !82
  %14 = add i64 %13, %indvars.iv10.reload, !insn.addr !83
  %15 = inttoptr i64 %14 to i8*, !insn.addr !84
  %16 = load i8, i8* %15, align 1, !insn.addr !84
  %17 = icmp eq i8 %16, 79, !insn.addr !85
  %18 = icmp eq i1 %17, false, !insn.addr !86
  br i1 %18, label %dec_label_pc_1532, label %dec_label_pc_14f7, !insn.addr !86

dec_label_pc_14f7:                                ; preds = %dec_label_pc_14ba
  %19 = and i32 %12, -2
  %20 = icmp eq i32 %19, 2
  %21 = load i64, i64* %7, align 8, !insn.addr !87
  %22 = add i64 %21, %indvars.iv10.reload, !insn.addr !88
  %23 = select i1 %20, i8 79, i8 46, !insn.addr !89
  %24 = inttoptr i64 %22 to i8*, !insn.addr !89
  store i8 %23, i8* %24, align 1, !insn.addr !89
  br label %dec_label_pc_1565, !insn.addr !90

dec_label_pc_1532:                                ; preds = %dec_label_pc_14ba
  %25 = icmp eq i32 %12, 3, !insn.addr !91
  %26 = icmp eq i1 %25, false, !insn.addr !92
  %27 = load i64, i64* %7, align 8, !insn.addr !93
  %28 = add i64 %27, %indvars.iv10.reload, !insn.addr !94
  %29 = select i1 %26, i8 46, i8 79, !insn.addr !95
  %30 = inttoptr i64 %28 to i8*, !insn.addr !95
  store i8 %29, i8* %30, align 1, !insn.addr !95
  br label %dec_label_pc_1565, !insn.addr !95

dec_label_pc_1565:                                ; preds = %dec_label_pc_1532, %dec_label_pc_14f7
  %indvars.iv.next11 = add nuw nsw i64 %indvars.iv10.reload, 1
  %exitcond12 = icmp eq i64 %indvars.iv.next11, 20
  store i64 %indvars.iv.next11, i64* %indvars.iv10.reg2mem, !insn.addr !96
  br i1 %exitcond12, label %dec_label_pc_1573, label %dec_label_pc_14ba, !insn.addr !96

dec_label_pc_1573:                                ; preds = %dec_label_pc_1565
  %indvars.iv.next14 = add nuw nsw i64 %indvars.iv13.reload, 1
  %exitcond15 = icmp eq i64 %indvars.iv.next14, 20
  store i64 %indvars.iv.next14, i64* %indvars.iv13.reg2mem, !insn.addr !97
  store i64 0, i64* %indvars.iv.reg2mem, !insn.addr !97
  store i64 %0, i64* %rdi.26.reg2mem, !insn.addr !97
  br i1 %exitcond15, label %dec_label_pc_158a, label %dec_label_pc_148c, !insn.addr !97

dec_label_pc_158a:                                ; preds = %dec_label_pc_1573, %dec_label_pc_158a
  %rdi.26.reload = load i64, i64* %rdi.26.reg2mem
  %indvars.iv.reload = load i64, i64* %indvars.iv.reg2mem
  %31 = mul i64 %indvars.iv.reload, 8, !insn.addr !98
  %32 = add i64 %31, %rdi.26.reload, !insn.addr !99
  %33 = inttoptr i64 %32 to i64*, !insn.addr !100
  %34 = load i64, i64* %33, align 8, !insn.addr !100
  %35 = inttoptr i64 %34 to i64*, !insn.addr !101
  call void @free(i64* %35), !insn.addr !101
  %36 = add i64 %31, %2, !insn.addr !102
  %37 = add i64 %34, %31, !insn.addr !103
  %38 = inttoptr i64 %36 to i64*, !insn.addr !104
  %39 = load i64, i64* %38, align 8, !insn.addr !104
  %40 = inttoptr i64 %37 to i64*, !insn.addr !105
  store i64 %39, i64* %40, align 8, !insn.addr !105
  %indvars.iv.next = add nuw nsw i64 %indvars.iv.reload, 1
  %exitcond = icmp eq i64 %indvars.iv.next, 20
  store i64 %indvars.iv.next, i64* %indvars.iv.reg2mem, !insn.addr !106
  store i64 %34, i64* %rdi.26.reg2mem, !insn.addr !106
  br i1 %exitcond, label %dec_label_pc_15e2, label %dec_label_pc_158a, !insn.addr !106

dec_label_pc_15e2:                                ; preds = %dec_label_pc_158a
  call void @free(i64* %1), !insn.addr !107
  ret i64 ptrtoint (i32* @0 to i64), !insn.addr !108

; uselistorder directives
  uselistorder i64 %31, { 2, 1, 0 }
  uselistorder i32 %12, { 1, 0 }
  uselistorder i64 %indvars.iv10.reload, { 0, 4, 3, 2, 1 }
  uselistorder i64* %7, { 1, 0, 2 }
  uselistorder i64 %3, { 1, 0 }
  uselistorder i64 %0, { 0, 2, 1 }
  uselistorder i64* %indvars.iv13.reg2mem, { 1, 0, 2 }
  uselistorder i64* %indvars.iv10.reg2mem, { 1, 0, 2 }
  uselistorder i64* %indvars.iv.reg2mem, { 2, 0, 1 }
  uselistorder i64* %rdi.26.reg2mem, { 2, 0, 1 }
  uselistorder i64 ptrtoint (i32* @0 to i64), { 1, 2, 0 }
  uselistorder void (i64*)* @free, { 2, 3, 0, 1, 4 }
  uselistorder i64 20, { 3, 1, 2, 4, 5, 6, 0, 7, 8, 9 }
  uselistorder i32 20, { 4, 1, 0, 2, 3, 5 }
  uselistorder i64 0, { 0, 1, 2, 4, 10, 11, 3, 12, 13, 5, 6, 7, 15, 9, 8, 16, 14 }
  uselistorder i64* (i32)* @malloc, { 3, 2, 1, 0, 4 }
  uselistorder label %dec_label_pc_158a, { 1, 0 }
}

define i64 @seed_initial_pattern(i64* %arg1) local_unnamed_addr {
dec_label_pc_15f5:
  %0 = ptrtoint i64* %arg1 to i64
  %1 = add i64 %0, 8, !insn.addr !109
  %2 = inttoptr i64 %1 to i64*, !insn.addr !110
  %3 = load i64, i64* %2, align 8, !insn.addr !110
  %4 = add i64 %3, 2, !insn.addr !111
  %5 = inttoptr i64 %4 to i8*, !insn.addr !112
  store i8 79, i8* %5, align 1, !insn.addr !112
  %6 = add i64 %0, 16, !insn.addr !113
  %7 = inttoptr i64 %6 to i64*, !insn.addr !114
  %8 = load i64, i64* %7, align 8, !insn.addr !114
  %9 = add i64 %8, 3, !insn.addr !115
  %10 = inttoptr i64 %9 to i8*, !insn.addr !116
  store i8 79, i8* %10, align 1, !insn.addr !116
  %11 = add i64 %0, 24, !insn.addr !117
  %12 = inttoptr i64 %11 to i64*, !insn.addr !118
  %13 = load i64, i64* %12, align 8, !insn.addr !118
  %14 = add i64 %13, 1, !insn.addr !119
  %15 = inttoptr i64 %14 to i8*, !insn.addr !120
  store i8 79, i8* %15, align 1, !insn.addr !120
  %16 = load i64, i64* %12, align 8, !insn.addr !121
  %17 = add i64 %16, 2, !insn.addr !122
  %18 = inttoptr i64 %17 to i8*, !insn.addr !123
  store i8 79, i8* %18, align 1, !insn.addr !123
  %19 = load i64, i64* %12, align 8, !insn.addr !124
  %20 = add i64 %19, 3, !insn.addr !125
  %21 = inttoptr i64 %20 to i8*, !insn.addr !126
  store i8 79, i8* %21, align 1, !insn.addr !126
  ret i64 %20, !insn.addr !127

; uselistorder directives
  uselistorder i64 %20, { 1, 0 }
  uselistorder i64 1, { 10, 2, 0, 1, 3, 4, 5, 6, 7, 8, 9 }
  uselistorder i8 79, { 4, 5, 6, 7, 8, 0, 1, 2, 3 }
  uselistorder i64 2, { 2, 3, 0, 1 }
  uselistorder i64 8, { 6, 0, 1, 2, 3, 4, 5 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_166d:
  %stack_var_-24 = alloca i64, align 8
  %0 = call i64 @__readfsqword(i64 40), !insn.addr !128
  %1 = call i64 @initialize_grid(i64* nonnull %stack_var_-24), !insn.addr !129
  %2 = call i64 @seed_initial_pattern(i64* nonnull %stack_var_-24), !insn.addr !130
  br label %dec_label_pc_16a0, !insn.addr !130

dec_label_pc_16a0:                                ; preds = %dec_label_pc_16a0, %dec_label_pc_166d
  %3 = call i64 @print_grid(i64* nonnull %stack_var_-24), !insn.addr !131
  %4 = call i64 @update_grid(i64* nonnull %stack_var_-24), !insn.addr !132
  %5 = call i32 @usleep(i32 200000), !insn.addr !133
  br label %dec_label_pc_16a0, !insn.addr !134
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_16c8:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !135

; uselistorder directives
  uselistorder i32 1, { 1, 21, 5, 4, 3, 2, 10, 9, 8, 7, 6, 14, 13, 12, 11, 16, 15, 19, 18, 17, 0, 22, 20 }
}

declare void @free(i64*) local_unnamed_addr

declare i32 @putchar(i32) local_unnamed_addr

declare i32 @system(i8*) local_unnamed_addr

declare i32 @printf(i8*, ...) local_unnamed_addr

declare i64* @malloc(i32) local_unnamed_addr

declare i32 @usleep(i32) local_unnamed_addr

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
!30 = !{i64 4619}
!31 = !{i64 4644}
!32 = !{i64 4648}
!33 = !{i64 4657}
!34 = !{i64 4662}
!35 = !{i64 4691}
!36 = !{i64 4694}
!37 = !{i64 4702}
!38 = !{i64 4705}
!39 = !{i64 4716}
!40 = !{i64 4726}
!41 = !{i64 4735}
!42 = !{i64 4736}
!43 = !{i64 4774}
!44 = !{i64 4778}
!45 = !{i64 4781}
!46 = !{i64 4787}
!47 = !{i64 4800}
!48 = !{i64 4812}
!49 = !{i64 4819}
!50 = !{i64 4820}
!51 = !{i64 4846}
!52 = !{i64 4886}
!53 = !{i64 4889}
!54 = !{i64 4897}
!55 = !{i64 4900}
!56 = !{i64 4923}
!57 = !{i64 4936}
!58 = !{i64 4943}
!59 = !{i64 4956}
!60 = !{i64 4882}
!61 = !{i64 4961}
!62 = !{i64 4962}
!63 = !{i64 5015}
!64 = !{i64 5091}
!65 = !{i64 5159}
!66 = !{i64 5165}
!67 = !{i64 5167}
!68 = !{i64 5170}
!69 = !{i64 5173}
!70 = !{i64 5192}
!71 = !{i64 5206}
!72 = !{i64 5212}
!73 = !{i64 5216}
!74 = !{i64 5217}
!75 = !{i64 5239}
!76 = !{i64 5265}
!77 = !{i64 5277}
!78 = !{i64 5286}
!79 = !{i64 5291}
!80 = !{i64 5321}
!81 = !{i64 5326}
!82 = !{i64 5349}
!83 = !{i64 5357}
!84 = !{i64 5360}
!85 = !{i64 5363}
!86 = !{i64 5365}
!87 = !{i64 5411}
!88 = !{i64 5419}
!89 = !{i64 5422}
!90 = !{i64 5424}
!91 = !{i64 5426}
!92 = !{i64 5430}
!93 = !{i64 5464}
!94 = !{i64 5472}
!95 = !{i64 5475}
!96 = !{i64 5485}
!97 = !{i64 5499}
!98 = !{i64 5527}
!99 = !{i64 5531}
!100 = !{i64 5534}
!101 = !{i64 5540}
!102 = !{i64 5562}
!103 = !{i64 5583}
!104 = !{i64 5586}
!105 = !{i64 5589}
!106 = !{i64 5600}
!107 = !{i64 5609}
!108 = !{i64 5620}
!109 = !{i64 5640}
!110 = !{i64 5644}
!111 = !{i64 5647}
!112 = !{i64 5651}
!113 = !{i64 5661}
!114 = !{i64 5665}
!115 = !{i64 5668}
!116 = !{i64 5672}
!117 = !{i64 5682}
!118 = !{i64 5686}
!119 = !{i64 5689}
!120 = !{i64 5693}
!121 = !{i64 5707}
!122 = !{i64 5710}
!123 = !{i64 5714}
!124 = !{i64 5728}
!125 = !{i64 5731}
!126 = !{i64 5735}
!127 = !{i64 5740}
!128 = !{i64 5753}
!129 = !{i64 5775}
!130 = !{i64 5787}
!131 = !{i64 5799}
!132 = !{i64 5811}
!133 = !{i64 5821}
!134 = !{i64 5827}
!135 = !{i64 5844}
