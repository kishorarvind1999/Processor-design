	.attribute	4, 16
	.attribute	5, "rv32i2p1_m2p0_a2p1_f2p2_d2p2_c2p0_zicsr2p0_zifencei2p0_zmmul1p0_zaamo1p0_zalrsc1p0_zca1p0_zcd1p0_zcf1p0_zkne1p0"
	.file	"main.c"
	.option	push
	.option	arch, +zkne
	.text
	.globl	expand_key                      # -- Begin function expand_key
	.p2align	1
	.type	expand_key,@function
expand_key:                             # @expand_key
# %bb.0:
	addi	sp, sp, -16
	sw	s0, 12(sp)                      # 4-byte Folded Spill
	lbu	a2, 0(a0)
	sb	a2, 0(a1)
	lbu	a2, 1(a0)
	sb	a2, 1(a1)
	lbu	a2, 2(a0)
	sb	a2, 2(a1)
	lbu	a2, 3(a0)
	sb	a2, 3(a1)
	lbu	a2, 4(a0)
	sb	a2, 4(a1)
	lbu	a2, 5(a0)
	sb	a2, 5(a1)
	lbu	a2, 6(a0)
	sb	a2, 6(a1)
	lbu	a2, 7(a0)
	sb	a2, 7(a1)
	lbu	a2, 8(a0)
	sb	a2, 8(a1)
	lbu	a2, 9(a0)
	sb	a2, 9(a1)
	lbu	a2, 10(a0)
	sb	a2, 10(a1)
	lbu	a2, 11(a0)
	sb	a2, 11(a1)
	lbu	a2, 12(a0)
	sb	a2, 12(a1)
	lbu	a2, 13(a0)
	sb	a2, 13(a1)
	lbu	a2, 14(a0)
	sb	a2, 14(a1)
	lbu	a0, 15(a0)
	li	a4, 12
	lui	t0, %hi(sbox)
	addi	t0, t0, %lo(sbox)
	lui	a6, %hi(rcon)
	addi	a6, a6, %lo(rcon)
	sb	a0, 15(a1)
	li	a7, 172
	j	.LBB0_2
.LBB0_1:                                #   in Loop: Header=BB0_2 Depth=1
	lbu	t3, -12(a5)
	lbu	t6, -11(a5)
	lbu	s0, -10(a5)
	lbu	a3, -9(a5)
	xor	a0, t3, t1
	xor	a2, t6, t5
	xor	s0, s0, t4
	xor	a3, a3, t2
	sb	a0, 4(a5)
	sb	a2, 5(a5)
	sb	s0, 6(a5)
	sb	a3, 7(a5)
	bgeu	a4, a7, .LBB0_4
.LBB0_2:                                # =>This Inner Loop Header: Depth=1
	add	a5, a1, a4
	lbu	t1, 0(a5)
	lbu	t5, 1(a5)
	lbu	t4, 2(a5)
	lbu	t2, 3(a5)
	addi	a4, a4, 4
	andi	a3, a4, 12
	bnez	a3, .LBB0_1
# %bb.3:                                #   in Loop: Header=BB0_2 Depth=1
	add	a2, t0, t5
	add	a0, t0, t4
	add	t2, t2, t0
	add	t1, t1, t0
	srli	a3, a4, 4
	add	a3, a3, a6
	lbu	t3, -1(a3)
	lbu	a3, 0(a2)
	lbu	t5, 0(a0)
	lbu	t4, 0(t2)
	lbu	t2, 0(t1)
	xor	t1, t3, a3
	j	.LBB0_1
.LBB0_4:
	lw	s0, 12(sp)                      # 4-byte Folded Reload
	addi	sp, sp, 16
	ret
.Lfunc_end0:
	.size	expand_key, .Lfunc_end0-expand_key
                                        # -- End function
	.option	pop
	.option	push
	.option	arch, +zkne
	.globl	add_round_key                   # -- Begin function add_round_key
	.p2align	1
	.type	add_round_key,@function
