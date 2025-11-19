
#pragma once
#include "riscv_defs.h"

// Single immediate generator that selects the right immediate
// based on the opcode field inside the instruction.
inline s32 imm_gen(u32 inst) {
#pragma HLS INLINE
    ap_uint<7> opcode = inst.range(6,0);
    unsigned int opc = opcode.to_uint();

    // I-type immediate (inst[31:20]) default
    if (opc == 0x13 || opc == 0x03 || opc == 0x67) {
        // sign-extend inst[31:20]
        ap_int<12> imm12 = inst.range(31,20);
        return (s32)imm12;
    }
    // S-type (store) imm = inst[31:25|11:7]
    else if (opc == 0x23) {
        ap_uint<7> imm11_5 = inst.range(31,25);
        ap_uint<5> imm4_0  = inst.range(11,7);
        ap_int<12> imm = ( (ap_int<12>)( (imm11_5, imm4_0) ) );
        return (s32)imm;
    }
    // B-type (branch) imm = inst[31|7|30:25|11:8] << 1
    else if (opc == 0x63) {
        ap_uint<1> imm12 = inst[31];
        ap_uint<1> imm11 = inst[7];
        ap_uint<6> imm10_5 = inst.range(30,25);
        ap_uint<4> imm4_1  = inst.range(11,8);
        ap_int<13> imm = (ap_int<13>)( (imm12, imm11, imm10_5, imm4_1, (ap_uint<1>)0) );
        return (s32)imm;
    }
    // U-type (LUI/AUIPC): inst[31:12] << 12
    else if (opc == 0x37 || opc == 0x17) {
        ap_uint<20> imm31_12 = inst.range(31,12);
        ap_int<32> imm = ( (ap_int<32>)( (imm31_12, (ap_uint<12>)0) ) );
        return (s32)imm;
    }
    // J-type (JAL) imm = inst[31|19:12|20|30:21] << 1
    else if (opc == 0x6F) {
        ap_uint<1> imm20 = inst[31];
        ap_uint<8> imm19_12 = inst.range(19,12);
        ap_uint<1> imm11 = inst[20];
        ap_uint<10> imm10_1 = inst.range(30,21);
        ap_int<21> imm = (ap_int<21>)( (imm20, imm19_12, imm11, imm10_1, (ap_uint<1>)0) );
        return (s32)imm;
    }
    // Fallback: immediate = 0
    return (s32)0;
}
