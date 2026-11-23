source_filename = "test"
target datalayout = "e-m:e-p:64:64-i64:64-f80:128-n8:16:32:64-S128"

@global_var_4010 = global i64 0
@global_var_2004 = constant [14 x i8] c"voltage = %d\0A\00"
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

define i32 @function_1070(i8* %format, ...) local_unnamed_addr {
dec_label_pc_1070:
  %0 = call i32 (i8*, ...) @printf(i8* %format), !insn.addr !7
  ret i32 %0, !insn.addr !7
}

define i64* @function_1080(i32 %size) local_unnamed_addr {
dec_label_pc_1080:
  %0 = call i64* @malloc(i32 %size), !insn.addr !8
  ret i64* %0, !insn.addr !8
}

define i64* @function_1090(i64* %ptr, i32 %size) local_unnamed_addr {
dec_label_pc_1090:
  %0 = call i64* @realloc(i64* %ptr, i32 %size), !insn.addr !9
  ret i64* %0, !insn.addr !9
}

define i64 @_start(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4, i64 %arg5, i64 %arg6) local_unnamed_addr {
dec_label_pc_10a0:
  %stack_var_8 = alloca i64, align 8
  %0 = trunc i64 %arg6 to i32, !insn.addr !10
  %1 = bitcast i64* %stack_var_8 to i8**, !insn.addr !10
  %2 = inttoptr i64 %arg3 to void ()*, !insn.addr !10
  %3 = call i32 @__libc_start_main(i64 5474, i32 %0, i8** nonnull %1, void ()* null, void ()* null, void ()* %2), !insn.addr !10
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

define i64 @create_vector(i64 %arg1) local_unnamed_addr {
dec_label_pc_1189:
  %0 = trunc i64 %arg1 to i32, !insn.addr !25
  %1 = call i64* @malloc(i32 16), !insn.addr !26
  %2 = ptrtoint i64* %1 to i64, !insn.addr !26
  %3 = bitcast i64* %1 to i32*, !insn.addr !27
  store i32 %0, i32* %3, align 4, !insn.addr !27
  %4 = add i64 %2, 4, !insn.addr !28
  %5 = inttoptr i64 %4 to i32*, !insn.addr !28
  store i32 0, i32* %5, align 4, !insn.addr !28
  %6 = add i64 %2, 8, !insn.addr !29
  %7 = inttoptr i64 %6 to i64*, !insn.addr !29
  store i64 0, i64* %7, align 8, !insn.addr !29
  ret i64 %2, !insn.addr !30
}

define i64 @add_net(i64 %arg1, i64 %arg2, i64 %arg3, i64 %arg4) local_unnamed_addr {
dec_label_pc_11cc:
  %0 = alloca i64
  %rdi = alloca i64, align 8
  %1 = load i64, i64* %0
  %2 = trunc i64 %arg2 to i32, !insn.addr !31
  %3 = trunc i64 %arg3 to i32, !insn.addr !32
  %4 = trunc i64 %arg4 to i32, !insn.addr !33
  %5 = call i64* @malloc(i32 28), !insn.addr !34
  %6 = ptrtoint i64* %5 to i64, !insn.addr !34
  %7 = bitcast i64* %rdi to i32*
  %8 = trunc i64 %1 to i32
  %9 = bitcast i64* %5 to i32*, !insn.addr !35
  store i32 %8, i32* %9, align 4, !insn.addr !35
  %10 = add i64 %6, 4, !insn.addr !36
  %11 = inttoptr i64 %10 to i32*, !insn.addr !36
  store i32 %2, i32* %11, align 4, !insn.addr !36
  %12 = add i64 %6, 8, !insn.addr !37
  %13 = inttoptr i64 %12 to i32*, !insn.addr !37
  store i32 %3, i32* %13, align 4, !insn.addr !37
  %14 = add i64 %6, 12, !insn.addr !38
  %15 = inttoptr i64 %14 to i32*, !insn.addr !38
  store i32 %4, i32* %15, align 4, !insn.addr !38
  %16 = add i64 %6, 16, !insn.addr !39
  %17 = inttoptr i64 %16 to i32*, !insn.addr !39
  store i32 0, i32* %17, align 4, !insn.addr !39
  %18 = add i64 %6, 20, !insn.addr !40
  %19 = inttoptr i64 %18 to i32*, !insn.addr !40
  store i32 0, i32* %19, align 4, !insn.addr !40
  %20 = add i64 %6, 24, !insn.addr !41
  %21 = inttoptr i64 %20 to i32*, !insn.addr !41
  store i32 0, i32* %21, align 4, !insn.addr !41
  %22 = load i32, i32* %7, align 8, !insn.addr !42
  %23 = mul i32 %22, 28
  %24 = add i32 %23, 28, !insn.addr !43
  %25 = add i64 %arg1, 8, !insn.addr !44
  %26 = inttoptr i64 %25 to i64*, !insn.addr !44
  %27 = load i64, i64* %26, align 8, !insn.addr !44
  %28 = inttoptr i64 %27 to i64*, !insn.addr !45
  %29 = call i64* @realloc(i64* %28, i32 %24), !insn.addr !45
  %30 = ptrtoint i64* %29 to i64, !insn.addr !45
  store i64 %30, i64* %26, align 8, !insn.addr !46
  %31 = load i32, i32* %7, align 8, !insn.addr !47
  %32 = sext i32 %31 to i64, !insn.addr !48
  %33 = mul nsw i64 %32, 28, !insn.addr !49
  %34 = add i64 %33, %30, !insn.addr !50
  %35 = load i64, i64* %5, align 8, !insn.addr !51
  %36 = inttoptr i64 %12 to i64*, !insn.addr !52
  %37 = load i64, i64* %36, align 8, !insn.addr !52
  %38 = inttoptr i64 %34 to i64*, !insn.addr !53
  store i64 %35, i64* %38, align 8, !insn.addr !53
  %39 = add i64 %34, 8, !insn.addr !54
  %40 = inttoptr i64 %39 to i64*, !insn.addr !54
  store i64 %37, i64* %40, align 8, !insn.addr !54
  %41 = inttoptr i64 %14 to i64*, !insn.addr !55
  %42 = load i64, i64* %41, align 8, !insn.addr !55
  %43 = inttoptr i64 %18 to i64*, !insn.addr !56
  %44 = load i64, i64* %43, align 8, !insn.addr !56
  %45 = add i64 %34, 12, !insn.addr !57
  %46 = inttoptr i64 %45 to i64*, !insn.addr !57
  store i64 %42, i64* %46, align 8, !insn.addr !57
  %47 = add i64 %34, 20, !insn.addr !58
  %48 = inttoptr i64 %47 to i64*, !insn.addr !58
  store i64 %44, i64* %48, align 8, !insn.addr !58
  %49 = load i32, i32* %7, align 8, !insn.addr !59
  %50 = add i32 %49, 1, !insn.addr !60
  %51 = inttoptr i64 %arg1 to i32*, !insn.addr !61
  store i32 %50, i32* %51, align 4, !insn.addr !61
  ret i64 %arg1, !insn.addr !62

; uselistorder directives
  uselistorder i64 %34, { 3, 2, 1, 0 }
  uselistorder i64* (i32)* @malloc, { 1, 0, 2 }
  uselistorder i64 %arg1, { 1, 0, 2 }
}

define i64 @set_net_value(i64 %arg1, i64 %arg2, i64 %arg3) local_unnamed_addr {
dec_label_pc_12cd:
  %0 = trunc i64 %arg3 to i32, !insn.addr !63
  %1 = add i64 %arg1, 8, !insn.addr !64
  %2 = inttoptr i64 %1 to i64*, !insn.addr !64
  %3 = load i64, i64* %2, align 8, !insn.addr !64
  %sext = mul i64 %arg2, 4294967296
  %4 = ashr exact i64 %sext, 32, !insn.addr !65
  %5 = ashr exact i64 %sext, 29, !insn.addr !66
  %6 = sub nsw i64 %5, %4, !insn.addr !67
  %7 = mul i64 %6, 4, !insn.addr !68
  %8 = add i64 %3, %7, !insn.addr !69
  %9 = add i64 %8, 16, !insn.addr !70
  %10 = inttoptr i64 %9 to i32*, !insn.addr !70
  store i32 %0, i32* %10, align 4, !insn.addr !70
  %11 = add i64 %8, 20, !insn.addr !71
  %12 = inttoptr i64 %11 to i32*, !insn.addr !71
  store i32 %0, i32* %12, align 4, !insn.addr !71
  %13 = add i64 %8, 24, !insn.addr !72
  %14 = inttoptr i64 %13 to i32*, !insn.addr !72
  store i32 %0, i32* %14, align 4, !insn.addr !72
  ret i64 %8, !insn.addr !73

; uselistorder directives
  uselistorder i64 %8, { 1, 0, 2, 3 }
  uselistorder i64 %sext, { 1, 0 }
}

define i64 @update_voltage(i64 %arg1) local_unnamed_addr {
dec_label_pc_1323:
  %0 = alloca i64
  %.lcssa.reg2mem = alloca i64, !insn.addr !74
  %.reg2mem28 = alloca i32, !insn.addr !74
  %.reg2mem26 = alloca i32, !insn.addr !74
  %storemerge3.reg2mem = alloca i32, !insn.addr !74
  %.reg2mem24 = alloca i64, !insn.addr !74
  %.reg2mem22 = alloca i32, !insn.addr !74
  %.reg2mem20 = alloca i32, !insn.addr !74
  %storemerge14.reg2mem = alloca i32, !insn.addr !74
  %.reg2mem = alloca i64, !insn.addr !74
  %rdi = alloca i64, align 8
  %1 = load i64, i64* %0
  %2 = bitcast i64* %rdi to i32*
  %3 = trunc i64 %1 to i32
  %4 = icmp eq i32 %3, 0, !insn.addr !75
  br i1 %4, label %dec_label_pc_14c1, label %dec_label_pc_133b.lr.ph, !insn.addr !75

dec_label_pc_133b.lr.ph:                          ; preds = %dec_label_pc_1323
  %5 = add i64 %arg1, 8, !insn.addr !76
  %6 = inttoptr i64 %5 to i64*, !insn.addr !76
  store i64 0, i64* %.reg2mem
  store i32 0, i32* %storemerge14.reg2mem
  br label %dec_label_pc_133b

dec_label_pc_133b:                                ; preds = %dec_label_pc_133b.lr.ph, %dec_label_pc_14ae
  %storemerge14.reload = load i32, i32* %storemerge14.reg2mem
  %.reload = load i64, i64* %.reg2mem
  %7 = load i64, i64* %6, align 8, !insn.addr !76
  %8 = mul nsw i64 %.reload, 28, !insn.addr !77
  %9 = add i64 %7, %8, !insn.addr !78
  %10 = add i64 %9, 4, !insn.addr !79
  %11 = inttoptr i64 %10 to i32*, !insn.addr !79
  %12 = load i32, i32* %11, align 4, !insn.addr !79
  %13 = icmp eq i32 %12, 0, !insn.addr !80
  %14 = icmp eq i1 %13, false, !insn.addr !81
  br i1 %14, label %dec_label_pc_1440, label %dec_label_pc_136d, !insn.addr !81

dec_label_pc_136d:                                ; preds = %dec_label_pc_133b
  %15 = add i64 %9, 16, !insn.addr !82
  %16 = inttoptr i64 %15 to i32*, !insn.addr !82
  %17 = load i32, i32* %16, align 4, !insn.addr !82
  %18 = icmp eq i32 %17, 0
  %.pre7 = add i64 %9, 20
  %.pre8 = inttoptr i64 %.pre7 to i32*
  %.pr = load i32, i32* %.pre8, align 4
  %19 = icmp eq i32 %.pr, 0
  br i1 %18, label %dec_label_pc_13ac, label %dec_label_pc_1378, !insn.addr !83

dec_label_pc_1378:                                ; preds = %dec_label_pc_136d
  br i1 %19, label %dec_label_pc_13eb, label %dec_label_pc_1383, !insn.addr !84

dec_label_pc_1383:                                ; preds = %dec_label_pc_1378
  %20 = mul i32 %.pr, %17, !insn.addr !85
  %21 = add i64 %9, 12, !insn.addr !86
  %22 = inttoptr i64 %21 to i32*, !insn.addr !86
  %23 = load i32, i32* %22, align 4, !insn.addr !86
  %24 = ashr i32 %20, 31, !insn.addr !87
  %25 = zext i32 %20 to i64, !insn.addr !88
  %26 = zext i32 %24 to i64, !insn.addr !88
  %27 = mul i64 %26, 4294967296, !insn.addr !88
  %28 = or i64 %27, %25, !insn.addr !88
  %29 = zext i32 %23 to i64, !insn.addr !88
  %30 = sdiv i64 %28, %29, !insn.addr !88
  %31 = trunc i64 %30 to i32, !insn.addr !88
  %32 = add i64 %9, 24, !insn.addr !89
  %33 = inttoptr i64 %32 to i32*, !insn.addr !89
  store i32 %31, i32* %33, align 4, !insn.addr !89
  br label %dec_label_pc_14ae, !insn.addr !90

dec_label_pc_13ac:                                ; preds = %dec_label_pc_136d
  br i1 %19, label %dec_label_pc_13eb, label %dec_label_pc_13b7, !insn.addr !91

dec_label_pc_13b7:                                ; preds = %dec_label_pc_13ac
  %34 = add i64 %9, 24
  %35 = inttoptr i64 %34 to i32*
  %36 = load i32, i32* %35, align 4
  %37 = icmp eq i32 %36, 0, !insn.addr !92
  br i1 %37, label %dec_label_pc_14ae, label %dec_label_pc_13c2, !insn.addr !93

dec_label_pc_13c2:                                ; preds = %dec_label_pc_13b7
  %38 = mul i32 %36, %.pr, !insn.addr !94
  %39 = add i64 %9, 12, !insn.addr !95
  %40 = inttoptr i64 %39 to i32*, !insn.addr !95
  %41 = load i32, i32* %40, align 4, !insn.addr !95
  %42 = ashr i32 %38, 31, !insn.addr !96
  %43 = zext i32 %38 to i64, !insn.addr !97
  %44 = zext i32 %42 to i64, !insn.addr !97
  %45 = mul i64 %44, 4294967296, !insn.addr !97
  %46 = or i64 %45, %43, !insn.addr !97
  %47 = zext i32 %41 to i64, !insn.addr !97
  %48 = sdiv i64 %46, %47, !insn.addr !97
  %49 = trunc i64 %48 to i32, !insn.addr !97
  store i32 %49, i32* %16, align 4, !insn.addr !98
  br label %dec_label_pc_14ae, !insn.addr !99

dec_label_pc_13eb:                                ; preds = %dec_label_pc_1378, %dec_label_pc_13ac
  %.pre10 = add i64 %9, 24, !insn.addr !100
  %.pre12 = inttoptr i64 %.pre10 to i32*, !insn.addr !100
  %.pr16 = load i32, i32* %.pre12, align 4
  %50 = icmp eq i32 %.pr16, 0, !insn.addr !101
  br i1 %50, label %dec_label_pc_1415, label %dec_label_pc_13f6, !insn.addr !102

dec_label_pc_13f6:                                ; preds = %dec_label_pc_13eb
  %51 = add i64 %9, 12, !insn.addr !103
  %52 = inttoptr i64 %51 to i32*, !insn.addr !103
  %53 = load i32, i32* %52, align 4, !insn.addr !103
  %54 = ashr i32 %.pr16, 31, !insn.addr !104
  %55 = zext i32 %.pr16 to i64, !insn.addr !105
  %56 = zext i32 %54 to i64, !insn.addr !105
  %57 = mul i64 %56, 4294967296, !insn.addr !105
  %58 = or i64 %57, %55, !insn.addr !105
  %59 = zext i32 %53 to i64, !insn.addr !105
  %60 = sdiv i64 %58, %59, !insn.addr !105
  %61 = trunc i64 %60 to i32, !insn.addr !105
  store i32 %61, i32* %16, align 4, !insn.addr !106
  br label %dec_label_pc_14ae, !insn.addr !107

dec_label_pc_1415:                                ; preds = %dec_label_pc_13eb
  br i1 %18, label %dec_label_pc_14ae, label %dec_label_pc_1424, !insn.addr !108

dec_label_pc_1424:                                ; preds = %dec_label_pc_1415
  %62 = add i64 %9, 12, !insn.addr !109
  %63 = inttoptr i64 %62 to i32*, !insn.addr !109
  %64 = load i32, i32* %63, align 4, !insn.addr !109
  %65 = ashr i32 %17, 31, !insn.addr !110
  %66 = zext i32 %17 to i64, !insn.addr !111
  %67 = zext i32 %65 to i64, !insn.addr !111
  %68 = mul i64 %67, 4294967296, !insn.addr !111
  %69 = or i64 %68, %66, !insn.addr !111
  %70 = zext i32 %64 to i64, !insn.addr !111
  %71 = sdiv i64 %69, %70, !insn.addr !111
  %72 = trunc i64 %71 to i32, !insn.addr !111
  store i32 %72, i32* %.pre8, align 4, !insn.addr !112
  br label %dec_label_pc_14ae, !insn.addr !113

dec_label_pc_1440:                                ; preds = %dec_label_pc_133b
  %73 = icmp eq i32 %12, 1, !insn.addr !114
  %74 = icmp eq i1 %73, false, !insn.addr !115
  br i1 %74, label %dec_label_pc_14ae, label %dec_label_pc_144c, !insn.addr !115

dec_label_pc_144c:                                ; preds = %dec_label_pc_1440
  %75 = add i64 %9, 16, !insn.addr !116
  %76 = inttoptr i64 %75 to i32*, !insn.addr !116
  %77 = load i32, i32* %76, align 4, !insn.addr !116
  %78 = icmp eq i32 %77, 0, !insn.addr !117
  br i1 %78, label %dec_label_pc_14ae, label %dec_label_pc_1457, !insn.addr !118

dec_label_pc_1457:                                ; preds = %dec_label_pc_144c
  %79 = add i64 %9, 12, !insn.addr !119
  %80 = inttoptr i64 %79 to i32*, !insn.addr !119
  %81 = load i32, i32* %80, align 4, !insn.addr !119
  %82 = add i32 %81, 1, !insn.addr !120
  %83 = icmp ult i32 %82, 3
  %84 = icmp eq i1 %83, false, !insn.addr !121
  %85 = select i1 %84, i32 0, i32 %81, !insn.addr !122
  %86 = zext i32 %77 to i64, !insn.addr !123
  %87 = sdiv i64 -1, %86, !insn.addr !123
  %88 = trunc i64 %87 to i32, !insn.addr !123
  %89 = add i32 %85, %88, !insn.addr !124
  %90 = mul i32 %89, %77, !insn.addr !125
  %91 = add i32 %90, 1, !insn.addr !126
  %92 = icmp ult i32 %91, 3
  %93 = icmp eq i1 %92, false, !insn.addr !127
  %94 = select i1 %93, i32 0, i32 %90, !insn.addr !128
  %95 = add i64 %9, 24, !insn.addr !129
  %96 = inttoptr i64 %95 to i32*, !insn.addr !129
  store i32 %94, i32* %96, align 4, !insn.addr !129
  br label %dec_label_pc_14ae, !insn.addr !129

dec_label_pc_14ae:                                ; preds = %dec_label_pc_13b7, %dec_label_pc_1457, %dec_label_pc_144c, %dec_label_pc_1440, %dec_label_pc_1424, %dec_label_pc_1415, %dec_label_pc_13f6, %dec_label_pc_13c2, %dec_label_pc_1383
  %97 = add i32 %storemerge14.reload, 1, !insn.addr !130
  %98 = load i32, i32* %2, align 8, !insn.addr !131
  %99 = zext i32 %98 to i64, !insn.addr !131
  %100 = sext i32 %97 to i64, !insn.addr !75
  %101 = icmp slt i64 %100, %99, !insn.addr !75
  store i64 %100, i64* %.reg2mem, !insn.addr !75
  store i32 %97, i32* %storemerge14.reg2mem, !insn.addr !75
  br i1 %101, label %dec_label_pc_133b, label %dec_label_pc_14c1, !insn.addr !75

dec_label_pc_14c1:                                ; preds = %dec_label_pc_14ae, %dec_label_pc_1323
  %102 = add i64 %arg1, 4, !insn.addr !132
  %103 = inttoptr i64 %102 to i32*, !insn.addr !132
  store i32 0, i32* %103, align 4, !insn.addr !132
  %104 = load i32, i32* %2, align 8, !insn.addr !133
  %105 = icmp eq i32 %104, 0, !insn.addr !134
  store i64 0, i64* %.lcssa.reg2mem, !insn.addr !134
  br i1 %105, label %dec_label_pc_155e, label %dec_label_pc_14d5.lr.ph, !insn.addr !134

dec_label_pc_14d5.lr.ph:                          ; preds = %dec_label_pc_14c1
  %106 = add i64 %arg1, 8, !insn.addr !135
  %107 = inttoptr i64 %106 to i64*, !insn.addr !135
  store i32 %104, i32* %.reg2mem20
  store i32 0, i32* %.reg2mem22
  store i64 0, i64* %.reg2mem24
  store i32 0, i32* %storemerge3.reg2mem
  br label %dec_label_pc_14d5

dec_label_pc_14d5:                                ; preds = %dec_label_pc_14d5.lr.ph, %dec_label_pc_154b
  %storemerge3.reload = load i32, i32* %storemerge3.reg2mem
  %.reload25 = load i64, i64* %.reg2mem24
  %.reload23 = load i32, i32* %.reg2mem22, !insn.addr !136
  %.reload21 = load i32, i32* %.reg2mem20
  %108 = load i64, i64* %107, align 8, !insn.addr !135
  %109 = mul nsw i64 %.reload25, 28, !insn.addr !137
  %110 = add i64 %108, %109, !insn.addr !138
  %111 = add i64 %110, 4, !insn.addr !139
  %112 = inttoptr i64 %111 to i32*, !insn.addr !139
  %113 = load i32, i32* %112, align 4, !insn.addr !139
  %114 = icmp eq i32 %113, 0, !insn.addr !140
  %115 = icmp eq i1 %114, false, !insn.addr !141
  store i32 %.reload21, i32* %.reg2mem26, !insn.addr !141
  store i32 %.reload23, i32* %.reg2mem28, !insn.addr !141
  br i1 %115, label %dec_label_pc_154b, label %dec_label_pc_1503, !insn.addr !141

dec_label_pc_1503:                                ; preds = %dec_label_pc_14d5
  %116 = add i64 %110, 16, !insn.addr !142
  %117 = inttoptr i64 %116 to i32*, !insn.addr !142
  %118 = load i32, i32* %117, align 4, !insn.addr !142
  %119 = add i64 %110, 20, !insn.addr !143
  %120 = inttoptr i64 %119 to i32*, !insn.addr !143
  %121 = load i32, i32* %120, align 4, !insn.addr !143
  %122 = mul i32 %121, %118, !insn.addr !144
  %123 = add i64 %110, 24, !insn.addr !145
  %124 = inttoptr i64 %123 to i32*, !insn.addr !145
  %125 = load i32, i32* %124, align 4, !insn.addr !145
  %126 = mul i32 %122, %125, !insn.addr !146
  %127 = add i32 %126, %.reload23, !insn.addr !147
  store i32 %127, i32* %103, align 4, !insn.addr !148
  %.pre = load i32, i32* %2, align 8
  store i32 %.pre, i32* %.reg2mem26, !insn.addr !149
  store i32 %127, i32* %.reg2mem28, !insn.addr !149
  br label %dec_label_pc_154b, !insn.addr !149

dec_label_pc_154b:                                ; preds = %dec_label_pc_14d5, %dec_label_pc_1503
  %.reload29 = load i32, i32* %.reg2mem28
  %.reload27 = load i32, i32* %.reg2mem26, !insn.addr !133
  %128 = add i32 %storemerge3.reload, 1, !insn.addr !150
  %129 = zext i32 %.reload27 to i64, !insn.addr !133
  %130 = sext i32 %128 to i64, !insn.addr !134
  %131 = icmp slt i64 %130, %129, !insn.addr !134
  store i32 %.reload27, i32* %.reg2mem20, !insn.addr !134
  store i32 %.reload29, i32* %.reg2mem22, !insn.addr !134
  store i64 %130, i64* %.reg2mem24, !insn.addr !134
  store i32 %128, i32* %storemerge3.reg2mem, !insn.addr !134
  store i64 %129, i64* %.lcssa.reg2mem, !insn.addr !134
  br i1 %131, label %dec_label_pc_14d5, label %dec_label_pc_155e, !insn.addr !134

dec_label_pc_155e:                                ; preds = %dec_label_pc_154b, %dec_label_pc_14c1
  %.lcssa.reload = load i64, i64* %.lcssa.reg2mem
  ret i64 %.lcssa.reload, !insn.addr !151

; uselistorder directives
  uselistorder i32 %.reload27, { 1, 0 }
  uselistorder i64 %110, { 0, 2, 1, 3 }
  uselistorder i32 %.reload23, { 1, 0 }
  uselistorder i32 %.pr16, { 2, 1, 0 }
  uselistorder i1 %19, { 1, 0 }
  uselistorder i32 %17, { 1, 2, 0, 3 }
  uselistorder i32* %16, { 1, 0, 2 }
  uselistorder i64 %9, { 8, 9, 10, 3, 2, 0, 5, 4, 6, 7, 1, 11, 12 }
  uselistorder i64* %.reg2mem, { 1, 0, 2 }
  uselistorder i32* %storemerge14.reg2mem, { 1, 0, 2 }
  uselistorder i32* %.reg2mem20, { 1, 0, 2 }
  uselistorder i32* %.reg2mem22, { 1, 0, 2 }
  uselistorder i64* %.reg2mem24, { 1, 0, 2 }
  uselistorder i32* %storemerge3.reg2mem, { 1, 0, 2 }
  uselistorder i64 24, { 1, 2, 0, 3, 4, 5, 6 }
  uselistorder i64 20, { 1, 0, 2, 3, 4 }
  uselistorder i1 false, { 2, 0, 1, 3, 4, 5 }
  uselistorder i64 28, { 1, 0, 2 }
  uselistorder i32 0, { 7, 0, 1, 3, 14, 5, 6, 8, 9, 10, 11, 12, 13, 2, 4, 15, 16, 17, 18 }
  uselistorder i64 %arg1, { 0, 2, 1 }
  uselistorder label %dec_label_pc_154b, { 1, 0 }
  uselistorder label %dec_label_pc_14d5, { 1, 0 }
  uselistorder label %dec_label_pc_14ae, { 1, 2, 3, 4, 5, 6, 7, 0, 8 }
  uselistorder label %dec_label_pc_13eb, { 1, 0 }
  uselistorder label %dec_label_pc_133b, { 1, 0 }
}

define i64 @main(i64 %argc, i8** %argv) local_unnamed_addr {
dec_label_pc_1562:
  %0 = call i64 @create_vector(i64 100), !insn.addr !152
  %1 = call i64 @add_net(i64 %0, i64 0, i64 0, i64 1), !insn.addr !153
  %2 = call i64 @add_net(i64 %0, i64 0, i64 0, i64 2), !insn.addr !154
  %3 = call i64 @add_net(i64 %0, i64 1, i64 0, i64 100), !insn.addr !155
  %4 = call i64 @set_net_value(i64 %0, i64 0, i64 5), !insn.addr !156
  %5 = call i64 @set_net_value(i64 %0, i64 1, i64 3), !insn.addr !157
  %6 = call i64 @update_voltage(i64 %0), !insn.addr !158
  %7 = add i64 %0, 4, !insn.addr !159
  %8 = inttoptr i64 %7 to i32*, !insn.addr !159
  %9 = load i32, i32* %8, align 4, !insn.addr !159
  %10 = zext i32 %9 to i64, !insn.addr !160
  %11 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([14 x i8], [14 x i8]* @global_var_2004, i64 0, i64 0), i64 %10), !insn.addr !161
  ret i64 0, !insn.addr !162

; uselistorder directives
  uselistorder i64 4, { 1, 2, 4, 3, 0, 5, 6 }
  uselistorder i64 (i64, i64, i64)* @set_net_value, { 1, 0 }
  uselistorder i64 (i64, i64, i64, i64)* @add_net, { 2, 1, 0 }
  uselistorder i64 0, { 4, 6, 7, 8, 9, 11, 10, 13, 12, 1, 0, 2, 15, 16, 5, 3, 17, 14 }
}

