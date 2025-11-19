#pragma once
#include "riscv_defs.h"
#include "inst_mem.h"
#include "data_mem.h"
#include "control.h"
#include "reg_file.h"
#include "alu.h"
#include "imm_gen.h"

// ============================================================
//  RISC-V Single Cycle Processor - Top Function Declaration
//  This is the main HLS entry point used for synthesis/simulation
// ============================================================

// Function prototype for top-level module
void riscv_single_cycle(ap_uint<32> imem[IMEM_SIZE], ap_uint<32> dmem[DMEM_SIZE]);
