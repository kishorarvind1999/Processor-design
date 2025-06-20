; ModuleID = './main.c'
source_filename = "./main.c"
target datalayout = "e-m:e-p:32:32-i64:64-n32-S128"
target triple = "riscv32-unknown-unknown"

@sbox = internal unnamed_addr constant [256 x i8] c"c|w{\F2ko\C50\01g+\FE\D7\ABv\CA\82\C9}\FAYG\F0\AD\D4\A2\AF\9C\A4r\C0\B7\FD\93&6?\F7\CC4\A5\E5\F1q\D81\15\04\C7#\C3\18\96\05\9A\07\12\80\E2\EB'\B2u\09\83,\1A\1BnZ\A0R;\D6\B3)\E3/\84S\D1\00\ED \FC\B1[j\CB\BE9JLX\CF\D0\EF\AA\FBCM3\85E\F9\02\7FP<\9F\A8Q\A3@\8F\92\9D8\F5\BC\B6\DA!\10\FF\F3\D2\CD\0C\13\EC_\97D\17\C4\A7~=d]\19s`\81O\DC\22*\90\88F\EE\B8\14\DE^\0B\DB\E02:\0AI\06$\\\C2\D3\ACb\91\95\E4y\E7\C87m\8D\D5N\A9lV\F4\EAez\AE\08\BAx%.\1C\A6\B4\C6\E8\DDt\1FK\BD\8B\8Ap>\B5fH\03\F6\0Ea5W\B9\86\C1\1D\9E\E1\F8\98\11i\D9\8E\94\9B\1E\87\E9\CEU(\DF\8C\A1\89\0D\BF\E6BhA\99-\0F\B0T\BB\16", align 1
@rcon = internal unnamed_addr constant [10 x i8] c"\01\02\04\08\10 @\80\1B6", align 1
@__const.main.plaintext = private unnamed_addr constant [16 x i8] c"Hello, World!000", align 1

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local void @expand_key(ptr noundef readonly captures(none) %0, ptr noundef captures(none) initializes((0, 16)) %1) local_unnamed_addr #0 {
  %3 = load i8, ptr %0, align 1, !tbaa !6
  store i8 %3, ptr %1, align 1, !tbaa !6
  %4 = getelementptr inbounds nuw i8, ptr %0, i32 1
  %5 = load i8, ptr %4, align 1, !tbaa !6
  %6 = getelementptr inbounds nuw i8, ptr %1, i32 1
  store i8 %5, ptr %6, align 1, !tbaa !6
  %7 = getelementptr inbounds nuw i8, ptr %0, i32 2
  %8 = load i8, ptr %7, align 1, !tbaa !6
  %9 = getelementptr inbounds nuw i8, ptr %1, i32 2
  store i8 %8, ptr %9, align 1, !tbaa !6
  %10 = getelementptr inbounds nuw i8, ptr %0, i32 3
  %11 = load i8, ptr %10, align 1, !tbaa !6
  %12 = getelementptr inbounds nuw i8, ptr %1, i32 3
  store i8 %11, ptr %12, align 1, !tbaa !6
  %13 = getelementptr inbounds nuw i8, ptr %0, i32 4
  %14 = load i8, ptr %13, align 1, !tbaa !6
  %15 = getelementptr inbounds nuw i8, ptr %1, i32 4
  store i8 %14, ptr %15, align 1, !tbaa !6
  %16 = getelementptr inbounds nuw i8, ptr %0, i32 5
  %17 = load i8, ptr %16, align 1, !tbaa !6
  %18 = getelementptr inbounds nuw i8, ptr %1, i32 5
  store i8 %17, ptr %18, align 1, !tbaa !6
  %19 = getelementptr inbounds nuw i8, ptr %0, i32 6
  %20 = load i8, ptr %19, align 1, !tbaa !6
  %21 = getelementptr inbounds nuw i8, ptr %1, i32 6
  store i8 %20, ptr %21, align 1, !tbaa !6
  %22 = getelementptr inbounds nuw i8, ptr %0, i32 7
  %23 = load i8, ptr %22, align 1, !tbaa !6
  %24 = getelementptr inbounds nuw i8, ptr %1, i32 7
  store i8 %23, ptr %24, align 1, !tbaa !6
  %25 = getelementptr inbounds nuw i8, ptr %0, i32 8
  %26 = load i8, ptr %25, align 1, !tbaa !6
  %27 = getelementptr inbounds nuw i8, ptr %1, i32 8
  store i8 %26, ptr %27, align 1, !tbaa !6
  %28 = getelementptr inbounds nuw i8, ptr %0, i32 9
  %29 = load i8, ptr %28, align 1, !tbaa !6
  %30 = getelementptr inbounds nuw i8, ptr %1, i32 9
  store i8 %29, ptr %30, align 1, !tbaa !6
  %31 = getelementptr inbounds nuw i8, ptr %0, i32 10
  %32 = load i8, ptr %31, align 1, !tbaa !6
  %33 = getelementptr inbounds nuw i8, ptr %1, i32 10
  store i8 %32, ptr %33, align 1, !tbaa !6
  %34 = getelementptr inbounds nuw i8, ptr %0, i32 11
  %35 = load i8, ptr %34, align 1, !tbaa !6
  %36 = getelementptr inbounds nuw i8, ptr %1, i32 11
  store i8 %35, ptr %36, align 1, !tbaa !6
  %37 = getelementptr inbounds nuw i8, ptr %0, i32 12
  %38 = load i8, ptr %37, align 1, !tbaa !6
  %39 = getelementptr inbounds nuw i8, ptr %1, i32 12
  store i8 %38, ptr %39, align 1, !tbaa !6
  %40 = getelementptr inbounds nuw i8, ptr %0, i32 13
  %41 = load i8, ptr %40, align 1, !tbaa !6
  %42 = getelementptr inbounds nuw i8, ptr %1, i32 13
  store i8 %41, ptr %42, align 1, !tbaa !6
  %43 = getelementptr inbounds nuw i8, ptr %0, i32 14
  %44 = load i8, ptr %43, align 1, !tbaa !6
  %45 = getelementptr inbounds nuw i8, ptr %1, i32 14
  store i8 %44, ptr %45, align 1, !tbaa !6
  %46 = getelementptr inbounds nuw i8, ptr %0, i32 15
  %47 = load i8, ptr %46, align 1, !tbaa !6
  %48 = getelementptr inbounds nuw i8, ptr %1, i32 15
  store i8 %47, ptr %48, align 1, !tbaa !6
  br label %49

49:                                               ; preds = %2, %80
  %50 = phi i32 [ %100, %80 ], [ 16, %2 ]
  %51 = getelementptr i8, ptr %1, i32 %50
  %52 = getelementptr i8, ptr %51, i32 -4
  %53 = load i8, ptr %52, align 1, !tbaa !6
  %54 = getelementptr i8, ptr %51, i32 -3
  %55 = load i8, ptr %54, align 1, !tbaa !6
  %56 = getelementptr i8, ptr %51, i32 -2
  %57 = load i8, ptr %56, align 1, !tbaa !6
  %58 = getelementptr i8, ptr %51, i32 -1
  %59 = load i8, ptr %58, align 1, !tbaa !6
  %60 = and i32 %50, 12
  %61 = icmp eq i32 %60, 0
  br i1 %61, label %62, label %80

