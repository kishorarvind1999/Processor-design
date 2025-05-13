#include <stdio.h>
#include <stdint.h>

int main() {
    uint32_t X1 = 0x12345678; // Example input

    // Inline assembly to execute the AES instruction with data directly in the operands
    // AES instruction for encryption
    __asm__ volatile (
        "aes32esmi %0, %1, %2, %3"
        : "+r" (X1) // rd, Output operand
        : "r" (0x00000001), // rs1, Input operand (X2)
          "r" (0x00000001), // rs2, Input operand (X3)
          "I" (0x1)         // bs, Immediate operand (X4)
    );

    __asm__ volatile (
        "aes32esi %0, %1, %2, %3"
        : "+r" (X1) // rd, Output operand
        : "r" (0x00000001), // rs1, Input operand (X2)
          "r" (0x00000001), // rs2, Input operand (X3)
          "I" (0x2)         // bs, Immediate operand (X4)
    );


    return 0;
}