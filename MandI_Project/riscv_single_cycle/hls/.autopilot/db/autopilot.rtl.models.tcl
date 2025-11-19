set SynModuleInfo {
  {SRCNAME riscv_single_cycle MODELNAME riscv_single_cycle RTLNAME riscv_single_cycle IS_TOP 1
    SUBMODULES {
      {MODELNAME riscv_single_cycle_sparsemux_63_5_32_1_1 RTLNAME riscv_single_cycle_sparsemux_63_5_32_1_1 BINDTYPE op TYPE sparsemux IMPL compactencoding_dontcare}
      {MODELNAME riscv_single_cycle_IMEM_m_axi RTLNAME riscv_single_cycle_IMEM_m_axi BINDTYPE interface TYPE adapter IMPL m_axi}
      {MODELNAME riscv_single_cycle_DMEM_m_axi RTLNAME riscv_single_cycle_DMEM_m_axi BINDTYPE interface TYPE adapter IMPL m_axi}
      {MODELNAME riscv_single_cycle_CTRL_s_axi RTLNAME riscv_single_cycle_CTRL_s_axi BINDTYPE interface TYPE interface_s_axilite}
      {MODELNAME riscv_single_cycle_control_s_axi RTLNAME riscv_single_cycle_control_s_axi BINDTYPE interface TYPE interface_s_axilite}
    }
  }
}
