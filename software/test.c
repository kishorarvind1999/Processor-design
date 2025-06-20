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
    uint32_t plaintext = 0x31DF2AC1; // Plaintext (4 bytes, 1 word)
    uint32_t key = 0xD30FF8EC; // Key (4 bytes)
    uint32_t ciphertext = 0x00000000;

    //aes128_ecb_encrypt(plaintext, len, key, ciphertext);
        __asm__ volatile (
        "aes32esi %0, %1, %2, %3"
        : "+r" (ciphertext) // rd, Output operand
        : "r" (key), // rs1, Input operand (X2)
          "r" (plaintext), // rs2, Input operand (X3)
          "I" (0x3)         // bs, Immediate operand (X4)
    );
    // __asm__ volatile (
    //     "add %0, %1, %2"
    //     : "=r" (ciphertext)           // rd, output-only
    //     : "r" (plaintext),           // rs1
    //     "r" (key)                   // rs2
    // );

    uint32_t plaintext_2 = 0xF4524A26; // Plaintext (4 bytes, 1 word)
    uint32_t key_2 = 0xCF0F9DE5; // Key (4 bytes)
    uint32_t ciphertext_2 = 0x00000000;

    //aes128_ecb_encrypt(plaintext, len, key, ciphertext);
        __asm__ volatile (
        "aes32esmi %0, %1, %2, %3"
        : "+r" (ciphertext_2) // rd, Output operand
        : "r" (key_2), // rs1, Input operand (X2)
          "r" (plaintext_2), // rs2, Input operand (X3)
          "I" (0x3)         // bs, Immediate operand (X4)
    );

    uintptr_t addr;
    uint32_t value;

    addr = 0x0100000 + 0x2000 + 0x30;
    //write_to_address(addr, plaintext);
    write_to_address(addr, ciphertext);
    
    addr = 0x0100000 + 0x2000 + 0x40;
    write_to_address(addr, ciphertext_2);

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
