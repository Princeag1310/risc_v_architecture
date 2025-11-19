// alu.h
#pragma once
#include "riscv_defs.h"

// ALU: determine operation by opcode/funct3/funct7.
// Returns 32-bit result (u32). All decisions use native ints.

inline u32 alu_execute(ap_uint<7> opcode,
                       ap_uint<3> funct3,
                       ap_uint<7> funct7,
                       u32 a, u32 b) {
#pragma HLS INLINE
    // Convert to native unsigned ints for decisions
    unsigned int opc = opcode.to_uint();
    unsigned int f3  = funct3.to_uint();
    unsigned int f7  = funct7.to_uint();

    // Default: add
    u32 res = 0;

    if (opc == 0x33) {
        // R-type: use funct3/funct7
        switch (f3) {
            case 0x0:
                if (f7 == 0x20) res = (u32)((s32)a - (s32)b); // SUB
                else res = a + b; // ADD
                break;
            case 0x1: res = a << (b & 0x1F); break; // SLL
            case 0x2: res = ( (s32)a < (s32)b ) ? 1U : 0U; break; // SLT
            case 0x3: res = ( a < b ) ? 1U : 0U; break; // SLTU
            case 0x4: res = a ^ b; break; // XOR
            case 0x5:
                if (f7 == 0x20) res = (u32)((s32)a >> (b & 0x1F)); // SRA
                else res = a >> (b & 0x1F); // SRL
                break;
            case 0x6: res = a | b; break; // OR
            case 0x7: res = a & b; break; // AND
            default: res = 0; break;
        }
    } else {
        // I-type / memory / branches use ALU add or shift variants
        switch (opc) {
            case 0x13: // OP-IMM
                switch (f3) {
                    case 0x0: res = a + b; break; // ADDI
                    case 0x2: res = ((s32)a < (s32)b) ? 1U:0U; break; // SLTI
                    case 0x3: res = (a < b) ? 1U:0U; break; // SLTIU
                    case 0x4: res = a ^ b; break; // XORI
                    case 0x6: res = a | b; break; // ORI
                    case 0x7: res = a & b; break; // ANDI
                    case 0x1: res = a << (b & 0x1F); break; // SLLI
                    case 0x5:
                        if ((f7 & 0x20) == 0x20) res = (u32)((s32)a >> (b & 0x1F)); // SRAI
                        else res = a >> (b & 0x1F); // SRLI
                        break;
                    default: res = 0; break;
                }
                break;
            case 0x03: // LOAD: address calc
            case 0x23: // STORE: address calc
            case 0x17: // AUIPC
            case 0x37: // LUI (we will handle elsewhere)
            case 0x6F: // JAL
            case 0x67: // JALR
                // default address computation (add)
                res = a + b;
                break;
            case 0x63: // BRANCH: typically subtract to test equality
                res = (s32)a - (s32)b;
                break;
            default:
                res = a + b;
                break;
        }
    }

    return res;
}