62:                                               ; preds = %49
  %63 = zext i8 %55 to i32
  %64 = getelementptr inbounds nuw [256 x i8], ptr @sbox, i32 0, i32 %63
  %65 = load i8, ptr %64, align 1, !tbaa !6
  %66 = zext i8 %57 to i32
  %67 = getelementptr inbounds nuw [256 x i8], ptr @sbox, i32 0, i32 %66
  %68 = load i8, ptr %67, align 1, !tbaa !6
  %69 = zext i8 %59 to i32
  %70 = getelementptr inbounds nuw [256 x i8], ptr @sbox, i32 0, i32 %69
  %71 = load i8, ptr %70, align 1, !tbaa !6
  %72 = zext i8 %53 to i32
  %73 = getelementptr inbounds nuw [256 x i8], ptr @sbox, i32 0, i32 %72
  %74 = load i8, ptr %73, align 1, !tbaa !6
  %75 = lshr exact i32 %50, 4
  %76 = add nsw i32 %75, -1
  %77 = getelementptr inbounds [10 x i8], ptr @rcon, i32 0, i32 %76
  %78 = load i8, ptr %77, align 1, !tbaa !6
  %79 = xor i8 %78, %65
  br label %80

80:                                               ; preds = %62, %49
  %81 = phi i8 [ %74, %62 ], [ %59, %49 ]
  %82 = phi i8 [ %71, %62 ], [ %57, %49 ]
  %83 = phi i8 [ %68, %62 ], [ %55, %49 ]
  %84 = phi i8 [ %79, %62 ], [ %53, %49 ]
  %85 = getelementptr i8, ptr %51, i32 -16
  %86 = load i8, ptr %85, align 1, !tbaa !6
  %87 = xor i8 %86, %84
  store i8 %87, ptr %51, align 1, !tbaa !6
  %88 = getelementptr i8, ptr %51, i32 -15
  %89 = load i8, ptr %88, align 1, !tbaa !6
  %90 = xor i8 %89, %83
  %91 = getelementptr inbounds nuw i8, ptr %51, i32 1
  store i8 %90, ptr %91, align 1, !tbaa !6
  %92 = getelementptr i8, ptr %51, i32 -14
  %93 = load i8, ptr %92, align 1, !tbaa !6
  %94 = xor i8 %93, %82
  %95 = getelementptr inbounds nuw i8, ptr %51, i32 2
  store i8 %94, ptr %95, align 1, !tbaa !6
  %96 = getelementptr i8, ptr %51, i32 -13
  %97 = load i8, ptr %96, align 1, !tbaa !6
  %98 = xor i8 %97, %81
  %99 = getelementptr inbounds nuw i8, ptr %51, i32 3
  store i8 %98, ptr %99, align 1, !tbaa !6
  %100 = add nuw nsw i32 %50, 4
  %101 = icmp samesign ult i32 %50, 172
  br i1 %101, label %49, label %102, !llvm.loop !9

102:                                              ; preds = %80
  ret void
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(i64 immarg, ptr captures(none)) #1

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(i64 immarg, ptr captures(none)) #1

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite)
define dso_local void @add_round_key(ptr noundef captures(none) %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #2 {
  %3 = load i8, ptr %1, align 1, !tbaa !6
  %4 = load i8, ptr %0, align 1, !tbaa !6
  %5 = xor i8 %4, %3
  store i8 %5, ptr %0, align 1, !tbaa !6
  %6 = getelementptr inbounds nuw i8, ptr %1, i32 1
  %7 = load i8, ptr %6, align 1, !tbaa !6
  %8 = getelementptr inbounds nuw i8, ptr %0, i32 1
  %9 = load i8, ptr %8, align 1, !tbaa !6
  %10 = xor i8 %9, %7
  store i8 %10, ptr %8, align 1, !tbaa !6
  %11 = getelementptr inbounds nuw i8, ptr %1, i32 2
  %12 = load i8, ptr %11, align 1, !tbaa !6
  %13 = getelementptr inbounds nuw i8, ptr %0, i32 2
  %14 = load i8, ptr %13, align 1, !tbaa !6
  %15 = xor i8 %14, %12
  store i8 %15, ptr %13, align 1, !tbaa !6
  %16 = getelementptr inbounds nuw i8, ptr %1, i32 3
  %17 = load i8, ptr %16, align 1, !tbaa !6
  %18 = getelementptr inbounds nuw i8, ptr %0, i32 3
  %19 = load i8, ptr %18, align 1, !tbaa !6
  %20 = xor i8 %19, %17
  store i8 %20, ptr %18, align 1, !tbaa !6
  %21 = getelementptr inbounds nuw i8, ptr %1, i32 4
  %22 = load i8, ptr %21, align 1, !tbaa !6
  %23 = getelementptr inbounds nuw i8, ptr %0, i32 4
  %24 = load i8, ptr %23, align 1, !tbaa !6
  %25 = xor i8 %24, %22
  store i8 %25, ptr %23, align 1, !tbaa !6
  %26 = getelementptr inbounds nuw i8, ptr %1, i32 5
  %27 = load i8, ptr %26, align 1, !tbaa !6
  %28 = getelementptr inbounds nuw i8, ptr %0, i32 5
  %29 = load i8, ptr %28, align 1, !tbaa !6
  %30 = xor i8 %29, %27
  store i8 %30, ptr %28, align 1, !tbaa !6
  %31 = getelementptr inbounds nuw i8, ptr %1, i32 6
  %32 = load i8, ptr %31, align 1, !tbaa !6
  %33 = getelementptr inbounds nuw i8, ptr %0, i32 6
  %34 = load i8, ptr %33, align 1, !tbaa !6
  %35 = xor i8 %34, %32
  store i8 %35, ptr %33, align 1, !tbaa !6
  %36 = getelementptr inbounds nuw i8, ptr %1, i32 7
  %37 = load i8, ptr %36, align 1, !tbaa !6
  %38 = getelementptr inbounds nuw i8, ptr %0, i32 7
  %39 = load i8, ptr %38, align 1, !tbaa !6
  %40 = xor i8 %39, %37
  store i8 %40, ptr %38, align 1, !tbaa !6
  %41 = getelementptr inbounds nuw i8, ptr %1, i32 8
  %42 = load i8, ptr %41, align 1, !tbaa !6
  %43 = getelementptr inbounds nuw i8, ptr %0, i32 8
  %44 = load i8, ptr %43, align 1, !tbaa !6
  %45 = xor i8 %44, %42
  store i8 %45, ptr %43, align 1, !tbaa !6
  %46 = getelementptr inbounds nuw i8, ptr %1, i32 9
  %47 = load i8, ptr %46, align 1, !tbaa !6
  %48 = getelementptr inbounds nuw i8, ptr %0, i32 9
  %49 = load i8, ptr %48, align 1, !tbaa !6
  %50 = xor i8 %49, %47
  store i8 %50, ptr %48, align 1, !tbaa !6
  %51 = getelementptr inbounds nuw i8, ptr %1, i32 10
  %52 = load i8, ptr %51, align 1, !tbaa !6
  %53 = getelementptr inbounds nuw i8, ptr %0, i32 10
  %54 = load i8, ptr %53, align 1, !tbaa !6
  %55 = xor i8 %54, %52
  store i8 %55, ptr %53, align 1, !tbaa !6
  %56 = getelementptr inbounds nuw i8, ptr %1, i32 11
  %57 = load i8, ptr %56, align 1, !tbaa !6
  %58 = getelementptr inbounds nuw i8, ptr %0, i32 11
  %59 = load i8, ptr %58, align 1, !tbaa !6
  %60 = xor i8 %59, %57
  store i8 %60, ptr %58, align 1, !tbaa !6
  %61 = getelementptr inbounds nuw i8, ptr %1, i32 12
  %62 = load i8, ptr %61, align 1, !tbaa !6
  %63 = getelementptr inbounds nuw i8, ptr %0, i32 12
  %64 = load i8, ptr %63, align 1, !tbaa !6
  %65 = xor i8 %64, %62
  store i8 %65, ptr %63, align 1, !tbaa !6
  %66 = getelementptr inbounds nuw i8, ptr %1, i32 13
  %67 = load i8, ptr %66, align 1, !tbaa !6
  %68 = getelementptr inbounds nuw i8, ptr %0, i32 13
  %69 = load i8, ptr %68, align 1, !tbaa !6
  %70 = xor i8 %69, %67
  store i8 %70, ptr %68, align 1, !tbaa !6
  %71 = getelementptr inbounds nuw i8, ptr %1, i32 14
  %72 = load i8, ptr %71, align 1, !tbaa !6
  %73 = getelementptr inbounds nuw i8, ptr %0, i32 14
  %74 = load i8, ptr %73, align 1, !tbaa !6
  %75 = xor i8 %74, %72
  store i8 %75, ptr %73, align 1, !tbaa !6
  %76 = getelementptr inbounds nuw i8, ptr %1, i32 15
  %77 = load i8, ptr %76, align 1, !tbaa !6
  %78 = getelementptr inbounds nuw i8, ptr %0, i32 15
  %79 = load i8, ptr %78, align 1, !tbaa !6
  %80 = xor i8 %79, %77
  store i8 %80, ptr %78, align 1, !tbaa !6
  ret void
}

