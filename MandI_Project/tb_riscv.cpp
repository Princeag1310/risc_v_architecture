

#include <iostream>
#include "riscv_single_cycle.h"
#include "riscv_defs.h"
#include "inst_mem.h"
#include "data_mem.h"
#include "control.h"
#include "reg_file.h"
#include "alu.h"
#include "imm_gen.h"
#include <iostream>
  // include top-level design

using namespace std;

int main() {
    // Initialize instruction and data memories
    static u32 imem[IMEM_SIZE];
    static u32 dmem[DMEM_SIZE];

    // =============================
    // PROGRAM: Simple Arithmetic + Memory test
    // =============================
    // RISC-V Assembly Equivalent:
    //   addi x1, x0, 5      ; x1 = 5
    //   addi x2, x0, 10     ; x2 = 10
    //   add  x3, x1, x2     ; x3 = x1 + x2 = 15
    //   sw   x3, 0(x0)      ; MEM[0] = 15
    //   lw   x4, 0(x0)      ; x4 = MEM[0] = 15
    //   addi x5, x4, 5      ; x5 = 20
    //   end (infinite loop)
    //
    // We'll encode each 32-bit instruction manually (RV32I)

    // Encoding helper (opcode/funct3/etc)
    // For clarity, these encodings are correct RV32I binary forms

    imem[0] = 0x00500093; // addi x1, x0, 5
    imem[1] = 0x00A00113; // addi x2, x0, 10
    imem[2] = 0x002081B3; // add x3, x1, x2
    imem[3] = 0x00302023; // sw x3, 0(x0)
    imem[4] = 0x00002103; // lw x4, 0(x0)
    imem[5] = 0x00510293; // addi x5, x4, 5
    imem[6] = 0x0000006F; // jal x0, 0 (infinite loop)

    // Zero-initialize data memory
    for (int i = 0; i < DMEM_SIZE; i++) {
        dmem[i] = 0;
    }

    cout << "=== Starting RISC-V Single Cycle Processor Simulation ===" << endl;

    // =============================
    // Simulate a few cycles
    // =============================
    for (int cycle = 0; cycle < 12; cycle++) {
        riscv_single_cycle(imem, dmem);
        cout << "Cycle " << cycle << " completed." << endl;
    }

    cout << "=== Simulation Finished ===" << endl;

    // =============================
    // Display Data Memory & Results
    // =============================
    cout << "\nData Memory[0] = " << dmem[0] << endl;

    // For internal verification, let's see if memory[0] = 15 expected
    if (dmem[0] == 15)
        cout << "Test PASSED: MEM[0] correctly = 15" << endl;
    else
        cout << "Test FAILED: MEM[0] = " << dmem[0] << " (expected 15)" << endl;

    cout << "\n=== End of Testbench ===" << endl;
    return 0;
}