add_round_key:                          # @add_round_key
# %bb.0:
	lbu	a6, 0(a1)
	lbu	a3, 0(a0)
	lbu	a4, 1(a0)
	lbu	a5, 2(a0)
	lbu	a2, 3(a0)
	xor	a3, a3, a6
	sb	a3, 0(a0)
	lbu	a3, 1(a1)
	xor	a3, a3, a4
	sb	a3, 1(a0)
	lbu	a3, 2(a1)
	xor	a3, a3, a5
	sb	a3, 2(a0)
	lbu	a3, 3(a1)
	xor	a2, a2, a3
	sb	a2, 3(a0)
	lbu	a6, 4(a1)
	lbu	a3, 4(a0)
	lbu	a4, 5(a0)
	lbu	a5, 6(a0)
	lbu	a2, 7(a0)
	xor	a3, a3, a6
	sb	a3, 4(a0)
	lbu	a3, 5(a1)
	xor	a3, a3, a4
	sb	a3, 5(a0)
	lbu	a3, 6(a1)
	xor	a3, a3, a5
	sb	a3, 6(a0)
	lbu	a3, 7(a1)
	xor	a2, a2, a3
	sb	a2, 7(a0)
	lbu	a6, 8(a1)
	lbu	a3, 8(a0)
	lbu	a4, 9(a0)
	lbu	a5, 10(a0)
	lbu	a2, 11(a0)
	xor	a3, a3, a6
	sb	a3, 8(a0)
	lbu	a3, 9(a1)
	xor	a3, a3, a4
	sb	a3, 9(a0)
	lbu	a3, 10(a1)
	xor	a3, a3, a5
	sb	a3, 10(a0)
	lbu	a3, 11(a1)
	xor	a2, a2, a3
	sb	a2, 11(a0)
	lbu	a6, 12(a1)
	lbu	a3, 12(a0)
	lbu	a4, 13(a0)
	lbu	a5, 14(a0)
	lbu	a2, 15(a0)
	xor	a3, a3, a6
	sb	a3, 12(a0)
	lbu	a3, 13(a1)
	xor	a3, a3, a4
	sb	a3, 13(a0)
	lbu	a3, 14(a1)
	xor	a3, a3, a5
	sb	a3, 14(a0)
	lbu	a1, 15(a1)
	xor	a1, a1, a2
	sb	a1, 15(a0)
	ret
.Lfunc_end1:
	.size	add_round_key, .Lfunc_end1-add_round_key
                                        # -- End function
	.option	pop
	.option	push
	.option	arch, +zkne
	.globl	aes128_encrypt_block            # -- Begin function aes128_encrypt_block
	.p2align	1
	.type	aes128_encrypt_block,@function
aes128_encrypt_block:                   # @aes128_encrypt_block
# %bb.0:
	addi	sp, sp, -48
	sw	s0, 44(sp)                      # 4-byte Folded Spill
	sw	s1, 40(sp)                      # 4-byte Folded Spill
	sw	s2, 36(sp)                      # 4-byte Folded Spill
	sw	s3, 32(sp)                      # 4-byte Folded Spill
	sw	s4, 28(sp)                      # 4-byte Folded Spill
	sw	s5, 24(sp)                      # 4-byte Folded Spill
	sw	s6, 20(sp)                      # 4-byte Folded Spill
	sw	s7, 16(sp)                      # 4-byte Folded Spill
	sw	s8, 12(sp)                      # 4-byte Folded Spill
	sw	s9, 8(sp)                       # 4-byte Folded Spill
	sw	s10, 4(sp)                      # 4-byte Folded Spill
	sw	s11, 0(sp)                      # 4-byte Folded Spill
	lbu	a7, 0(a0)
	lbu	t1, 1(a0)
	lbu	a5, 2(a0)
	lbu	s1, 3(a0)
	lbu	t4, 4(a0)
	lbu	a6, 5(a0)
	lbu	t0, 6(a0)
	lbu	t3, 7(a0)
	lbu	s2, 8(a0)
	lbu	s3, 9(a0)
	lbu	s4, 10(a0)
	lbu	s5, 11(a0)
	lbu	s6, 12(a0)
	lbu	s7, 13(a0)
	lbu	s8, 14(a0)
	lbu	s9, 15(a0)
	lbu	a0, 0(a1)
	lbu	s0, 1(a1)
	lbu	a3, 2(a1)
	lbu	a4, 3(a1)
	xor	s10, a0, a7
	xor	a7, s0, t1
	xor	t2, a3, a5
	xor	t1, a4, s1
	lbu	a3, 4(a1)
	lbu	a4, 5(a1)
	lbu	a5, 6(a1)
	lbu	s0, 7(a1)
	xor	s11, a3, t4
	xor	t5, a4, a6
	xor	t6, a5, t0
	xor	t4, s0, t3
	lbu	a4, 8(a1)
	lbu	a5, 9(a1)
	lbu	s1, 10(a1)
	lbu	s0, 11(a1)
	xor	a0, a4, s2
	xor	s2, a5, s3
	xor	s4, s1, s4
	xor	s5, s0, s5
	lbu	a4, 12(a1)
	lbu	a5, 13(a1)
	lbu	s1, 14(a1)
	lbu	s0, 15(a1)
	xor	a3, a4, s6
	xor	a5, a5, s7
	xor	s1, s1, s8
	xor	s0, s0, s9
	addi	s8, a1, 28
	zext.b	t3, s10
	zext.b	s3, s11
	zext.b	s6, a0
	zext.b	a0, a3
	slli	a5, a5, 8
	slli	s1, s1, 16
	slli	s0, s0, 24
	or	a0, a0, a5
	or	s0, s0, s1
	or	t0, a0, s0
	addi	a6, a1, 172