; Function Attrs: nounwind
define dso_local void @aes128_encrypt_block(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1, ptr noundef writeonly captures(none) %2) local_unnamed_addr #3 {
  %4 = load i32, ptr %0, align 1
  %5 = trunc i32 %4 to i8
  %6 = lshr i32 %4, 8
  %7 = trunc i32 %6 to i8
  %8 = lshr i32 %4, 16
  %9 = trunc i32 %8 to i8
  %10 = lshr i32 %4, 24
  %11 = trunc nuw i32 %10 to i8
  %12 = getelementptr inbounds nuw i8, ptr %0, i32 4
  %13 = load i32, ptr %12, align 1
  %14 = trunc i32 %13 to i8
  %15 = lshr i32 %13, 8
  %16 = trunc i32 %15 to i8
  %17 = lshr i32 %13, 16
  %18 = trunc i32 %17 to i8
  %19 = lshr i32 %13, 24
  %20 = trunc nuw i32 %19 to i8
  %21 = getelementptr inbounds nuw i8, ptr %0, i32 8
  %22 = load i32, ptr %21, align 1
  %23 = trunc i32 %22 to i8
  %24 = lshr i32 %22, 8
  %25 = trunc i32 %24 to i8
  %26 = lshr i32 %22, 16
  %27 = trunc i32 %26 to i8
  %28 = lshr i32 %22, 24
  %29 = trunc nuw i32 %28 to i8
  %30 = getelementptr inbounds nuw i8, ptr %0, i32 12
  %31 = load i32, ptr %30, align 1
  %32 = load i8, ptr %1, align 1, !tbaa !6
  %33 = xor i8 %32, %5
  %34 = getelementptr inbounds nuw i8, ptr %1, i32 1
  %35 = load i8, ptr %34, align 1, !tbaa !6
  %36 = xor i8 %35, %7
  %37 = getelementptr inbounds nuw i8, ptr %1, i32 2
  %38 = load i8, ptr %37, align 1, !tbaa !6
  %39 = xor i8 %38, %9
  %40 = getelementptr inbounds nuw i8, ptr %1, i32 3
  %41 = load i8, ptr %40, align 1, !tbaa !6
  %42 = xor i8 %41, %11
  %43 = getelementptr inbounds nuw i8, ptr %1, i32 4
  %44 = load i8, ptr %43, align 1, !tbaa !6
  %45 = xor i8 %44, %14
  %46 = getelementptr inbounds nuw i8, ptr %1, i32 5
  %47 = load i8, ptr %46, align 1, !tbaa !6
  %48 = xor i8 %47, %16
  %49 = getelementptr inbounds nuw i8, ptr %1, i32 6
  %50 = load i8, ptr %49, align 1, !tbaa !6
  %51 = xor i8 %50, %18
  %52 = getelementptr inbounds nuw i8, ptr %1, i32 7
  %53 = load i8, ptr %52, align 1, !tbaa !6
  %54 = xor i8 %53, %20
  %55 = getelementptr inbounds nuw i8, ptr %1, i32 8
  %56 = load i8, ptr %55, align 1, !tbaa !6
  %57 = xor i8 %56, %23
  %58 = getelementptr inbounds nuw i8, ptr %1, i32 9
  %59 = load i8, ptr %58, align 1, !tbaa !6
  %60 = xor i8 %59, %25
  %61 = getelementptr inbounds nuw i8, ptr %1, i32 10
  %62 = load i8, ptr %61, align 1, !tbaa !6
  %63 = xor i8 %62, %27
  %64 = getelementptr inbounds nuw i8, ptr %1, i32 11
  %65 = load i8, ptr %64, align 1, !tbaa !6
  %66 = xor i8 %65, %29
  %67 = getelementptr inbounds nuw i8, ptr %1, i32 12
  %68 = load i8, ptr %67, align 1, !tbaa !6
  %69 = trunc i32 %31 to i8
  %70 = xor i8 %68, %69
  %71 = zext i8 %70 to i32
  %72 = getelementptr inbounds nuw i8, ptr %1, i32 13
  %73 = load i8, ptr %72, align 1, !tbaa !6
  %74 = lshr i32 %31, 8
  %75 = trunc i32 %74 to i8
  %76 = xor i8 %73, %75
  %77 = zext i8 %76 to i32
  %78 = shl nuw nsw i32 %77, 8
  %79 = or disjoint i32 %78, %71
  %80 = getelementptr inbounds nuw i8, ptr %1, i32 14
  %81 = load i8, ptr %80, align 1, !tbaa !6
  %82 = lshr i32 %31, 16
  %83 = trunc i32 %82 to i8
  %84 = xor i8 %81, %83
  %85 = zext i8 %84 to i32
  %86 = shl nuw nsw i32 %85, 16
  %87 = or disjoint i32 %79, %86
  %88 = getelementptr inbounds nuw i8, ptr %1, i32 15
  %89 = load i8, ptr %88, align 1, !tbaa !6
  %90 = lshr i32 %31, 24
  %91 = trunc nuw i32 %90 to i8
  %92 = xor i8 %89, %91
  %93 = zext i8 %92 to i32
  %94 = shl nuw i32 %93, 24
  %95 = or disjoint i32 %87, %94
  br label %96

