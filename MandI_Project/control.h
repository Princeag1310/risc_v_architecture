
// Purpose: Generate control signals from RISC-V opcode
#pragma once
#include "riscv_defs.h"

struct ControlSignals {
    bool RegWrite;
    bool MemRead;
    bool MemWrite;
    bool Branch;
    bool ALUSrc;
    bool MemToReg;
    bool Jump;
};

inline void control_unit(ap_uint<7> opcode, ControlSignals &ctrl) {
#pragma HLS INLINE

    // Default control signals
    ctrl.RegWrite = false;
    ctrl.MemRead  = false;
    ctrl.MemWrite = false;
    ctrl.Branch   = false;
    ctrl.ALUSrc   = false;
    ctrl.MemToReg = false;
    ctrl.Jump     = false;

    // Cast to native integer FIRST
    unsigned int opc = opcode.to_uint();

    switch (opc) {
        case 0x33:  // R-type
            ctrl.RegWrite = true;
            ctrl.ALUSrc   = false;
            break;

        case 0x13:  // I-type
            ctrl.RegWrite = true;
            ctrl.ALUSrc   = true;
            break;

        case 0x03:  // LOAD
            ctrl.RegWrite = true;
            ctrl.MemRead  = true;
            ctrl.MemToReg = true;
            ctrl.ALUSrc   = true;
            break;

        case 0x23:  // STORE
            ctrl.MemWrite = true;
            ctrl.ALUSrc   = true;
            break;

        case 0x63:  // BRANCH
            ctrl.Branch   = true;
            break;

        case 0x6F:  // JAL
        case 0x67:  // JALR
            ctrl.Jump     = true;
            ctrl.RegWrite = true;
            break;

        case 0x37:  // LUI
        case 0x17:  // AUIPC
            ctrl.RegWrite = true;
            ctrl.ALUSrc   = true;
            break;

        default:
            break;
    }
}
