
#pragma once
#include "riscv_defs.h"



struct InstMem {
    // read instruction by byte-addressed PC (pc >> 2)
    inline u32 read(const u32 imem[IMEM_SIZE], u32 pc_byte_addr) const {
#pragma HLS INLINE
        ap_uint<10> idx = (pc_byte_addr >> 2);
        return imem[idx];
    }
};