96:                                               ; preds = %3, %96
  %97 = phi i8 [ %42, %3 ], [ %172, %96 ]
  %98 = phi i8 [ %39, %3 ], [ %170, %96 ]
  %99 = phi i8 [ %36, %3 ], [ %168, %96 ]
  %100 = phi i8 [ %33, %3 ], [ %166, %96 ]
  %101 = phi i8 [ %54, %3 ], [ %179, %96 ]
  %102 = phi i8 [ %51, %3 ], [ %177, %96 ]
  %103 = phi i8 [ %48, %3 ], [ %175, %96 ]
  %104 = phi i8 [ %45, %3 ], [ %173, %96 ]
  %105 = phi i8 [ %66, %3 ], [ %186, %96 ]
  %106 = phi i8 [ %63, %3 ], [ %184, %96 ]
  %107 = phi i8 [ %60, %3 ], [ %182, %96 ]
  %108 = phi i8 [ %57, %3 ], [ %180, %96 ]
  %109 = phi i32 [ %95, %3 ], [ %165, %96 ]
  %110 = phi i32 [ 1, %3 ], [ %187, %96 ]
  %111 = shl nuw nsw i32 %110, 4
  %112 = getelementptr inbounds nuw i8, ptr %1, i32 %111
  %113 = load i32, ptr %112, align 4, !tbaa !11
  %114 = zext i8 %97 to i32
  %115 = shl nuw i32 %114, 24
  %116 = zext i8 %98 to i32
  %117 = shl nuw nsw i32 %116, 16
  %118 = or disjoint i32 %115, %117
  %119 = zext i8 %99 to i32
  %120 = shl nuw nsw i32 %119, 8
  %121 = or disjoint i32 %118, %120
  %122 = zext i8 %100 to i32
  %123 = or disjoint i32 %121, %122
  %124 = tail call i32 asm sideeffect "aes32esmi $0, $1, $2, $3", "=r,r,r,I,0"(i32 %113, i32 %123, i32 0, i32 %113) #5, !srcloc !13
  %125 = zext i8 %101 to i32
  %126 = shl nuw i32 %125, 24
  %127 = zext i8 %102 to i32
  %128 = shl nuw nsw i32 %127, 16
  %129 = or disjoint i32 %126, %128
  %130 = zext i8 %103 to i32
  %131 = shl nuw nsw i32 %130, 8
  %132 = or disjoint i32 %129, %131
  %133 = zext i8 %104 to i32
  %134 = or disjoint i32 %132, %133
  %135 = tail call i32 asm sideeffect "aes32esmi $0, $1, $2, $3", "=r,r,r,I,0"(i32 %124, i32 %134, i32 1, i32 %124) #5, !srcloc !14
  %136 = zext i8 %105 to i32
  %137 = shl nuw i32 %136, 24
  %138 = zext i8 %106 to i32
  %139 = shl nuw nsw i32 %138, 16
  %140 = or disjoint i32 %137, %139
  %141 = zext i8 %107 to i32
  %142 = shl nuw nsw i32 %141, 8
  %143 = or disjoint i32 %140, %142
  %144 = zext i8 %108 to i32
  %145 = or disjoint i32 %143, %144
  %146 = tail call i32 asm sideeffect "aes32esmi $0, $1, $2, $3", "=r,r,r,I,0"(i32 %135, i32 %145, i32 2, i32 %135) #5, !srcloc !15
  %147 = tail call i32 asm sideeffect "aes32esmi $0, $1, $2, $3", "=r,r,r,I,0"(i32 %146, i32 %109, i32 3, i32 %146) #5, !srcloc !16
  %148 = getelementptr inbounds nuw i8, ptr %112, i32 4
  %149 = load i32, ptr %148, align 4, !tbaa !11
  %150 = tail call i32 asm sideeffect "aes32esmi $0, $1, $2, $3", "=r,r,r,I,0"(i32 %149, i32 %134, i32 0, i32 %149) #5, !srcloc !13
  %151 = tail call i32 asm sideeffect "aes32esmi $0, $1, $2, $3", "=r,r,r,I,0"(i32 %150, i32 %145, i32 1, i32 %150) #5, !srcloc !14
  %152 = tail call i32 asm sideeffect "aes32esmi $0, $1, $2, $3", "=r,r,r,I,0"(i32 %151, i32 %109, i32 2, i32 %151) #5, !srcloc !15
  %153 = tail call i32 asm sideeffect "aes32esmi $0, $1, $2, $3", "=r,r,r,I,0"(i32 %152, i32 %123, i32 3, i32 %152) #5, !srcloc !16
  %154 = getelementptr inbounds nuw i8, ptr %112, i32 8
  %155 = load i32, ptr %154, align 4, !tbaa !11
  %156 = tail call i32 asm sideeffect "aes32esmi $0, $1, $2, $3", "=r,r,r,I,0"(i32 %155, i32 %145, i32 0, i32 %155) #5, !srcloc !13
  %157 = tail call i32 asm sideeffect "aes32esmi $0, $1, $2, $3", "=r,r,r,I,0"(i32 %156, i32 %109, i32 1, i32 %156) #5, !srcloc !14
  %158 = tail call i32 asm sideeffect "aes32esmi $0, $1, $2, $3", "=r,r,r,I,0"(i32 %157, i32 %123, i32 2, i32 %157) #5, !srcloc !15
  %159 = tail call i32 asm sideeffect "aes32esmi $0, $1, $2, $3", "=r,r,r,I,0"(i32 %158, i32 %134, i32 3, i32 %158) #5, !srcloc !16
  %160 = getelementptr inbounds nuw i8, ptr %112, i32 12
  %161 = load i32, ptr %160, align 4, !tbaa !11
  %162 = tail call i32 asm sideeffect "aes32esmi $0, $1, $2, $3", "=r,r,r,I,0"(i32 %161, i32 %109, i32 0, i32 %161) #5, !srcloc !13
  %163 = tail call i32 asm sideeffect "aes32esmi $0, $1, $2, $3", "=r,r,r,I,0"(i32 %162, i32 %123, i32 1, i32 %162) #5, !srcloc !14
  %164 = tail call i32 asm sideeffect "aes32esmi $0, $1, $2, $3", "=r,r,r,I,0"(i32 %163, i32 %134, i32 2, i32 %163) #5, !srcloc !15
  %165 = tail call i32 asm sideeffect "aes32esmi $0, $1, $2, $3", "=r,r,r,I,0"(i32 %164, i32 %145, i32 3, i32 %164) #5, !srcloc !16
  %166 = trunc i32 %147 to i8
  %167 = lshr i32 %147, 8
  %168 = trunc i32 %167 to i8
  %169 = lshr i32 %147, 16
  %170 = trunc i32 %169 to i8
  %171 = lshr i32 %147, 24
  %172 = trunc nuw i32 %171 to i8
  %173 = trunc i32 %153 to i8
  %174 = lshr i32 %153, 8
  %175 = trunc i32 %174 to i8
  %176 = lshr i32 %153, 16
  %177 = trunc i32 %176 to i8
  %178 = lshr i32 %153, 24
  %179 = trunc nuw i32 %178 to i8
  %180 = trunc i32 %159 to i8
  %181 = lshr i32 %159, 8
  %182 = trunc i32 %181 to i8
  %183 = lshr i32 %159, 16
  %184 = trunc i32 %183 to i8
  %185 = lshr i32 %159, 24
  %186 = trunc nuw i32 %185 to i8
  %187 = add nuw nsw i32 %110, 1
  %188 = icmp eq i32 %187, 10
  br i1 %188, label %189, label %96, !llvm.loop !17