.LBB2_1:                                # =>This Inner Loop Header: Depth=1
	lw	a0, -12(s8)
	slli	t1, t1, 24
	slli	t2, t2, 16
	slli	a7, a7, 8
	slli	t4, t4, 24
	slli	t6, t6, 16
	slli	t5, t5, 8
	slli	s5, s5, 24
	slli	s4, s4, 16
	slli	s2, s2, 8
	or	t1, t1, t2
	or	s1, a7, t3
	or	a5, t4, t6
	or	s0, t5, s3
	or	a4, s5, s4
	or	a3, s2, s6
	or	s2, t1, s1
	or	s7, a5, s0
	or	s5, a4, a3
	#APP
	aes32esmi	a0, a0, s2, 0
	#NO_APP
	#APP
	aes32esmi	a0, a0, s7, 1
	#NO_APP
	#APP
	aes32esmi	a0, a0, s5, 2
	#NO_APP
	#APP
	aes32esmi	a0, a0, t0, 3
	#NO_APP
	lw	a3, -8(s8)
	zext.b	t3, a0
	slli	a4, a0, 16
	slli	a5, a0, 8
	srli	t1, a0, 24
	srli	a7, a4, 24
	srli	t2, a5, 24
	#APP
	aes32esmi	a3, a3, s7, 0
	#NO_APP
	#APP
	aes32esmi	a3, a3, s5, 1
	#NO_APP
	#APP
	aes32esmi	a3, a3, t0, 2
	#NO_APP
	#APP
	aes32esmi	a3, a3, s2, 3
	#NO_APP
	lw	a5, -4(s8)
	zext.b	s3, a3
	slli	a4, a3, 16
	slli	s1, a3, 8
	srli	t4, a3, 24
	#APP
	aes32esmi	a5, a5, s5, 0
	#NO_APP
	#APP
	aes32esmi	a5, a5, t0, 1
	#NO_APP
	#APP
	aes32esmi	a5, a5, s2, 2
	#NO_APP
	#APP
	aes32esmi	a5, a5, s7, 3
	#NO_APP
	lw	s0, 0(s8)
	srli	t5, a4, 24
	srli	t6, s1, 24
	zext.b	s6, a5
	#APP
	aes32esmi	s0, s0, t0, 0
	#NO_APP
	slli	a4, a5, 16
	#APP
	aes32esmi	s0, s0, s2, 1
	#NO_APP
	slli	s1, a5, 8
	srli	s2, a4, 24
	srli	s4, s1, 24
	#APP
	aes32esmi	s0, s0, s7, 2
	#NO_APP
	#APP
	aes32esmi	s0, s0, s5, 3
	#NO_APP
	addi	s8, s8, 16
	srli	s5, a5, 24
	mv	t0, s0
	bne	s8, a6, .LBB2_1
