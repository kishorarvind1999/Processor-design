#include <stdio.h>
#include <stdint.h>
#include <string.h>

void write_to_address(uintptr_t addr, uint32_t value) {
    *(volatile uint32_t *)addr = value;
}

void write_v_to_address(uintptr_t addr, uint8_t vector[16]) {
    uint32_t *vector_word = (uint32_t *)vector;
	for(int i = 0; i < 4; i++) {
        write_to_address(addr + i*0x4, vector_word[i]);
    }
}

int main()
{
	// Plaintext (4 bytes, 1 word)
    uint32_t plaintext = 0x88883333;
    // Key (4 bytes)
    uint32_t key = 0x12345678;
    uint32_t ciphertext = 0x00000000;

    uintptr_t addr;
    uint32_t value;

    //aes128_ecb_encrypt(plaintext, len, key, ciphertext);
    //     __asm__ volatile (
    //     "aes32esmi %0, %1, %2, %3"
    //     : "+r" (ciphertext) // rd, Output operand
    //     : "r" (plaintext), // rs1, Input operand (X2)
    //       "r" (key), // rs2, Input operand (X3)
    //       "I" (0x1)         // bs, Immediate operand (X4)
    // );
    __asm__ volatile (
        "add %0, %1, %2"
        : "=r" (ciphertext)           // rd, output-only
        : "r" (plaintext),           // rs1
        "r" (key)                   // rs2
    );

    addr = 0x0100000 + 0x2000 + 0x30;
    write_to_address(addr, plaintext);
    
    addr = 0x0100000 + 0x2000 + 0x40;
    write_to_address(addr, ciphertext);

    // Write to address - simulation check
    addr = 0x0100000 + 0x2000 + 0x04;  // Some memory-mapped register or memory location
    value = 0xCAFEBABE;
    write_to_address(addr, value);

    //END OF TEST WRITE (used to identify when the execution of the C code finished): DO NOT REMOVE!
    addr = 0x0100000 + 0x2000; // SRAM base address is 0x0100000.
    value = 0xDEADBEEF;
    write_to_address(addr, value);

    return 0;
}