189:                                              ; preds = %96
  %190 = getelementptr inbounds nuw i8, ptr %1, i32 160
  %191 = load i32, ptr %190, align 4, !tbaa !11
  %192 = tail call i32 asm sideeffect "aes32esi $0, $1, $2, $3", "=r,r,r,I,0"(i32 %191, i32 %147, i32 0, i32 %191) #5, !srcloc !18
  %193 = tail call i32 asm sideeffect "aes32esi $0, $1, $2, $3", "=r,r,r,I,0"(i32 %192, i32 %153, i32 1, i32 %192) #5, !srcloc !19
  %194 = tail call i32 asm sideeffect "aes32esi $0, $1, $2, $3", "=r,r,r,I,0"(i32 %193, i32 %159, i32 2, i32 %193) #5, !srcloc !20
  %195 = tail call i32 asm sideeffect "aes32esi $0, $1, $2, $3", "=r,r,r,I,0"(i32 %194, i32 %165, i32 3, i32 %194) #5, !srcloc !21
  %196 = getelementptr inbounds nuw i8, ptr %1, i32 164
  %197 = load i32, ptr %196, align 4, !tbaa !11
  %198 = tail call i32 asm sideeffect "aes32esi $0, $1, $2, $3", "=r,r,r,I,0"(i32 %197, i32 %153, i32 0, i32 %197) #5, !srcloc !18
  %199 = tail call i32 asm sideeffect "aes32esi $0, $1, $2, $3", "=r,r,r,I,0"(i32 %198, i32 %159, i32 1, i32 %198) #5, !srcloc !19
  %200 = tail call i32 asm sideeffect "aes32esi $0, $1, $2, $3", "=r,r,r,I,0"(i32 %199, i32 %165, i32 2, i32 %199) #5, !srcloc !20
  %201 = tail call i32 asm sideeffect "aes32esi $0, $1, $2, $3", "=r,r,r,I,0"(i32 %200, i32 %147, i32 3, i32 %200) #5, !srcloc !21
  %202 = getelementptr inbounds nuw i8, ptr %1, i32 168
  %203 = load i32, ptr %202, align 4, !tbaa !11
  %204 = tail call i32 asm sideeffect "aes32esi $0, $1, $2, $3", "=r,r,r,I,0"(i32 %203, i32 %159, i32 0, i32 %203) #5, !srcloc !18
  %205 = tail call i32 asm sideeffect "aes32esi $0, $1, $2, $3", "=r,r,r,I,0"(i32 %204, i32 %165, i32 1, i32 %204) #5, !srcloc !19
  %206 = tail call i32 asm sideeffect "aes32esi $0, $1, $2, $3", "=r,r,r,I,0"(i32 %205, i32 %147, i32 2, i32 %205) #5, !srcloc !20
  %207 = tail call i32 asm sideeffect "aes32esi $0, $1, $2, $3", "=r,r,r,I,0"(i32 %206, i32 %153, i32 3, i32 %206) #5, !srcloc !21
  %208 = getelementptr inbounds nuw i8, ptr %1, i32 172
  %209 = load i32, ptr %208, align 4, !tbaa !11
  %210 = tail call i32 asm sideeffect "aes32esi $0, $1, $2, $3", "=r,r,r,I,0"(i32 %209, i32 %165, i32 0, i32 %209) #5, !srcloc !18
  %211 = tail call i32 asm sideeffect "aes32esi $0, $1, $2, $3", "=r,r,r,I,0"(i32 %210, i32 %147, i32 1, i32 %210) #5, !srcloc !19
  %212 = tail call i32 asm sideeffect "aes32esi $0, $1, $2, $3", "=r,r,r,I,0"(i32 %211, i32 %153, i32 2, i32 %211) #5, !srcloc !20
  %213 = tail call i32 asm sideeffect "aes32esi $0, $1, $2, $3", "=r,r,r,I,0"(i32 %212, i32 %159, i32 3, i32 %212) #5, !srcloc !21
  store i32 %195, ptr %2, align 1
  %214 = getelementptr inbounds nuw i8, ptr %2, i32 4
  store i32 %201, ptr %214, align 1
  %215 = getelementptr inbounds nuw i8, ptr %2, i32 8
  store i32 %207, ptr %215, align 1
  %216 = getelementptr inbounds nuw i8, ptr %2, i32 12
  store i32 %213, ptr %216, align 1
  ret void
}

; Function Attrs: nounwind
define dso_local void @aes128_ecb_encrypt(ptr noundef readonly captures(none) %0, i32 noundef %1, ptr noundef readonly captures(none) %2, ptr noundef writeonly captures(none) %3) local_unnamed_addr #3 {
  %5 = alloca [176 x i8], align 1
  %6 = and i32 %1, 15
  %7 = icmp eq i32 %6, 0
  br i1 %7, label %8, label %17

8:                                                ; preds = %4
  call void @llvm.lifetime.start.p0(i64 176, ptr nonnull %5) #5
  call void @expand_key(ptr noundef %2, ptr noundef nonnull %5)
  %9 = icmp eq i32 %1, 0
  br i1 %9, label %10, label %11

10:                                               ; preds = %11, %8
  call void @llvm.lifetime.end.p0(i64 176, ptr nonnull %5) #5
  br label %17

11:                                               ; preds = %8, %11
  %12 = phi i32 [ %15, %11 ], [ 0, %8 ]
  %13 = getelementptr inbounds nuw i8, ptr %0, i32 %12
  %14 = getelementptr inbounds nuw i8, ptr %3, i32 %12
  call void @aes128_encrypt_block(ptr noundef %13, ptr noundef nonnull %5, ptr noundef %14)
  %15 = add nuw i32 %12, 16
  %16 = icmp ult i32 %15, %1
  br i1 %16, label %11, label %10, !llvm.loop !22

17:                                               ; preds = %4, %10
  ret void
}

; Function Attrs: nofree norecurse nounwind
define dso_local void @write_to_address(i32 noundef %0, i32 noundef %1) local_unnamed_addr #4 {
  %3 = inttoptr i32 %0 to ptr
  store volatile i32 %1, ptr %3, align 4, !tbaa !11
  ret void
}

; Function Attrs: nofree norecurse nounwind
define dso_local void @write_v_to_address(i32 noundef %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #4 {
  %3 = load i32, ptr %1, align 4, !tbaa !11
  %4 = inttoptr i32 %0 to ptr
  store volatile i32 %3, ptr %4, align 4, !tbaa !11
  %5 = add i32 %0, 4
  %6 = getelementptr inbounds nuw i8, ptr %1, i32 4
  %7 = load i32, ptr %6, align 4, !tbaa !11
  %8 = inttoptr i32 %5 to ptr
  store volatile i32 %7, ptr %8, align 4, !tbaa !11
  %9 = add i32 %0, 8
  %10 = getelementptr inbounds nuw i8, ptr %1, i32 8
  %11 = load i32, ptr %10, align 4, !tbaa !11
  %12 = inttoptr i32 %9 to ptr
  store volatile i32 %11, ptr %12, align 4, !tbaa !11
  %13 = add i32 %0, 12
  %14 = getelementptr inbounds nuw i8, ptr %1, i32 12
  %15 = load i32, ptr %14, align 4, !tbaa !11
  %16 = inttoptr i32 %13 to ptr
  store volatile i32 %15, ptr %16, align 4, !tbaa !11
  ret void
}

; Function Attrs: nounwind
define dso_local noundef i32 @main() local_unnamed_addr #3 {
  %1 = alloca [176 x i8], align 1
  %2 = alloca [16 x i8], align 1
  call void @llvm.lifetime.start.p0(i64 16, ptr nonnull %2) #5
  call void @llvm.lifetime.start.p0(i64 176, ptr nonnull %1) #5
  store i8 99, ptr %1, align 1, !tbaa !6
  %3 = getelementptr inbounds nuw i8, ptr %1, i32 1
  store i8 101, ptr %3, align 1, !tbaa !6
  %4 = getelementptr inbounds nuw i8, ptr %1, i32 2
  store i8 115, ptr %4, align 1, !tbaa !6
  %5 = getelementptr inbounds nuw i8, ptr %1, i32 3
  store i8 101, ptr %5, align 1, !tbaa !6
  %6 = getelementptr inbounds nuw i8, ptr %1, i32 4
  store i8 52, ptr %6, align 1, !tbaa !6
  %7 = getelementptr inbounds nuw i8, ptr %1, i32 5
  store i8 48, ptr %7, align 1, !tbaa !6
  %8 = getelementptr inbounds nuw i8, ptr %1, i32 6
  store i8 52, ptr %8, align 1, !tbaa !6
  %9 = getelementptr inbounds nuw i8, ptr %1, i32 7
  store i8 48, ptr %9, align 1, !tbaa !6
  %10 = getelementptr inbounds nuw i8, ptr %1, i32 8
  store i8 112, ptr %10, align 1, !tbaa !6
  %11 = getelementptr inbounds nuw i8, ptr %1, i32 9
  store i8 97, ptr %11, align 1, !tbaa !6
  %12 = getelementptr inbounds nuw i8, ptr %1, i32 10
  store i8 115, ptr %12, align 1, !tbaa !6
  %13 = getelementptr inbounds nuw i8, ptr %1, i32 11
  store i8 115, ptr %13, align 1, !tbaa !6
  %14 = getelementptr inbounds nuw i8, ptr %1, i32 12
  store i8 119, ptr %14, align 1, !tbaa !6
  %15 = getelementptr inbounds nuw i8, ptr %1, i32 13
  store i8 111, ptr %15, align 1, !tbaa !6
  %16 = getelementptr inbounds nuw i8, ptr %1, i32 14
  store i8 114, ptr %16, align 1, !tbaa !6
  %17 = getelementptr inbounds nuw i8, ptr %1, i32 15
  store i8 100, ptr %17, align 1, !tbaa !6
  br label %18