# %bb.2:
	lw	a6, 160(a1)
	#APP
	aes32esi	a6, a6, a0, 0
	#NO_APP
	#APP
	aes32esi	a6, a6, a3, 1
	#NO_APP
	#APP
	aes32esi	a6, a6, a5, 2
	#NO_APP
	#APP
	aes32esi	a6, a6, s0, 3
	#NO_APP
	lw	s1, 164(a1)
	#APP
	aes32esi	s1, s1, a3, 0
	#NO_APP
	#APP
	aes32esi	s1, s1, a5, 1
	#NO_APP
	#APP
	aes32esi	s1, s1, s0, 2
	#NO_APP
	#APP
	aes32esi	s1, s1, a0, 3
	#NO_APP
	lw	a4, 168(a1)
	srli	a7, a6, 24
	#APP
	aes32esi	a4, a4, a5, 0
	#NO_APP
	#APP
	aes32esi	a4, a4, s0, 1
	#NO_APP
	#APP
	aes32esi	a4, a4, a0, 2
	#NO_APP
	#APP
	aes32esi	a4, a4, a3, 3
	#NO_APP
	lw	a1, 172(a1)
	srli	t0, a6, 16
	srli	t1, a6, 8
	srli	t2, s1, 24
	#APP
	aes32esi	a1, a1, s0, 0
	#NO_APP
	srli	t3, s1, 16
	#APP
	aes32esi	a1, a1, a0, 1
	#NO_APP
	srli	a0, s1, 8
	#APP
	aes32esi	a1, a1, a3, 2
	#NO_APP
	srli	a3, a4, 24
	#APP
	aes32esi	a1, a1, a5, 3
	#NO_APP
	srli	a5, a4, 16
	sb	a6, 0(a2)
	sb	t1, 1(a2)
	sb	t0, 2(a2)
	sb	a7, 3(a2)
	srli	s0, a4, 8
	sb	s1, 4(a2)
	sb	a0, 5(a2)
	sb	t3, 6(a2)
	sb	t2, 7(a2)
	sb	a4, 8(a2)
	sb	s0, 9(a2)
	sb	a5, 10(a2)
	sb	a3, 11(a2)
	srli	a0, a1, 24
	srli	a3, a1, 16
	srli	a4, a1, 8
	sb	a1, 12(a2)
	sb	a4, 13(a2)
	sb	a3, 14(a2)
	sb	a0, 15(a2)
	lw	s0, 44(sp)                      # 4-byte Folded Reload
	lw	s1, 40(sp)                      # 4-byte Folded Reload
	lw	s2, 36(sp)                      # 4-byte Folded Reload
	lw	s3, 32(sp)                      # 4-byte Folded Reload
	lw	s4, 28(sp)                      # 4-byte Folded Reload
	lw	s5, 24(sp)                      # 4-byte Folded Reload
	lw	s6, 20(sp)                      # 4-byte Folded Reload
	lw	s7, 16(sp)                      # 4-byte Folded Reload
	lw	s8, 12(sp)                      # 4-byte Folded Reload
	lw	s9, 8(sp)                       # 4-byte Folded Reload
	lw	s10, 4(sp)                      # 4-byte Folded Reload
	lw	s11, 0(sp)                      # 4-byte Folded Reload
	addi	sp, sp, 48
	ret
.Lfunc_end2:
	.size	aes128_encrypt_block, .Lfunc_end2-aes128_encrypt_block
                                        # -- End function
	.option	pop
	.option	push
	.option	arch, +zkne
	.globl	aes128_ecb_encrypt              # -- Begin function aes128_ecb_encrypt
	.p2align	1
	.type	aes128_ecb_encrypt,@function
aes128_ecb_encrypt:                     # @aes128_ecb_encrypt
# %bb.0:
	addi	sp, sp, -208
	sw	ra, 204(sp)                     # 4-byte Folded Spill
	sw	s0, 200(sp)                     # 4-byte Folded Spill
	sw	s1, 196(sp)                     # 4-byte Folded Spill
	sw	s2, 192(sp)                     # 4-byte Folded Spill
	sw	s3, 188(sp)                     # 4-byte Folded Spill
	mv	s1, a1
	andi	a1, a1, 15
	bnez	a1, .LBB3_4
# %bb.1:
	mv	s2, a3
	mv	s3, a0
	addi	a1, sp, 12
	mv	a0, a2
	call	expand_key
	beqz	s1, .LBB3_4
