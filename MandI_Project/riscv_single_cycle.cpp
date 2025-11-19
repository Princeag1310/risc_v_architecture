

#include "riscv_defs.h"
#include "control.h"
#include "imm_gen.h"
#include "alu.h"
#include "reg_file.h"
#include "inst_mem.h"
#include "data_mem.h"

void riscv_single_cycle(u32 imem[IMEM_SIZE], u32 dmem[DMEM_SIZE]) {
#pragma HLS INTERFACE m_axi port=imem offset=slave bundle=IMEM
#pragma HLS INTERFACE m_axi port=dmem offset=slave bundle=DMEM
#pragma HLS INTERFACE s_axilite port=return bundle=CTRL
#pragma HLS PIPELINE II=1

    // =====================
    // Persistent state
    // =====================
    static u32 pc = 0;
    static RegFile rf;
    static DataMem dataMem;
    static InstMem instMem;

    // =====================
    // Fetch
    // =====================
    u32 inst_word = imem[pc >> 2];

    ap_uint<7> opcode = inst_word.range(6, 0);
    u5 rd   = inst_word.range(11, 7);
    u3 funct3 = inst_word.range(14, 12);
    u5 rs1  = inst_word.range(19, 15);
    u5 rs2  = inst_word.range(24, 20);
    ap_uint<7> funct7 = inst_word.range(31, 25);

    // =====================
    // Decode
    // =====================
    ControlSignals ctrl;
    control_unit(opcode, ctrl);

    s32 imm = imm_gen(inst_word);

    // =====================
    // Execute
    // =====================
    s32 rdata1 = rf.read(rs1);
    s32 rdata2 = rf.read(rs2);
    s32 alu_in2 = ctrl.ALUSrc ? imm : rdata2;
    s32 alu_result = alu_execute(opcode, funct3, funct7, rdata1, alu_in2);

    // =====================
    // Memory
    // =====================
    s32 mem_data = 0;
    if (ctrl.MemRead) {
        mem_data = dataMem.read(dmem, alu_result >> 2);
    } else if (ctrl.MemWrite) {
        dataMem.write(dmem, alu_result >> 2, rdata2);
    }

    // =====================
    // Write-back
    // =====================
    if (ctrl.RegWrite) {
        s32 wb_data = ctrl.MemToReg ? mem_data : alu_result;
        rf.write(rd, wb_data);
    }

    // =====================
    // Branch / Jump logic
    // =====================
    bool take_branch = false;
    unsigned int opc = opcode.to_uint();  // convert to native integer

    switch (opc) {
        case 0x63:  // BRANCH
            if (alu_result == 0) take_branch = true;
            break;
        case 0x6F:  // JAL
        case 0x67:  // JALR
            take_branch = true;
            break;
        default:
            break;
    }

    // =====================
    // Update Program Counter
    // =====================
    if (take_branch)
        pc = pc + imm;
    else
        pc = pc + 4;
}
