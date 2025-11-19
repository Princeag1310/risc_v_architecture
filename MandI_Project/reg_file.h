// reg_file.h
#pragma once
#include "riscv_defs.h"

// Simple register file class with read/write API.
// regfile[0] is hardwired to 0.

struct RegFile {
    u32 regs[32];

    RegFile() {
#pragma HLS ARRAY_PARTITION variable=regs complete dim=1
        // initialize to zero
        for (int i=0;i<32;i++) {
#pragma HLS UNROLL
            regs[i] = 0;
        }
    }

    // read a register (returns 32-bit value)
    inline u32 read(u5 addr) const {
#pragma HLS INLINE
        unsigned int idx = addr.to_uint();
        if (idx == 0) return (u32)0;
        return regs[idx];
    }

    // write a register (ignore writes to x0)
    inline void write(u5 addr, u32 data) {
#pragma HLS INLINE
        unsigned int idx = addr.to_uint();
        if (idx != 0) regs[idx] = data;
    }
};