# %bb.2:                                # %.preheader
	li	s0, 0
.LBB3_3:                                # =>This Inner Loop Header: Depth=1
	add	a0, s3, s0
	add	a2, s2, s0
	addi	a1, sp, 12
	call	aes128_encrypt_block
	addi	s0, s0, 16
	bltu	s0, s1, .LBB3_3
.LBB3_4:
	lw	ra, 204(sp)                     # 4-byte Folded Reload
	lw	s0, 200(sp)                     # 4-byte Folded Reload
	lw	s1, 196(sp)                     # 4-byte Folded Reload
	lw	s2, 192(sp)                     # 4-byte Folded Reload
	lw	s3, 188(sp)                     # 4-byte Folded Reload
	addi	sp, sp, 208
	ret
.Lfunc_end3:
	.size	aes128_ecb_encrypt, .Lfunc_end3-aes128_ecb_encrypt
                                        # -- End function
	.option	pop
	.option	push
	.option	arch, +zkne
	.globl	write_to_address                # -- Begin function write_to_address
	.p2align	1
	.type	write_to_address,@function
write_to_address:                       # @write_to_address
# %bb.0:
	sw	a1, 0(a0)
	ret
.Lfunc_end4:
	.size	write_to_address, .Lfunc_end4-write_to_address
                                        # -- End function
	.option	pop
	.option	push
	.option	arch, +zkne
	.globl	write_v_to_address              # -- Begin function write_v_to_address
	.p2align	1
	.type	write_v_to_address,@function
write_v_to_address:                     # @write_v_to_address
# %bb.0:
	lw	a2, 0(a1)
	sw	a2, 0(a0)
	lw	a2, 4(a1)
	sw	a2, 4(a0)
	lw	a2, 8(a1)
	sw	a2, 8(a0)
	lw	a1, 12(a1)
	sw	a1, 12(a0)
	ret
.Lfunc_end5:
	.size	write_v_to_address, .Lfunc_end5-write_v_to_address
                                        # -- End function
	.option	pop
	.option	push
	.option	arch, +zkne
	.globl	main                            # -- Begin function main
	.p2align	1
	.type	main,@function
main:                                   # @main
# %bb.0:
	addi	sp, sp, -208
	sw	ra, 204(sp)                     # 4-byte Folded Spill
	li	a6, 99
	li	a2, 101
	li	a3, 115
	li	a4, 52
	li	a5, 48
	li	t0, 112
	li	t3, 97
	li	t2, 119
	li	t4, 111
	li	t5, 114
	li	a0, 100
	li	a1, 12
	sb	a6, 28(sp)
	sb	a2, 29(sp)
	sb	a3, 30(sp)
	sb	a2, 31(sp)
	addi	a7, sp, 28
	sb	a4, 32(sp)
	sb	a5, 33(sp)
	sb	a4, 34(sp)
	sb	a5, 35(sp)
	lui	t1, %hi(sbox)
	addi	t1, t1, %lo(sbox)
	sb	t0, 36(sp)
	sb	t3, 37(sp)
	sb	a3, 38(sp)
	sb	a3, 39(sp)
	lui	a6, %hi(rcon)
	addi	a6, a6, %lo(rcon)
	sb	t2, 40(sp)
	sb	t4, 41(sp)
	sb	t5, 42(sp)
	sb	a0, 43(sp)
	li	t0, 172
	j	.LBB6_2
.LBB6_1:                                #   in Loop: Header=BB6_2 Depth=1
	lbu	a3, -12(a5)
	lbu	a0, -11(a5)
	lbu	a4, -10(a5)
	lbu	a2, -9(a5)
	xor	a3, a3, t2
	xor	a0, a0, t6
	xor	a4, a4, t5
	xor	a2, a2, t4
	sb	a3, 4(a5)
	sb	a0, 5(a5)
	sb	a4, 6(a5)
	sb	a2, 7(a5)
	bgeu	a1, t0, .LBB6_4
.LBB6_2:                                # =>This Inner Loop Header: Depth=1
	add	a5, a7, a1
	lbu	t2, 0(a5)
	lbu	t6, 1(a5)
	lbu	t5, 2(a5)
	lbu	t4, 3(a5)
	addi	a1, a1, 4
	andi	a3, a1, 12
	bnez	a3, .LBB6_1