define i64 @_fini() local_unnamed_addr {
dec_label_pc_162c:
  %0 = alloca i64
  %1 = load i64, i64* %0
  ret i64 %1, !insn.addr !163

; uselistorder directives
  uselistorder i32 1, { 3, 19, 20, 21, 22, 14, 17, 12, 11, 10, 9, 8, 7, 6, 5, 4, 2, 15, 16, 1, 0, 18, 13 }
}

declare i32 @printf(i8*, ...) local_unnamed_addr

declare i64* @malloc(i32) local_unnamed_addr

declare i64* @realloc(i64*, i32) local_unnamed_addr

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
!25 = !{i64 4501}
!26 = !{i64 4509}
!27 = !{i64 4525}
!28 = !{i64 4531}
!29 = !{i64 4542}
!30 = !{i64 4555}
!31 = !{i64 4572}
!32 = !{i64 4575}
!33 = !{i64 4578}
!34 = !{i64 4586}
!35 = !{i64 4605}
!36 = !{i64 4614}
!37 = !{i64 4624}
!38 = !{i64 4634}
!39 = !{i64 4641}
!40 = !{i64 4652}
!41 = !{i64 4663}
!42 = !{i64 4674}
!43 = !{i64 4692}
!44 = !{i64 4703}
!45 = !{i64 4713}
!46 = !{i64 4722}
!47 = !{i64 4738}
!48 = !{i64 4740}
!49 = !{i64 4753}
!50 = !{i64 4757}
!51 = !{i64 4765}
!52 = !{i64 4768}
!53 = !{i64 4772}
!54 = !{i64 4775}
!55 = !{i64 4779}
!56 = !{i64 4783}
!57 = !{i64 4787}
!58 = !{i64 4791}
!59 = !{i64 4799}
!60 = !{i64 4801}
!61 = !{i64 4808}
!62 = !{i64 4812}
!63 = !{i64 4828}
!64 = !{i64 4835}
!65 = !{i64 4842}
!66 = !{i64 4848}
!67 = !{i64 4852}
!68 = !{i64 4855}
!69 = !{i64 4859}
!70 = !{i64 4873}
!71 = !{i64 4883}
!72 = !{i64 4893}
!73 = !{i64 4898}
!74 = !{i64 4899}
!75 = !{i64 5307}
!76 = !{i64 4927}
!77 = !{i64 4947}
!78 = !{i64 4951}
!79 = !{i64 4962}
!80 = !{i64 4965}
!81 = !{i64 4967}
!82 = !{i64 4977}
!83 = !{i64 4982}
!84 = !{i64 4993}
!85 = !{i64 5009}
!86 = !{i64 5016}
!87 = !{i64 5019}
!88 = !{i64 5020}
!89 = !{i64 5028}
!90 = !{i64 5031}
!91 = !{i64 5045}
!92 = !{i64 5054}
!93 = !{i64 5056}
!94 = !{i64 5072}
!95 = !{i64 5079}
!96 = !{i64 5082}
!97 = !{i64 5083}
!98 = !{i64 5091}
!99 = !{i64 5094}
!100 = !{i64 5103}
!101 = !{i64 5106}
!102 = !{i64 5108}
!103 = !{i64 5121}
!104 = !{i64 5124}
!105 = !{i64 5125}
!106 = !{i64 5133}
!107 = !{i64 5136}
!108 = !{i64 5150}
!109 = !{i64 5167}
!110 = !{i64 5170}
!111 = !{i64 5171}
!112 = !{i64 5179}
!113 = !{i64 5182}
!114 = !{i64 5191}
!115 = !{i64 5194}
!116 = !{i64 5200}
!117 = !{i64 5203}
!118 = !{i64 5205}
!119 = !{i64 5218}
!120 = !{i64 5223}
!121 = !{i64 5237}
!122 = !{i64 5239}
!123 = !{i64 5257}
!124 = !{i64 5259}
!125 = !{i64 5261}
!126 = !{i64 5266}
!127 = !{i64 5280}
!128 = !{i64 5282}
!129 = !{i64 5291}
!130 = !{i64 5294}
!131 = !{i64 5302}
!132 = !{i64 5317}
!133 = !{i64 5459}
!134 = !{i64 5464}
!135 = !{i64 5337}
!136 = !{i64 5383}
!137 = !{i64 5357}
!138 = !{i64 5361}
!139 = !{i64 5372}
!140 = !{i64 5375}
!141 = !{i64 5377}
!142 = !{i64 5390}
!143 = !{i64 5397}
!144 = !{i64 5400}
!145 = !{i64 5407}
!146 = !{i64 5410}
!147 = !{i64 5413}
!148 = !{i64 5420}
!149 = !{i64 5423}
!150 = !{i64 5451}
!151 = !{i64 5473}
!152 = !{i64 5491}
!153 = !{i64 5522}
!154 = !{i64 5549}
!155 = !{i64 5576}
!156 = !{i64 5598}
!157 = !{i64 5620}
!158 = !{i64 5632}
!159 = !{i64 5641}
!160 = !{i64 5644}
!161 = !{i64 5661}
!162 = !{i64 5672}
!163 = !{i64 5688}
