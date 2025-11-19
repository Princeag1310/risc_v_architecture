
#pragma once
#include "riscv_defs.h"

// Simple data memory wrapper. Word-addressed memory (32-bit words).
// read/write use word index (address >> 2). This matches riscv_single_cycle.cpp

struct DataMem {
    // read a word from dmem by word-index
    inline u32 read(u32 dmem[DMEM_SIZE], u32 word_index) const {
#pragma HLS INLINE
        ap_uint<10> idx = word_index;
        return dmem[idx];
    }

    // write a word to dmem by word-index
    inline void write(u32 dmem[DMEM_SIZE], u32 word_index, u32 data) {
#pragma HLS INLINE
        ap_uint<10> idx = word_index;
        dmem[idx] = data;
    }
};