# %bb.3:                                #   in Loop: Header=BB6_2 Depth=1
	add	a2, t1, t6
	add	a4, t1, t5
	add	a0, t1, t4
	add	t2, t2, t1
	srli	a3, a1, 4
	add	a3, a3, a6
	lbu	t3, -1(a3)
	lbu	a3, 0(a2)
	lbu	t6, 0(a4)
	lbu	t5, 0(a0)
	lbu	t4, 0(t2)
	xor	t2, t3, a3
	j	.LBB6_1
.LBB6_4:
	lui	a0, %hi(.L__const.main.plaintext)
	addi	a0, a0, %lo(.L__const.main.plaintext)
	addi	a1, sp, 28
	addi	a2, sp, 12
	call	aes128_encrypt_block
	lui	a0, 258
	lui	a1, 1030737
	lui	a2, 464063
	lui	a3, 189019
	lui	a4, 700305
	addi	t0, a1, -1772
	addi	a2, a2, 1055
	addi	a6, a3, -1346
	addi	a7, a4, -2033
	sw	t0, 48(a0)
	sw	a2, 52(a0)
	sw	a6, 56(a0)
	sw	a7, 60(a0)
	lw	a5, 12(sp)
	sw	a5, 64(a0)
	lw	a3, 16(sp)
	sw	a3, 68(a0)
	lw	a4, 20(sp)
	sw	a4, 72(a0)
	lw	a1, 24(sp)
	xor	a5, a5, t0
	xor	a2, a2, a3
	or	a2, a2, a5
	xor	a3, a4, a6
	xor	a4, a1, a7
	or	a3, a3, a4
	or	a2, a2, a3
	sw	a1, 76(a0)
	beqz	a2, .LBB6_6
# %bb.5:
	lui	a1, 764587
	addi	a1, a1, -1363
	j	.LBB6_7
.LBB6_6:
	lui	a1, 831468
	addi	a1, a1, -1346
.LBB6_7:
	sw	a1, 4(a0)
	lui	a1, 912092
	addi	a1, a1, -273
	sw	a1, 0(a0)
	li	a0, 0
	lw	ra, 204(sp)                     # 4-byte Folded Reload
	addi	sp, sp, 208
	ret
.Lfunc_end6:
	.size	main, .Lfunc_end6-main
                                        # -- End function
	.option	pop
	.type	sbox,@object                    # @sbox
	.section	.rodata,"a",@progbits
sbox:
	.ascii	"c|w{\362ko\3050\001g+\376\327\253v\312\202\311}\372YG\360\255\324\242\257\234\244r\300\267\375\223&6?\367\3144\245\345\361q\3301\025\004\307#\303\030\226\005\232\007\022\200\342\353'\262u\t\203,\032\033nZ\240R;\326\263)\343/\204S\321\000\355 \374\261[j\313\2769JLX\317\320\357\252\373CM3\205E\371\002\177P<\237\250Q\243@\217\222\2358\365\274\266\332!\020\377\363\322\315\f\023\354_\227D\027\304\247~=d]\031s`\201O\334\"*\220\210F\356\270\024\336^\013\333\3402:\nI\006$\\\302\323\254b\221\225\344y\347\3107m\215\325N\251lV\364\352ez\256\b\272x%.\034\246\264\306\350\335t\037K\275\213\212p>\265fH\003\366\016a5W\271\206\301\035\236\341\370\230\021i\331\216\224\233\036\207\351\316U(\337\214\241\211\r\277\346BhA\231-\017\260T\273\026"
	.size	sbox, 256

	.type	rcon,@object                    # @rcon
rcon:
	.ascii	"\001\002\004\b\020 @\200\0336"
	.size	rcon, 10

	.type	.L__const.main.plaintext,@object # @__const.main.plaintext
	.section	.rodata.cst16,"aM",@progbits,16
.L__const.main.plaintext:
	.ascii	"Hello, World!000"
	.size	.L__const.main.plaintext, 16

	.ident	"clang version 21.0.0git (https://github.com/llvm/llvm-project.git f351172d4a840dfbf533319b62925747a10b762f)"
	.section	".note.GNU-stack","",@progbits