18:                                               ; preds = %49, %0
  %19 = phi i32 [ %69, %49 ], [ 16, %0 ]
  %20 = getelementptr i8, ptr %1, i32 %19
  %21 = getelementptr i8, ptr %20, i32 -4
  %22 = load i8, ptr %21, align 1, !tbaa !6
  %23 = getelementptr i8, ptr %20, i32 -3
  %24 = load i8, ptr %23, align 1, !tbaa !6
  %25 = getelementptr i8, ptr %20, i32 -2
  %26 = load i8, ptr %25, align 1, !tbaa !6
  %27 = getelementptr i8, ptr %20, i32 -1
  %28 = load i8, ptr %27, align 1, !tbaa !6
  %29 = and i32 %19, 12
  %30 = icmp eq i32 %29, 0
  br i1 %30, label %31, label %49

31:                                               ; preds = %18
  %32 = zext i8 %24 to i32
  %33 = getelementptr inbounds nuw [256 x i8], ptr @sbox, i32 0, i32 %32
  %34 = load i8, ptr %33, align 1, !tbaa !6
  %35 = zext i8 %26 to i32
  %36 = getelementptr inbounds nuw [256 x i8], ptr @sbox, i32 0, i32 %35
  %37 = load i8, ptr %36, align 1, !tbaa !6
  %38 = zext i8 %28 to i32
  %39 = getelementptr inbounds nuw [256 x i8], ptr @sbox, i32 0, i32 %38
  %40 = load i8, ptr %39, align 1, !tbaa !6
  %41 = zext i8 %22 to i32
  %42 = getelementptr inbounds nuw [256 x i8], ptr @sbox, i32 0, i32 %41
  %43 = load i8, ptr %42, align 1, !tbaa !6
  %44 = lshr exact i32 %19, 4
  %45 = add nsw i32 %44, -1
  %46 = getelementptr inbounds [10 x i8], ptr @rcon, i32 0, i32 %45
  %47 = load i8, ptr %46, align 1, !tbaa !6
  %48 = xor i8 %47, %34
  br label %49

49:                                               ; preds = %31, %18
  %50 = phi i8 [ %43, %31 ], [ %28, %18 ]
  %51 = phi i8 [ %40, %31 ], [ %26, %18 ]
  %52 = phi i8 [ %37, %31 ], [ %24, %18 ]
  %53 = phi i8 [ %48, %31 ], [ %22, %18 ]
  %54 = getelementptr i8, ptr %20, i32 -16
  %55 = load i8, ptr %54, align 1, !tbaa !6
  %56 = xor i8 %55, %53
  store i8 %56, ptr %20, align 1, !tbaa !6
  %57 = getelementptr i8, ptr %20, i32 -15
  %58 = load i8, ptr %57, align 1, !tbaa !6
  %59 = xor i8 %58, %52
  %60 = getelementptr inbounds nuw i8, ptr %20, i32 1
  store i8 %59, ptr %60, align 1, !tbaa !6
  %61 = getelementptr i8, ptr %20, i32 -14
  %62 = load i8, ptr %61, align 1, !tbaa !6
  %63 = xor i8 %62, %51
  %64 = getelementptr inbounds nuw i8, ptr %20, i32 2
  store i8 %63, ptr %64, align 1, !tbaa !6
  %65 = getelementptr i8, ptr %20, i32 -13
  %66 = load i8, ptr %65, align 1, !tbaa !6
  %67 = xor i8 %66, %50
  %68 = getelementptr inbounds nuw i8, ptr %20, i32 3
  store i8 %67, ptr %68, align 1, !tbaa !6
  %69 = add nuw nsw i32 %19, 4
  %70 = icmp samesign ult i32 %19, 172
  br i1 %70, label %18, label %71, !llvm.loop !9

71:                                               ; preds = %49
  call void @aes128_encrypt_block(ptr noundef nonnull readonly @__const.main.plaintext, ptr noundef nonnull %1, ptr noundef nonnull %2)
  call void @llvm.lifetime.end.p0(i64 176, ptr nonnull %1) #5
  store volatile i32 -73070316, ptr inttoptr (i32 1056816 to ptr), align 16, !tbaa !11
  store volatile i32 1900803103, ptr inttoptr (i32 1056820 to ptr), align 4, !tbaa !11
  store volatile i32 774220478, ptr inttoptr (i32 1056824 to ptr), align 8, !tbaa !11
  store volatile i32 -1426520049, ptr inttoptr (i32 1056828 to ptr), align 4, !tbaa !11
  %72 = load i32, ptr %2, align 4
  store volatile i32 %72, ptr inttoptr (i32 1056832 to ptr), align 64, !tbaa !11
  %73 = getelementptr inbounds nuw i8, ptr %2, i32 4
  %74 = load i32, ptr %73, align 4
  store volatile i32 %74, ptr inttoptr (i32 1056836 to ptr), align 4, !tbaa !11
  %75 = getelementptr inbounds nuw i8, ptr %2, i32 8
  %76 = load i32, ptr %75, align 4
  store volatile i32 %76, ptr inttoptr (i32 1056840 to ptr), align 8, !tbaa !11
  %77 = getelementptr inbounds nuw i8, ptr %2, i32 12
  %78 = load i32, ptr %77, align 4
  store volatile i32 %78, ptr inttoptr (i32 1056844 to ptr), align 4, !tbaa !11
  %79 = icmp eq i32 %72, -73070316
  %80 = icmp eq i32 %74, 1900803103
  %81 = select i1 %79, i1 %80, i1 false
  %82 = icmp eq i32 %76, 774220478
  %83 = select i1 %81, i1 %82, i1 false
  %84 = icmp eq i32 %78, -1426520049
  %85 = select i1 %83, i1 %84, i1 false
  %86 = select i1 %85, i32 -889275714, i32 -1163220307
  store volatile i32 %86, ptr inttoptr (i32 1056772 to ptr), align 4, !tbaa !11
  store volatile i32 -559038737, ptr inttoptr (i32 1056768 to ptr), align 8192, !tbaa !11
  call void @llvm.lifetime.end.p0(i64 16, ptr nonnull %2) #5
  ret i32 0
}

