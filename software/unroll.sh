#!/bin/bash

# === Environment ===
LLVM=/data/mirror/llvm/build-release
RISCV_GCC=/data/mirror/riscv
RISCV_ARCH=riscv32-unknown-elf
RISCV=$RISCV_GCC

LLVM_BIN=$LLVM/bin
SRC_DIR=.
OUT_DIR=output/loop_optim_tiers

mkdir -p $OUT_DIR

# ===== Step 1: True baseline IR (-O0) =====
echo "===== Step 1: Generate baseline IR (-O0) ====="
$LLVM_BIN/clang $SRC_DIR/main.c -target riscv32 -march=rv32imac_zicsr_zkne -S -emit-llvm \
    -o $OUT_DIR/baseline.ll \
    -I$RISCV/$RISCV_ARCH/include \
    --sysroot=$RISCV \
    -O0 -fno-addrsig

# ===== Step 2: Clang optimized IR (-O3, respects pragmas) =====
echo "===== Step 2: Generate optimized IR (-O3) ====="
$LLVM_BIN/clang $SRC_DIR/main.c -target riscv32 -march=rv32imac_zicsr_zkne -S -emit-llvm \
    -o $OUT_DIR/opt.ll \
    -I$RISCV/$RISCV_ARCH/include \
    --sysroot=$RISCV \
    -O3 -fno-addrsig

# ===== Step 3: Aggressive LLVM loop unrolling and cleanup =====
echo "===== Step 3: Apply loop-unroll + instcombine + simplifycfg ====="
$LLVM_BIN/opt $OUT_DIR/opt.ll \
    -passes='loop-unroll,instcombine,simplifycfg' \
    -S -o $OUT_DIR/unrolled.ll \
    -unroll-threshold=100000 -unroll-max-percent-threshold-boost=10000

# ===== Step 4: Generate callgraphs and CFGs =====
echo "===== Step 4: Generate callgraphs and control flow graphs ====="
for FILE in baseline opt unrolled; do
    echo "→ Generating for $FILE.ll"
    $LLVM_BIN/opt --passes=dot-callgraph,dot-cfg -disable-output $OUT_DIR/$FILE.ll
    dot -Tpng -o $OUT_DIR/callgraph_$FILE.png $OUT_DIR/$FILE.ll.callgraph.dot
    bash ./gen_dot_pngs.sh $OUT_DIR/$FILE 2>/dev/null || echo "→ Skipped CFGs for $FILE (no gen_dot_pngs.sh)"
done

# ===== Step 5: IR Comparison =====
echo "===== Step 5: Comparing IR stages ====="
diff -u $OUT_DIR/baseline.ll $OUT_DIR/opt.ll > $OUT_DIR/diff_baseline_vs_opt.patch || true
diff -u $OUT_DIR/opt.ll $OUT_DIR/unrolled.ll > $OUT_DIR/diff_opt_vs_unrolled.patch || true
echo "→ Saved: diff_baseline_vs_opt.patch, diff_opt_vs_unrolled.patch"

# ===== Step 6: Loop analysis =====
echo "===== Step 6: Loop analysis ====="
for FILE in baseline opt unrolled; do
    echo "→ Loops in $FILE.ll:"
    $LLVM_BIN/opt --passes='print<loops>' -disable-output $OUT_DIR/$FILE.ll
    echo
done

echo "===== DONE: All IR, graphs, and analysis in $OUT_DIR ====="
