
// Common type definitions and constants for RISC-V HLS

#pragma once
#include <ap_int.h>

// ===== Basic types =====
typedef ap_uint<32> u32;
typedef ap_int<32>  s32;
typedef ap_uint<5>  u5;
typedef ap_uint<3>  u3;
typedef ap_uint<2>  u2;
typedef ap_uint<7>  u7;   // added for 7-bit opcodes

// ===== Memory sizes (adjustable) =====
const int IMEM_SIZE = 1024; // Instruction memory size (words)
const int DMEM_SIZE = 1024; // Data memory size (words)

// ===== Opcode constants =====
static const u7 OPC_R      = 0x33;
static const u7 OPC_I      = 0x13;
static const u7 OPC_LOAD   = 0x03;
static const u7 OPC_STORE  = 0x23;
static const u7 OPC_BRANCH = 0x63;
static const u7 OPC_JAL    = 0x6F;
static const u7 OPC_JALR   = 0x67;
static const u7 OPC_LUI    = 0x37;
static const u7 OPC_AUIPC  = 0x17;