attributes #0 = { nofree norecurse nosync nounwind memory(argmem: readwrite) "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic-rv32" "target-features"="+32bit,+a,+c,+m,+relax,+zaamo,+zalrsc,+zca,+zicsr,+zkne,+zmmul,-b,-d,-e,-experimental-p,-experimental-smctr,-experimental-ssctr,-experimental-svukte,-experimental-xqccmp,-experimental-xqcia,-experimental-xqciac,-experimental-xqcibi,-experimental-xqcibm,-experimental-xqcicli,-experimental-xqcicm,-experimental-xqcics,-experimental-xqcicsr,-experimental-xqciint,-experimental-xqciio,-experimental-xqcilb,-experimental-xqcili,-experimental-xqcilia,-experimental-xqcilo,-experimental-xqcilsm,-experimental-xqcisim,-experimental-xqcisls,-experimental-xqcisync,-experimental-xrivosvisni,-experimental-xrivosvizip,-experimental-zalasr,-experimental-zicfilp,-experimental-zicfiss,-experimental-zvbc32e,-experimental-zvkgs,-experimental-zvqdotq,-f,-h,-sdext,-sdtrig,-sha,-shcounterenw,-shgatpa,-shtvala,-shvsatpa,-shvstvala,-shvstvecd,-smaia,-smcdeleg,-smcsrind,-smdbltrp,-smepmp,-smmpm,-smnpm,-smrnmi,-smstateen,-ssaia,-ssccfg,-ssccptr,-sscofpmf,-sscounterenw,-sscsrind,-ssdbltrp,-ssnpm,-sspm,-ssqosid,-ssstateen,-ssstrict,-sstc,-sstvala,-sstvecd,-ssu64xl,-supm,-svade,-svadu,-svbare,-svinval,-svnapot,-svpbmt,-svvptc,-v,-xcvalu,-xcvbi,-xcvbitmanip,-xcvelw,-xcvmac,-xcvmem,-xcvsimd,-xmipscmov,-xmipslsp,-xsfcease,-xsfvcp,-xsfvfnrclipxfqf,-xsfvfwmaccqqq,-xsfvqmaccdod,-xsfvqmaccqoq,-xsifivecdiscarddlone,-xsifivecflushdlone,-xtheadba,-xtheadbb,-xtheadbs,-xtheadcmo,-xtheadcondmov,-xtheadfmemidx,-xtheadmac,-xtheadmemidx,-xtheadmempair,-xtheadsync,-xtheadvdot,-xventanacondops,-xwchc,-za128rs,-za64rs,-zabha,-zacas,-zama16b,-zawrs,-zba,-zbb,-zbc,-zbkb,-zbkc,-zbkx,-zbs,-zcb,-zcd,-zce,-zcf,-zclsd,-zcmop,-zcmp,-zcmt,-zdinx,-zfa,-zfbfmin,-zfh,-zfhmin,-zfinx,-zhinx,-zhinxmin,-zic64b,-zicbom,-zicbop,-zicboz,-ziccamoa,-ziccif,-zicclsm,-ziccrse,-zicntr,-zicond,-zifencei,-zihintntl,-zihintpause,-zihpm,-zilsd,-zimop,-zk,-zkn,-zknd,-zknh,-zkr,-zks,-zksed,-zksh,-zkt,-ztso,-zvbb,-zvbc,-zve32f,-zve32x,-zve64d,-zve64f,-zve64x,-zvfbfmin,-zvfbfwma,-zvfh,-zvfhmin,-zvkb,-zvkg,-zvkn,-zvknc,-zvkned,-zvkng,-zvknha,-zvknhb,-zvks,-zvksc,-zvksed,-zvksg,-zvksh,-zvkt,-zvl1024b,-zvl128b,-zvl16384b,-zvl2048b,-zvl256b,-zvl32768b,-zvl32b,-zvl4096b,-zvl512b,-zvl64b,-zvl65536b,-zvl8192b" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite) "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic-rv32" "target-features"="+32bit,+a,+c,+m,+relax,+zaamo,+zalrsc,+zca,+zicsr,+zkne,+zmmul,-b,-d,-e,-experimental-p,-experimental-smctr,-experimental-ssctr,-experimental-svukte,-experimental-xqccmp,-experimental-xqcia,-experimental-xqciac,-experimental-xqcibi,-experimental-xqcibm,-experimental-xqcicli,-experimental-xqcicm,-experimental-xqcics,-experimental-xqcicsr,-experimental-xqciint,-experimental-xqciio,-experimental-xqcilb,-experimental-xqcili,-experimental-xqcilia,-experimental-xqcilo,-experimental-xqcilsm,-experimental-xqcisim,-experimental-xqcisls,-experimental-xqcisync,-experimental-xrivosvisni,-experimental-xrivosvizip,-experimental-zalasr,-experimental-zicfilp,-experimental-zicfiss,-experimental-zvbc32e,-experimental-zvkgs,-experimental-zvqdotq,-f,-h,-sdext,-sdtrig,-sha,-shcounterenw,-shgatpa,-shtvala,-shvsatpa,-shvstvala,-shvstvecd,-smaia,-smcdeleg,-smcsrind,-smdbltrp,-smepmp,-smmpm,-smnpm,-smrnmi,-smstateen,-ssaia,-ssccfg,-ssccptr,-sscofpmf,-sscounterenw,-sscsrind,-ssdbltrp,-ssnpm,-sspm,-ssqosid,-ssstateen,-ssstrict,-sstc,-sstvala,-sstvecd,-ssu64xl,-supm,-svade,-svadu,-svbare,-svinval,-svnapot,-svpbmt,-svvptc,-v,-xcvalu,-xcvbi,-xcvbitmanip,-xcvelw,-xcvmac,-xcvmem,-xcvsimd,-xmipscmov,-xmipslsp,-xsfcease,-xsfvcp,-xsfvfnrclipxfqf,-xsfvfwmaccqqq,-xsfvqmaccdod,-xsfvqmaccqoq,-xsifivecdiscarddlone,-xsifivecflushdlone,-xtheadba,-xtheadbb,-xtheadbs,-xtheadcmo,-xtheadcondmov,-xtheadfmemidx,-xtheadmac,-xtheadmemidx,-xtheadmempair,-xtheadsync,-xtheadvdot,-xventanacondops,-xwchc,-za128rs,-za64rs,-zabha,-zacas,-zama16b,-zawrs,-zba,-zbb,-zbc,-zbkb,-zbkc,-zbkx,-zbs,-zcb,-zcd,-zce,-zcf,-zclsd,-zcmop,-zcmp,-zcmt,-zdinx,-zfa,-zfbfmin,-zfh,-zfhmin,-zfinx,-zhinx,-zhinxmin,-zic64b,-zicbom,-zicbop,-zicboz,-ziccamoa,-ziccif,-zicclsm,-ziccrse,-zicntr,-zicond,-zifencei,-zihintntl,-zihintpause,-zihpm,-zilsd,-zimop,-zk,-zkn,-zknd,-zknh,-zkr,-zks,-zksed,-zksh,-zkt,-ztso,-zvbb,-zvbc,-zve32f,-zve32x,-zve64d,-zve64f,-zve64x,-zvfbfmin,-zvfbfwma,-zvfh,-zvfhmin,-zvkb,-zvkg,-zvkn,-zvknc,-zvkned,-zvkng,-zvknha,-zvknhb,-zvks,-zvksc,-zvksed,-zvksg,-zvksh,-zvkt,-zvl1024b,-zvl128b,-zvl16384b,-zvl2048b,-zvl256b,-zvl32768b,-zvl32b,-zvl4096b,-zvl512b,-zvl64b,-zvl65536b,-zvl8192b" }
attributes #3 = { nounwind "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic-rv32" "target-features"="+32bit,+a,+c,+m,+relax,+zaamo,+zalrsc,+zca,+zicsr,+zkne,+zmmul,-b,-d,-e,-experimental-p,-experimental-smctr,-experimental-ssctr,-experimental-svukte,-experimental-xqccmp,-experimental-xqcia,-experimental-xqciac,-experimental-xqcibi,-experimental-xqcibm,-experimental-xqcicli,-experimental-xqcicm,-experimental-xqcics,-experimental-xqcicsr,-experimental-xqciint,-experimental-xqciio,-experimental-xqcilb,-experimental-xqcili,-experimental-xqcilia,-experimental-xqcilo,-experimental-xqcilsm,-experimental-xqcisim,-experimental-xqcisls,-experimental-xqcisync,-experimental-xrivosvisni,-experimental-xrivosvizip,-experimental-zalasr,-experimental-zicfilp,-experimental-zicfiss,-experimental-zvbc32e,-experimental-zvkgs,-experimental-zvqdotq,-f,-h,-sdext,-sdtrig,-sha,-shcounterenw,-shgatpa,-shtvala,-shvsatpa,-shvstvala,-shvstvecd,-smaia,-smcdeleg,-smcsrind,-smdbltrp,-smepmp,-smmpm,-smnpm,-smrnmi,-smstateen,-ssaia,-ssccfg,-ssccptr,-sscofpmf,-sscounterenw,-sscsrind,-ssdbltrp,-ssnpm,-sspm,-ssqosid,-ssstateen,-ssstrict,-sstc,-sstvala,-sstvecd,-ssu64xl,-supm,-svade,-svadu,-svbare,-svinval,-svnapot,-svpbmt,-svvptc,-v,-xcvalu,-xcvbi,-xcvbitmanip,-xcvelw,-xcvmac,-xcvmem,-xcvsimd,-xmipscmov,-xmipslsp,-xsfcease,-xsfvcp,-xsfvfnrclipxfqf,-xsfvfwmaccqqq,-xsfvqmaccdod,-xsfvqmaccqoq,-xsifivecdiscarddlone,-xsifivecflushdlone,-xtheadba,-xtheadbb,-xtheadbs,-xtheadcmo,-xtheadcondmov,-xtheadfmemidx,-xtheadmac,-xtheadmemidx,-xtheadmempair,-xtheadsync,-xtheadvdot,-xventanacondops,-xwchc,-za128rs,-za64rs,-zabha,-zacas,-zama16b,-zawrs,-zba,-zbb,-zbc,-zbkb,-zbkc,-zbkx,-zbs,-zcb,-zcd,-zce,-zcf,-zclsd,-zcmop,-zcmp,-zcmt,-zdinx,-zfa,-zfbfmin,-zfh,-zfhmin,-zfinx,-zhinx,-zhinxmin,-zic64b,-zicbom,-zicbop,-zicboz,-ziccamoa,-ziccif,-zicclsm,-ziccrse,-zicntr,-zicond,-zifencei,-zihintntl,-zihintpause,-zihpm,-zilsd,-zimop,-zk,-zkn,-zknd,-zknh,-zkr,-zks,-zksed,-zksh,-zkt,-ztso,-zvbb,-zvbc,-zve32f,-zve32x,-zve64d,-zve64f,-zve64x,-zvfbfmin,-zvfbfwma,-zvfh,-zvfhmin,-zvkb,-zvkg,-zvkn,-zvknc,-zvkned,-zvkng,-zvknha,-zvknhb,-zvks,-zvksc,-zvksed,-zvksg,-zvksh,-zvkt,-zvl1024b,-zvl128b,-zvl16384b,-zvl2048b,-zvl256b,-zvl32768b,-zvl32b,-zvl4096b,-zvl512b,-zvl64b,-zvl65536b,-zvl8192b" }
attributes #4 = { nofree norecurse nounwind "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic-rv32" "target-features"="+32bit,+a,+c,+m,+relax,+zaamo,+zalrsc,+zca,+zicsr,+zkne,+zmmul,-b,-d,-e,-experimental-p,-experimental-smctr,-experimental-ssctr,-experimental-svukte,-experimental-xqccmp,-experimental-xqcia,-experimental-xqciac,-experimental-xqcibi,-experimental-xqcibm,-experimental-xqcicli,-experimental-xqcicm,-experimental-xqcics,-experimental-xqcicsr,-experimental-xqciint,-experimental-xqciio,-experimental-xqcilb,-experimental-xqcili,-experimental-xqcilia,-experimental-xqcilo,-experimental-xqcilsm,-experimental-xqcisim,-experimental-xqcisls,-experimental-xqcisync,-experimental-xrivosvisni,-experimental-xrivosvizip,-experimental-zalasr,-experimental-zicfilp,-experimental-zicfiss,-experimental-zvbc32e,-experimental-zvkgs,-experimental-zvqdotq,-f,-h,-sdext,-sdtrig,-sha,-shcounterenw,-shgatpa,-shtvala,-shvsatpa,-shvstvala,-shvstvecd,-smaia,-smcdeleg,-smcsrind,-smdbltrp,-smepmp,-smmpm,-smnpm,-smrnmi,-smstateen,-ssaia,-ssccfg,-ssccptr,-sscofpmf,-sscounterenw,-sscsrind,-ssdbltrp,-ssnpm,-sspm,-ssqosid,-ssstateen,-ssstrict,-sstc,-sstvala,-sstvecd,-ssu64xl,-supm,-svade,-svadu,-svbare,-svinval,-svnapot,-svpbmt,-svvptc,-v,-xcvalu,-xcvbi,-xcvbitmanip,-xcvelw,-xcvmac,-xcvmem,-xcvsimd,-xmipscmov,-xmipslsp,-xsfcease,-xsfvcp,-xsfvfnrclipxfqf,-xsfvfwmaccqqq,-xsfvqmaccdod,-xsfvqmaccqoq,-xsifivecdiscarddlone,-xsifivecflushdlone,-xtheadba,-xtheadbb,-xtheadbs,-xtheadcmo,-xtheadcondmov,-xtheadfmemidx,-xtheadmac,-xtheadmemidx,-xtheadmempair,-xtheadsync,-xtheadvdot,-xventanacondops,-xwchc,-za128rs,-za64rs,-zabha,-zacas,-zama16b,-zawrs,-zba,-zbb,-zbc,-zbkb,-zbkc,-zbkx,-zbs,-zcb,-zcd,-zce,-zcf,-zclsd,-zcmop,-zcmp,-zcmt,-zdinx,-zfa,-zfbfmin,-zfh,-zfhmin,-zfinx,-zhinx,-zhinxmin,-zic64b,-zicbom,-zicbop,-zicboz,-ziccamoa,-ziccif,-zicclsm,-ziccrse,-zicntr,-zicond,-zifencei,-zihintntl,-zihintpause,-zihpm,-zilsd,-zimop,-zk,-zkn,-zknd,-zknh,-zkr,-zks,-zksed,-zksh,-zkt,-ztso,-zvbb,-zvbc,-zve32f,-zve32x,-zve64d,-zve64f,-zve64x,-zvfbfmin,-zvfbfwma,-zvfh,-zvfhmin,-zvkb,-zvkg,-zvkn,-zvknc,-zvkned,-zvkng,-zvknha,-zvknhb,-zvks,-zvksc,-zvksed,-zvksg,-zvksh,-zvkt,-zvl1024b,-zvl128b,-zvl16384b,-zvl2048b,-zvl256b,-zvl32768b,-zvl32b,-zvl4096b,-zvl512b,-zvl64b,-zvl65536b,-zvl8192b" }
attributes #5 = { nounwind }

