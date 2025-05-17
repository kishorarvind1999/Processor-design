#include <stdio.h>
#include <stdint.h>

void write_to_address(uintptr_t addr, uint32_t value) {
  *(volatile uint32_t *)addr = value;
}

void write_v_to_address(uintptr_t addr, uint8_t vector[16]) {
  uint32_t *vector_word = (uint32_t *)vector;
  for(int i = 0; i < 4; i++) {
    write_to_address(addr + i*0x4, vector_word[i]);
  }
}

int main() {
    uint32_t X1 = 0x00000000; // Example input
    uintptr_t addr;
    uint32_t value;

    // Inline assembly to execute the AES instruction with data directly in the operands
    // AES instruction for encryption
    __asm__ volatile (
        "aes32esmi %0, %1, %2, %3"
        : "+r" (X1) // rd, Output operand
        : "r" (0x00000001), // rs1, Input operand (X2)
          "r" (0x12345678), // rs2, Input operand (X3)
          "I" (0x1)         // bs, Immediate operand (X4)
    );

    addr = 0x0100000 + 0x2000 + 0x30;
    write_to_address(addr, X1);

    __asm__ volatile (
        "aes32esi %0, %1, %2, %3"
        : "+r" (X1) // rd, Output operand
        : "r" (0x00000001), // rs1, Input operand (X2)
          "r" (0x12345678), // rs2, Input operand (X3)
          "I" (0x2)         // bs, Immediate operand (X4)
    );

    addr = 0x0100000 + 0x2000 + 0x40;
    write_to_address(addr, X1);


    //END OF TEST WRITE (used to identify when the execution of the C code finished): DO NOT REMOVE!
    addr = 0x0100000 + 0x2000; // SRAM base address is 0x0100000.
    value = 0xDEADBEEF;
    write_to_address(addr, value);

    return 0;
}