!llvm.module.flags = !{!0, !1, !2, !4}
!llvm.ident = !{!5}

!0 = !{i32 1, !"wchar_size", i32 4}
!1 = !{i32 1, !"target-abi", !"ilp32"}
!2 = !{i32 6, !"riscv-isa", !3}
!3 = !{!"rv32i2p1_m2p0_a2p1_c2p0_zicsr2p0_zmmul1p0_zaamo1p0_zalrsc1p0_zca1p0_zkne1p0"}
!4 = !{i32 8, !"SmallDataLimit", i32 0}
!5 = !{!"clang version 21.0.0git (https://github.com/llvm/llvm-project.git f351172d4a840dfbf533319b62925747a10b762f)"}
!6 = !{!7, !7, i64 0}
!7 = !{!"omnipotent char", !8, i64 0}
!8 = !{!"Simple C/C++ TBAA"}
!9 = distinct !{!9, !10}
!10 = !{!"llvm.loop.mustprogress"}
!11 = !{!12, !12, i64 0}
!12 = !{!"int", !7, i64 0}
!13 = !{i64 3628}
!14 = !{i64 3978}
!15 = !{i64 4328}
!16 = !{i64 4678}
!17 = distinct !{!17, !10}
!18 = !{i64 5277}
!19 = !{i64 5637}
!20 = !{i64 5997}
!21 = !{i64 6357}
!22 = distinct !{!22, !10}
