set moduleName riscv_single_cycle
set isTopModule 1
set isCombinational 0
set isDatapathOnly 0
set isPipelined 0
set isPipelined_legacy 0
set pipeline_type function
set FunctionProtocol ap_ctrl_hs
set isOneStateSeq 0
set ProfileFlag 0
set StallSigGenFlag 0
set isEnableWaveformDebug 1
set hasInterrupt 0
set DLRegFirstOffset 0
set DLRegItemOffset 0
set svuvm_can_support 1
set cdfgNum 2
set C_modelName {riscv_single_cycle}
set C_modelType { void 0 }
set ap_memory_interface_dict [dict create]
set C_modelArgList {
	{ IMEM int 32 regular {axi_master 0}  }
	{ DMEM int 32 regular {axi_master 2}  }
	{ imem_r int 64 regular {axi_slave 0}  }
	{ dmem_r int 64 regular {axi_slave 0}  }
}
set hasAXIMCache 0
set l_AXIML2Cache [list]
set AXIMCacheInstDict [dict create]
set C_modelArgMapList {[ 
	{ "Name" : "IMEM", "interface" : "axi_master", "bitwidth" : 32, "direction" : "READONLY", "bitSlice":[ {"cElement": [{"cName": "imem_r","offset": { "type": "dynamic","port_name": "imem_r","bundle": "control"},"direction": "READONLY"}]}]} , 
 	{ "Name" : "DMEM", "interface" : "axi_master", "bitwidth" : 32, "direction" : "READWRITE", "bitSlice":[ {"cElement": [{"cName": "dmem_r","offset": { "type": "dynamic","port_name": "dmem_r","bundle": "control"},"direction": "READWRITE"}]}]} , 
 	{ "Name" : "imem_r", "interface" : "axi_slave", "bundle":"control","type":"ap_none","bitwidth" : 64, "direction" : "READONLY", "offset" : {"in":16}, "offset_end" : {"in":27}} , 
 	{ "Name" : "dmem_r", "interface" : "axi_slave", "bundle":"control","type":"ap_none","bitwidth" : 64, "direction" : "READONLY", "offset" : {"in":28}, "offset_end" : {"in":39}} ]}
# RTL Port declarations: 
set portNum 127
set portList { 
	{ ap_clk sc_in sc_logic 1 clock -1 } 
	{ ap_rst_n sc_in sc_logic 1 reset -1 active_low_sync } 
	{ m_axi_IMEM_AWVALID sc_out sc_logic 1 signal 0 } 
	{ m_axi_IMEM_AWREADY sc_in sc_logic 1 signal 0 } 
	{ m_axi_IMEM_AWADDR sc_out sc_lv 64 signal 0 } 
	{ m_axi_IMEM_AWID sc_out sc_lv 1 signal 0 } 
	{ m_axi_IMEM_AWLEN sc_out sc_lv 8 signal 0 } 
	{ m_axi_IMEM_AWSIZE sc_out sc_lv 3 signal 0 } 
	{ m_axi_IMEM_AWBURST sc_out sc_lv 2 signal 0 } 
	{ m_axi_IMEM_AWLOCK sc_out sc_lv 2 signal 0 } 
	{ m_axi_IMEM_AWCACHE sc_out sc_lv 4 signal 0 } 
	{ m_axi_IMEM_AWPROT sc_out sc_lv 3 signal 0 } 
	{ m_axi_IMEM_AWQOS sc_out sc_lv 4 signal 0 } 
	{ m_axi_IMEM_AWREGION sc_out sc_lv 4 signal 0 } 
	{ m_axi_IMEM_AWUSER sc_out sc_lv 1 signal 0 } 
	{ m_axi_IMEM_WVALID sc_out sc_logic 1 signal 0 } 
	{ m_axi_IMEM_WREADY sc_in sc_logic 1 signal 0 } 
	{ m_axi_IMEM_WDATA sc_out sc_lv 32 signal 0 } 
	{ m_axi_IMEM_WSTRB sc_out sc_lv 4 signal 0 } 
	{ m_axi_IMEM_WLAST sc_out sc_logic 1 signal 0 } 
	{ m_axi_IMEM_WID sc_out sc_lv 1 signal 0 } 
	{ m_axi_IMEM_WUSER sc_out sc_lv 1 signal 0 } 
	{ m_axi_IMEM_ARVALID sc_out sc_logic 1 signal 0 } 
	{ m_axi_IMEM_ARREADY sc_in sc_logic 1 signal 0 } 
	{ m_axi_IMEM_ARADDR sc_out sc_lv 64 signal 0 } 
	{ m_axi_IMEM_ARID sc_out sc_lv 1 signal 0 } 
	{ m_axi_IMEM_ARLEN sc_out sc_lv 8 signal 0 } 
	{ m_axi_IMEM_ARSIZE sc_out sc_lv 3 signal 0 } 
	{ m_axi_IMEM_ARBURST sc_out sc_lv 2 signal 0 } 
	{ m_axi_IMEM_ARLOCK sc_out sc_lv 2 signal 0 } 
	{ m_axi_IMEM_ARCACHE sc_out sc_lv 4 signal 0 } 
	{ m_axi_IMEM_ARPROT sc_out sc_lv 3 signal 0 } 
	{ m_axi_IMEM_ARQOS sc_out sc_lv 4 signal 0 } 
	{ m_axi_IMEM_ARREGION sc_out sc_lv 4 signal 0 } 
	{ m_axi_IMEM_ARUSER sc_out sc_lv 1 signal 0 } 
	{ m_axi_IMEM_RVALID sc_in sc_logic 1 signal 0 } 
	{ m_axi_IMEM_RREADY sc_out sc_logic 1 signal 0 } 
	{ m_axi_IMEM_RDATA sc_in sc_lv 32 signal 0 } 
	{ m_axi_IMEM_RLAST sc_in sc_logic 1 signal 0 } 
	{ m_axi_IMEM_RID sc_in sc_lv 1 signal 0 } 
	{ m_axi_IMEM_RUSER sc_in sc_lv 1 signal 0 } 
	{ m_axi_IMEM_RRESP sc_in sc_lv 2 signal 0 } 
	{ m_axi_IMEM_BVALID sc_in sc_logic 1 signal 0 } 
	{ m_axi_IMEM_BREADY sc_out sc_logic 1 signal 0 } 
	{ m_axi_IMEM_BRESP sc_in sc_lv 2 signal 0 } 
	{ m_axi_IMEM_BID sc_in sc_lv 1 signal 0 } 
	{ m_axi_IMEM_BUSER sc_in sc_lv 1 signal 0 } 
	{ m_axi_DMEM_AWVALID sc_out sc_logic 1 signal 1 } 
	{ m_axi_DMEM_AWREADY sc_in sc_logic 1 signal 1 } 
	{ m_axi_DMEM_AWADDR sc_out sc_lv 64 signal 1 } 
	{ m_axi_DMEM_AWID sc_out sc_lv 1 signal 1 } 
	{ m_axi_DMEM_AWLEN sc_out sc_lv 8 signal 1 } 
	{ m_axi_DMEM_AWSIZE sc_out sc_lv 3 signal 1 } 
	{ m_axi_DMEM_AWBURST sc_out sc_lv 2 signal 1 } 
	{ m_axi_DMEM_AWLOCK sc_out sc_lv 2 signal 1 } 
	{ m_axi_DMEM_AWCACHE sc_out sc_lv 4 signal 1 } 
	{ m_axi_DMEM_AWPROT sc_out sc_lv 3 signal 1 } 
	{ m_axi_DMEM_AWQOS sc_out sc_lv 4 signal 1 } 
	{ m_axi_DMEM_AWREGION sc_out sc_lv 4 signal 1 } 
	{ m_axi_DMEM_AWUSER sc_out sc_lv 1 signal 1 } 
	{ m_axi_DMEM_WVALID sc_out sc_logic 1 signal 1 } 
	{ m_axi_DMEM_WREADY sc_in sc_logic 1 signal 1 } 
	{ m_axi_DMEM_WDATA sc_out sc_lv 32 signal 1 } 
	{ m_axi_DMEM_WSTRB sc_out sc_lv 4 signal 1 } 
	{ m_axi_DMEM_WLAST sc_out sc_logic 1 signal 1 } 
	{ m_axi_DMEM_WID sc_out sc_lv 1 signal 1 } 
	{ m_axi_DMEM_WUSER sc_out sc_lv 1 signal 1 } 
	{ m_axi_DMEM_ARVALID sc_out sc_logic 1 signal 1 } 
	{ m_axi_DMEM_ARREADY sc_in sc_logic 1 signal 1 } 
	{ m_axi_DMEM_ARADDR sc_out sc_lv 64 signal 1 } 
	{ m_axi_DMEM_ARID sc_out sc_lv 1 signal 1 } 
	{ m_axi_DMEM_ARLEN sc_out sc_lv 8 signal 1 } 
	{ m_axi_DMEM_ARSIZE sc_out sc_lv 3 signal 1 } 
	{ m_axi_DMEM_ARBURST sc_out sc_lv 2 signal 1 } 
	{ m_axi_DMEM_ARLOCK sc_out sc_lv 2 signal 1 } 
	{ m_axi_DMEM_ARCACHE sc_out sc_lv 4 signal 1 } 
	{ m_axi_DMEM_ARPROT sc_out sc_lv 3 signal 1 } 
	{ m_axi_DMEM_ARQOS sc_out sc_lv 4 signal 1 } 
	{ m_axi_DMEM_ARREGION sc_out sc_lv 4 signal 1 } 
	{ m_axi_DMEM_ARUSER sc_out sc_lv 1 signal 1 } 
	{ m_axi_DMEM_RVALID sc_in sc_logic 1 signal 1 } 
	{ m_axi_DMEM_RREADY sc_out sc_logic 1 signal 1 } 
	{ m_axi_DMEM_RDATA sc_in sc_lv 32 signal 1 } 
	{ m_axi_DMEM_RLAST sc_in sc_logic 1 signal 1 } 
	{ m_axi_DMEM_RID sc_in sc_lv 1 signal 1 } 
	{ m_axi_DMEM_RUSER sc_in sc_lv 1 signal 1 } 
	{ m_axi_DMEM_RRESP sc_in sc_lv 2 signal 1 } 
	{ m_axi_DMEM_BVALID sc_in sc_logic 1 signal 1 } 
	{ m_axi_DMEM_BREADY sc_out sc_logic 1 signal 1 } 
	{ m_axi_DMEM_BRESP sc_in sc_lv 2 signal 1 } 
	{ m_axi_DMEM_BID sc_in sc_lv 1 signal 1 } 
	{ m_axi_DMEM_BUSER sc_in sc_lv 1 signal 1 } 
	{ s_axi_CTRL_AWVALID sc_in sc_logic 1 signal -1 } 
	{ s_axi_CTRL_AWREADY sc_out sc_logic 1 signal -1 } 
	{ s_axi_CTRL_AWADDR sc_in sc_lv 4 signal -1 } 
	{ s_axi_CTRL_WVALID sc_in sc_logic 1 signal -1 } 
	{ s_axi_CTRL_WREADY sc_out sc_logic 1 signal -1 } 
	{ s_axi_CTRL_WDATA sc_in sc_lv 32 signal -1 } 
	{ s_axi_CTRL_WSTRB sc_in sc_lv 4 signal -1 } 
	{ s_axi_CTRL_ARVALID sc_in sc_logic 1 signal -1 } 
	{ s_axi_CTRL_ARREADY sc_out sc_logic 1 signal -1 } 
	{ s_axi_CTRL_ARADDR sc_in sc_lv 4 signal -1 } 
	{ s_axi_CTRL_RVALID sc_out sc_logic 1 signal -1 } 
	{ s_axi_CTRL_RREADY sc_in sc_logic 1 signal -1 } 
	{ s_axi_CTRL_RDATA sc_out sc_lv 32 signal -1 } 
	{ s_axi_CTRL_RRESP sc_out sc_lv 2 signal -1 } 
	{ s_axi_CTRL_BVALID sc_out sc_logic 1 signal -1 } 
	{ s_axi_CTRL_BREADY sc_in sc_logic 1 signal -1 } 
	{ s_axi_CTRL_BRESP sc_out sc_lv 2 signal -1 } 
	{ interrupt sc_out sc_logic 1 signal -1 } 
	{ s_axi_control_AWVALID sc_in sc_logic 1 signal -1 } 
	{ s_axi_control_AWREADY sc_out sc_logic 1 signal -1 } 
	{ s_axi_control_AWADDR sc_in sc_lv 6 signal -1 } 
	{ s_axi_control_WVALID sc_in sc_logic 1 signal -1 } 
	{ s_axi_control_WREADY sc_out sc_logic 1 signal -1 } 
	{ s_axi_control_WDATA sc_in sc_lv 32 signal -1 } 
	{ s_axi_control_WSTRB sc_in sc_lv 4 signal -1 } 
	{ s_axi_control_ARVALID sc_in sc_logic 1 signal -1 } 
	{ s_axi_control_ARREADY sc_out sc_logic 1 signal -1 } 
	{ s_axi_control_ARADDR sc_in sc_lv 6 signal -1 } 
	{ s_axi_control_RVALID sc_out sc_logic 1 signal -1 } 
	{ s_axi_control_RREADY sc_in sc_logic 1 signal -1 } 
	{ s_axi_control_RDATA sc_out sc_lv 32 signal -1 } 
	{ s_axi_control_RRESP sc_out sc_lv 2 signal -1 } 
	{ s_axi_control_BVALID sc_out sc_logic 1 signal -1 } 
	{ s_axi_control_BREADY sc_in sc_logic 1 signal -1 } 
	{ s_axi_control_BRESP sc_out sc_lv 2 signal -1 } 
}
set NewPortList {[ 
	{ "name": "s_axi_CTRL_AWADDR", "direction": "in", "datatype": "sc_lv", "bitwidth":4, "type": "signal", "bundle":{"name": "CTRL", "role": "AWADDR" },"address":[{"name":"riscv_single_cycle","role":"start","value":"0","valid_bit":"0"},{"name":"riscv_single_cycle","role":"continue","value":"0","valid_bit":"4"},{"name":"riscv_single_cycle","role":"auto_start","value":"0","valid_bit":"7"}] },
	{ "name": "s_axi_CTRL_AWVALID", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "CTRL", "role": "AWVALID" } },
	{ "name": "s_axi_CTRL_AWREADY", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "CTRL", "role": "AWREADY" } },
	{ "name": "s_axi_CTRL_WVALID", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "CTRL", "role": "WVALID" } },
	{ "name": "s_axi_CTRL_WREADY", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "CTRL", "role": "WREADY" } },
	{ "name": "s_axi_CTRL_WDATA", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "CTRL", "role": "WDATA" } },
	{ "name": "s_axi_CTRL_WSTRB", "direction": "in", "datatype": "sc_lv", "bitwidth":4, "type": "signal", "bundle":{"name": "CTRL", "role": "WSTRB" } },
	{ "name": "s_axi_CTRL_ARADDR", "direction": "in", "datatype": "sc_lv", "bitwidth":4, "type": "signal", "bundle":{"name": "CTRL", "role": "ARADDR" },"address":[{"name":"riscv_single_cycle","role":"start","value":"0","valid_bit":"0"},{"name":"riscv_single_cycle","role":"done","value":"0","valid_bit":"1"},{"name":"riscv_single_cycle","role":"idle","value":"0","valid_bit":"2"},{"name":"riscv_single_cycle","role":"ready","value":"0","valid_bit":"3"},{"name":"riscv_single_cycle","role":"auto_start","value":"0","valid_bit":"7"}] },
	{ "name": "s_axi_CTRL_ARVALID", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "CTRL", "role": "ARVALID" } },
	{ "name": "s_axi_CTRL_ARREADY", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "CTRL", "role": "ARREADY" } },
	{ "name": "s_axi_CTRL_RVALID", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "CTRL", "role": "RVALID" } },
	{ "name": "s_axi_CTRL_RREADY", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "CTRL", "role": "RREADY" } },
	{ "name": "s_axi_CTRL_RDATA", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "CTRL", "role": "RDATA" } },
	{ "name": "s_axi_CTRL_RRESP", "direction": "out", "datatype": "sc_lv", "bitwidth":2, "type": "signal", "bundle":{"name": "CTRL", "role": "RRESP" } },
	{ "name": "s_axi_CTRL_BVALID", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "CTRL", "role": "BVALID" } },
	{ "name": "s_axi_CTRL_BREADY", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "CTRL", "role": "BREADY" } },
	{ "name": "s_axi_CTRL_BRESP", "direction": "out", "datatype": "sc_lv", "bitwidth":2, "type": "signal", "bundle":{"name": "CTRL", "role": "BRESP" } },
	{ "name": "interrupt", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "CTRL", "role": "interrupt" } },
	{ "name": "s_axi_control_AWADDR", "direction": "in", "datatype": "sc_lv", "bitwidth":6, "type": "signal", "bundle":{"name": "control", "role": "AWADDR" },"address":[{"name":"imem_r","role":"data","value":"16"},{"name":"dmem_r","role":"data","value":"28"}] },
	{ "name": "s_axi_control_AWVALID", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "control", "role": "AWVALID" } },
	{ "name": "s_axi_control_AWREADY", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "control", "role": "AWREADY" } },
	{ "name": "s_axi_control_WVALID", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "control", "role": "WVALID" } },
	{ "name": "s_axi_control_WREADY", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "control", "role": "WREADY" } },
	{ "name": "s_axi_control_WDATA", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "control", "role": "WDATA" } },
	{ "name": "s_axi_control_WSTRB", "direction": "in", "datatype": "sc_lv", "bitwidth":4, "type": "signal", "bundle":{"name": "control", "role": "WSTRB" } },
	{ "name": "s_axi_control_ARADDR", "direction": "in", "datatype": "sc_lv", "bitwidth":6, "type": "signal", "bundle":{"name": "control", "role": "ARADDR" },"address":[] },
	{ "name": "s_axi_control_ARVALID", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "control", "role": "ARVALID" } },
	{ "name": "s_axi_control_ARREADY", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "control", "role": "ARREADY" } },
	{ "name": "s_axi_control_RVALID", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "control", "role": "RVALID" } },
	{ "name": "s_axi_control_RREADY", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "control", "role": "RREADY" } },
	{ "name": "s_axi_control_RDATA", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "control", "role": "RDATA" } },
	{ "name": "s_axi_control_RRESP", "direction": "out", "datatype": "sc_lv", "bitwidth":2, "type": "signal", "bundle":{"name": "control", "role": "RRESP" } },
	{ "name": "s_axi_control_BVALID", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "control", "role": "BVALID" } },
	{ "name": "s_axi_control_BREADY", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "control", "role": "BREADY" } },
	{ "name": "s_axi_control_BRESP", "direction": "out", "datatype": "sc_lv", "bitwidth":2, "type": "signal", "bundle":{"name": "control", "role": "BRESP" } }, 
 	{ "name": "ap_clk", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "clock", "bundle":{"name": "ap_clk", "role": "default" }} , 
 	{ "name": "ap_rst_n", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "reset", "bundle":{"name": "ap_rst_n", "role": "default" }} , 
 	{ "name": "m_axi_IMEM_AWVALID", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "IMEM", "role": "AWVALID" }} , 
 	{ "name": "m_axi_IMEM_AWREADY", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "IMEM", "role": "AWREADY" }} , 
 	{ "name": "m_axi_IMEM_AWADDR", "direction": "out", "datatype": "sc_lv", "bitwidth":64, "type": "signal", "bundle":{"name": "IMEM", "role": "AWADDR" }} , 
 	{ "name": "m_axi_IMEM_AWID", "direction": "out", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "IMEM", "role": "AWID" }} , 
 	{ "name": "m_axi_IMEM_AWLEN", "direction": "out", "datatype": "sc_lv", "bitwidth":8, "type": "signal", "bundle":{"name": "IMEM", "role": "AWLEN" }} , 
 	{ "name": "m_axi_IMEM_AWSIZE", "direction": "out", "datatype": "sc_lv", "bitwidth":3, "type": "signal", "bundle":{"name": "IMEM", "role": "AWSIZE" }} , 
 	{ "name": "m_axi_IMEM_AWBURST", "direction": "out", "datatype": "sc_lv", "bitwidth":2, "type": "signal", "bundle":{"name": "IMEM", "role": "AWBURST" }} , 
 	{ "name": "m_axi_IMEM_AWLOCK", "direction": "out", "datatype": "sc_lv", "bitwidth":2, "type": "signal", "bundle":{"name": "IMEM", "role": "AWLOCK" }} , 
 	{ "name": "m_axi_IMEM_AWCACHE", "direction": "out", "datatype": "sc_lv", "bitwidth":4, "type": "signal", "bundle":{"name": "IMEM", "role": "AWCACHE" }} , 
 	{ "name": "m_axi_IMEM_AWPROT", "direction": "out", "datatype": "sc_lv", "bitwidth":3, "type": "signal", "bundle":{"name": "IMEM", "role": "AWPROT" }} , 
 	{ "name": "m_axi_IMEM_AWQOS", "direction": "out", "datatype": "sc_lv", "bitwidth":4, "type": "signal", "bundle":{"name": "IMEM", "role": "AWQOS" }} , 
 	{ "name": "m_axi_IMEM_AWREGION", "direction": "out", "datatype": "sc_lv", "bitwidth":4, "type": "signal", "bundle":{"name": "IMEM", "role": "AWREGION" }} , 
 	{ "name": "m_axi_IMEM_AWUSER", "direction": "out", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "IMEM", "role": "AWUSER" }} , 
 	{ "name": "m_axi_IMEM_WVALID", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "IMEM", "role": "WVALID" }} , 
 	{ "name": "m_axi_IMEM_WREADY", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "IMEM", "role": "WREADY" }} , 
 	{ "name": "m_axi_IMEM_WDATA", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "IMEM", "role": "WDATA" }} , 
 	{ "name": "m_axi_IMEM_WSTRB", "direction": "out", "datatype": "sc_lv", "bitwidth":4, "type": "signal", "bundle":{"name": "IMEM", "role": "WSTRB" }} , 
 	{ "name": "m_axi_IMEM_WLAST", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "IMEM", "role": "WLAST" }} , 
 	{ "name": "m_axi_IMEM_WID", "direction": "out", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "IMEM", "role": "WID" }} , 
 	{ "name": "m_axi_IMEM_WUSER", "direction": "out", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "IMEM", "role": "WUSER" }} , 
 	{ "name": "m_axi_IMEM_ARVALID", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "IMEM", "role": "ARVALID" }} , 
 	{ "name": "m_axi_IMEM_ARREADY", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "IMEM", "role": "ARREADY" }} , 
 	{ "name": "m_axi_IMEM_ARADDR", "direction": "out", "datatype": "sc_lv", "bitwidth":64, "type": "signal", "bundle":{"name": "IMEM", "role": "ARADDR" }} , 
 	{ "name": "m_axi_IMEM_ARID", "direction": "out", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "IMEM", "role": "ARID" }} , 
 	{ "name": "m_axi_IMEM_ARLEN", "direction": "out", "datatype": "sc_lv", "bitwidth":8, "type": "signal", "bundle":{"name": "IMEM", "role": "ARLEN" }} , 
 	{ "name": "m_axi_IMEM_ARSIZE", "direction": "out", "datatype": "sc_lv", "bitwidth":3, "type": "signal", "bundle":{"name": "IMEM", "role": "ARSIZE" }} , 
 	{ "name": "m_axi_IMEM_ARBURST", "direction": "out", "datatype": "sc_lv", "bitwidth":2, "type": "signal", "bundle":{"name": "IMEM", "role": "ARBURST" }} , 
 	{ "name": "m_axi_IMEM_ARLOCK", "direction": "out", "datatype": "sc_lv", "bitwidth":2, "type": "signal", "bundle":{"name": "IMEM", "role": "ARLOCK" }} , 
 	{ "name": "m_axi_IMEM_ARCACHE", "direction": "out", "datatype": "sc_lv", "bitwidth":4, "type": "signal", "bundle":{"name": "IMEM", "role": "ARCACHE" }} , 
 	{ "name": "m_axi_IMEM_ARPROT", "direction": "out", "datatype": "sc_lv", "bitwidth":3, "type": "signal", "bundle":{"name": "IMEM", "role": "ARPROT" }} , 
 	{ "name": "m_axi_IMEM_ARQOS", "direction": "out", "datatype": "sc_lv", "bitwidth":4, "type": "signal", "bundle":{"name": "IMEM", "role": "ARQOS" }} , 
 	{ "name": "m_axi_IMEM_ARREGION", "direction": "out", "datatype": "sc_lv", "bitwidth":4, "type": "signal", "bundle":{"name": "IMEM", "role": "ARREGION" }} , 
 	{ "name": "m_axi_IMEM_ARUSER", "direction": "out", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "IMEM", "role": "ARUSER" }} , 
 	{ "name": "m_axi_IMEM_RVALID", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "IMEM", "role": "RVALID" }} , 
 	{ "name": "m_axi_IMEM_RREADY", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "IMEM", "role": "RREADY" }} , 
 	{ "name": "m_axi_IMEM_RDATA", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "IMEM", "role": "RDATA" }} , 
 	{ "name": "m_axi_IMEM_RLAST", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "IMEM", "role": "RLAST" }} , 
 	{ "name": "m_axi_IMEM_RID", "direction": "in", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "IMEM", "role": "RID" }} , 
 	{ "name": "m_axi_IMEM_RUSER", "direction": "in", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "IMEM", "role": "RUSER" }} , 
 	{ "name": "m_axi_IMEM_RRESP", "direction": "in", "datatype": "sc_lv", "bitwidth":2, "type": "signal", "bundle":{"name": "IMEM", "role": "RRESP" }} , 
 	{ "name": "m_axi_IMEM_BVALID", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "IMEM", "role": "BVALID" }} , 
 	{ "name": "m_axi_IMEM_BREADY", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "IMEM", "role": "BREADY" }} , 
 	{ "name": "m_axi_IMEM_BRESP", "direction": "in", "datatype": "sc_lv", "bitwidth":2, "type": "signal", "bundle":{"name": "IMEM", "role": "BRESP" }} , 
 	{ "name": "m_axi_IMEM_BID", "direction": "in", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "IMEM", "role": "BID" }} , 
 	{ "name": "m_axi_IMEM_BUSER", "direction": "in", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "IMEM", "role": "BUSER" }} , 
 	{ "name": "m_axi_DMEM_AWVALID", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "DMEM", "role": "AWVALID" }} , 
 	{ "name": "m_axi_DMEM_AWREADY", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "DMEM", "role": "AWREADY" }} , 
 	{ "name": "m_axi_DMEM_AWADDR", "direction": "out", "datatype": "sc_lv", "bitwidth":64, "type": "signal", "bundle":{"name": "DMEM", "role": "AWADDR" }} , 
 	{ "name": "m_axi_DMEM_AWID", "direction": "out", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "DMEM", "role": "AWID" }} , 
 	{ "name": "m_axi_DMEM_AWLEN", "direction": "out", "datatype": "sc_lv", "bitwidth":8, "type": "signal", "bundle":{"name": "DMEM", "role": "AWLEN" }} , 
 	{ "name": "m_axi_DMEM_AWSIZE", "direction": "out", "datatype": "sc_lv", "bitwidth":3, "type": "signal", "bundle":{"name": "DMEM", "role": "AWSIZE" }} , 
 	{ "name": "m_axi_DMEM_AWBURST", "direction": "out", "datatype": "sc_lv", "bitwidth":2, "type": "signal", "bundle":{"name": "DMEM", "role": "AWBURST" }} , 
 	{ "name": "m_axi_DMEM_AWLOCK", "direction": "out", "datatype": "sc_lv", "bitwidth":2, "type": "signal", "bundle":{"name": "DMEM", "role": "AWLOCK" }} , 
 	{ "name": "m_axi_DMEM_AWCACHE", "direction": "out", "datatype": "sc_lv", "bitwidth":4, "type": "signal", "bundle":{"name": "DMEM", "role": "AWCACHE" }} , 
 	{ "name": "m_axi_DMEM_AWPROT", "direction": "out", "datatype": "sc_lv", "bitwidth":3, "type": "signal", "bundle":{"name": "DMEM", "role": "AWPROT" }} , 
 	{ "name": "m_axi_DMEM_AWQOS", "direction": "out", "datatype": "sc_lv", "bitwidth":4, "type": "signal", "bundle":{"name": "DMEM", "role": "AWQOS" }} , 
 	{ "name": "m_axi_DMEM_AWREGION", "direction": "out", "datatype": "sc_lv", "bitwidth":4, "type": "signal", "bundle":{"name": "DMEM", "role": "AWREGION" }} , 
 	{ "name": "m_axi_DMEM_AWUSER", "direction": "out", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "DMEM", "role": "AWUSER" }} , 
 	{ "name": "m_axi_DMEM_WVALID", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "DMEM", "role": "WVALID" }} , 
 	{ "name": "m_axi_DMEM_WREADY", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "DMEM", "role": "WREADY" }} , 
 	{ "name": "m_axi_DMEM_WDATA", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "DMEM", "role": "WDATA" }} , 
 	{ "name": "m_axi_DMEM_WSTRB", "direction": "out", "datatype": "sc_lv", "bitwidth":4, "type": "signal", "bundle":{"name": "DMEM", "role": "WSTRB" }} , 
 	{ "name": "m_axi_DMEM_WLAST", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "DMEM", "role": "WLAST" }} , 
 	{ "name": "m_axi_DMEM_WID", "direction": "out", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "DMEM", "role": "WID" }} , 
 	{ "name": "m_axi_DMEM_WUSER", "direction": "out", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "DMEM", "role": "WUSER" }} , 
 	{ "name": "m_axi_DMEM_ARVALID", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "DMEM", "role": "ARVALID" }} , 
 	{ "name": "m_axi_DMEM_ARREADY", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "DMEM", "role": "ARREADY" }} , 
 	{ "name": "m_axi_DMEM_ARADDR", "direction": "out", "datatype": "sc_lv", "bitwidth":64, "type": "signal", "bundle":{"name": "DMEM", "role": "ARADDR" }} , 
 	{ "name": "m_axi_DMEM_ARID", "direction": "out", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "DMEM", "role": "ARID" }} , 
 	{ "name": "m_axi_DMEM_ARLEN", "direction": "out", "datatype": "sc_lv", "bitwidth":8, "type": "signal", "bundle":{"name": "DMEM", "role": "ARLEN" }} , 
 	{ "name": "m_axi_DMEM_ARSIZE", "direction": "out", "datatype": "sc_lv", "bitwidth":3, "type": "signal", "bundle":{"name": "DMEM", "role": "ARSIZE" }} , 
 	{ "name": "m_axi_DMEM_ARBURST", "direction": "out", "datatype": "sc_lv", "bitwidth":2, "type": "signal", "bundle":{"name": "DMEM", "role": "ARBURST" }} , 
 	{ "name": "m_axi_DMEM_ARLOCK", "direction": "out", "datatype": "sc_lv", "bitwidth":2, "type": "signal", "bundle":{"name": "DMEM", "role": "ARLOCK" }} , 
 	{ "name": "m_axi_DMEM_ARCACHE", "direction": "out", "datatype": "sc_lv", "bitwidth":4, "type": "signal", "bundle":{"name": "DMEM", "role": "ARCACHE" }} , 
 	{ "name": "m_axi_DMEM_ARPROT", "direction": "out", "datatype": "sc_lv", "bitwidth":3, "type": "signal", "bundle":{"name": "DMEM", "role": "ARPROT" }} , 
 	{ "name": "m_axi_DMEM_ARQOS", "direction": "out", "datatype": "sc_lv", "bitwidth":4, "type": "signal", "bundle":{"name": "DMEM", "role": "ARQOS" }} , 
 	{ "name": "m_axi_DMEM_ARREGION", "direction": "out", "datatype": "sc_lv", "bitwidth":4, "type": "signal", "bundle":{"name": "DMEM", "role": "ARREGION" }} , 
 	{ "name": "m_axi_DMEM_ARUSER", "direction": "out", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "DMEM", "role": "ARUSER" }} , 
 	{ "name": "m_axi_DMEM_RVALID", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "DMEM", "role": "RVALID" }} , 
 	{ "name": "m_axi_DMEM_RREADY", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "DMEM", "role": "RREADY" }} , 
 	{ "name": "m_axi_DMEM_RDATA", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "DMEM", "role": "RDATA" }} , 
 	{ "name": "m_axi_DMEM_RLAST", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "DMEM", "role": "RLAST" }} , 
 	{ "name": "m_axi_DMEM_RID", "direction": "in", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "DMEM", "role": "RID" }} , 
 	{ "name": "m_axi_DMEM_RUSER", "direction": "in", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "DMEM", "role": "RUSER" }} , 
 	{ "name": "m_axi_DMEM_RRESP", "direction": "in", "datatype": "sc_lv", "bitwidth":2, "type": "signal", "bundle":{"name": "DMEM", "role": "RRESP" }} , 
 	{ "name": "m_axi_DMEM_BVALID", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "DMEM", "role": "BVALID" }} , 
 	{ "name": "m_axi_DMEM_BREADY", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "DMEM", "role": "BREADY" }} , 
 	{ "name": "m_axi_DMEM_BRESP", "direction": "in", "datatype": "sc_lv", "bitwidth":2, "type": "signal", "bundle":{"name": "DMEM", "role": "BRESP" }} , 
 	{ "name": "m_axi_DMEM_BID", "direction": "in", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "DMEM", "role": "BID" }} , 
 	{ "name": "m_axi_DMEM_BUSER", "direction": "in", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "DMEM", "role": "BUSER" }}  ]}

set ArgLastReadFirstWriteLatency {
	riscv_single_cycle {
		IMEM {Type I LastRead 8 FirstWrite -1}
		DMEM {Type IO LastRead 16 FirstWrite 10}
		imem_r {Type I LastRead 0 FirstWrite -1}
		dmem_r {Type I LastRead 0 FirstWrite -1}
		pc {Type IO LastRead -1 FirstWrite -1}
		riscv_single_cycle_ap_uint_32_ap_uint_32_rf_1 {Type IO LastRead -1 FirstWrite -1}
		riscv_single_cycle_ap_uint_32_ap_uint_32_rf_2 {Type IO LastRead -1 FirstWrite -1}
		riscv_single_cycle_ap_uint_32_ap_uint_32_rf_3 {Type IO LastRead -1 FirstWrite -1}
		riscv_single_cycle_ap_uint_32_ap_uint_32_rf_4 {Type IO LastRead -1 FirstWrite -1}
		riscv_single_cycle_ap_uint_32_ap_uint_32_rf_5 {Type IO LastRead -1 FirstWrite -1}
		riscv_single_cycle_ap_uint_32_ap_uint_32_rf_6 {Type IO LastRead -1 FirstWrite -1}
		riscv_single_cycle_ap_uint_32_ap_uint_32_rf_7 {Type IO LastRead -1 FirstWrite -1}
		riscv_single_cycle_ap_uint_32_ap_uint_32_rf_8 {Type IO LastRead -1 FirstWrite -1}
		riscv_single_cycle_ap_uint_32_ap_uint_32_rf_9 {Type IO LastRead -1 FirstWrite -1}
		p_ZZ18riscv_single_cycleP7ap_uintILi32EES1_E2rf_10 {Type IO LastRead -1 FirstWrite -1}
		p_ZZ18riscv_single_cycleP7ap_uintILi32EES1_E2rf_11 {Type IO LastRead -1 FirstWrite -1}
		p_ZZ18riscv_single_cycleP7ap_uintILi32EES1_E2rf_12 {Type IO LastRead -1 FirstWrite -1}
		p_ZZ18riscv_single_cycleP7ap_uintILi32EES1_E2rf_13 {Type IO LastRead -1 FirstWrite -1}
		p_ZZ18riscv_single_cycleP7ap_uintILi32EES1_E2rf_14 {Type IO LastRead -1 FirstWrite -1}
		p_ZZ18riscv_single_cycleP7ap_uintILi32EES1_E2rf_15 {Type IO LastRead -1 FirstWrite -1}
		p_ZZ18riscv_single_cycleP7ap_uintILi32EES1_E2rf_16 {Type IO LastRead -1 FirstWrite -1}
		p_ZZ18riscv_single_cycleP7ap_uintILi32EES1_E2rf_17 {Type IO LastRead -1 FirstWrite -1}
		p_ZZ18riscv_single_cycleP7ap_uintILi32EES1_E2rf_18 {Type IO LastRead -1 FirstWrite -1}
		p_ZZ18riscv_single_cycleP7ap_uintILi32EES1_E2rf_19 {Type IO LastRead -1 FirstWrite -1}
		p_ZZ18riscv_single_cycleP7ap_uintILi32EES1_E2rf_20 {Type IO LastRead -1 FirstWrite -1}
		p_ZZ18riscv_single_cycleP7ap_uintILi32EES1_E2rf_21 {Type IO LastRead -1 FirstWrite -1}
		p_ZZ18riscv_single_cycleP7ap_uintILi32EES1_E2rf_22 {Type IO LastRead -1 FirstWrite -1}
		p_ZZ18riscv_single_cycleP7ap_uintILi32EES1_E2rf_23 {Type IO LastRead -1 FirstWrite -1}
		p_ZZ18riscv_single_cycleP7ap_uintILi32EES1_E2rf_24 {Type IO LastRead -1 FirstWrite -1}
		p_ZZ18riscv_single_cycleP7ap_uintILi32EES1_E2rf_25 {Type IO LastRead -1 FirstWrite -1}
		p_ZZ18riscv_single_cycleP7ap_uintILi32EES1_E2rf_26 {Type IO LastRead -1 FirstWrite -1}
		p_ZZ18riscv_single_cycleP7ap_uintILi32EES1_E2rf_27 {Type IO LastRead -1 FirstWrite -1}
		p_ZZ18riscv_single_cycleP7ap_uintILi32EES1_E2rf_28 {Type IO LastRead -1 FirstWrite -1}
		p_ZZ18riscv_single_cycleP7ap_uintILi32EES1_E2rf_29 {Type IO LastRead -1 FirstWrite -1}
		p_ZZ18riscv_single_cycleP7ap_uintILi32EES1_E2rf_30 {Type IO LastRead -1 FirstWrite -1}
		p_ZZ18riscv_single_cycleP7ap_uintILi32EES1_E2rf_31 {Type IO LastRead -1 FirstWrite -1}}}

set hasDtUnsupportedChannel 0

set PerformanceInfo {[
	{"Name" : "Latency", "Min" : "16", "Max" : "16"}
	, {"Name" : "Interval", "Min" : "8", "Max" : "8"}
]}

set PipelineEnableSignalInfo {[
	{"Pipeline" : "0", "EnableSignal" : "ap_enable_pp0"}
]}

set Spec2ImplPortList { 
	IMEM { m_axi {  { m_axi_IMEM_AWVALID VALID 1 1 }  { m_axi_IMEM_AWREADY READY 0 1 }  { m_axi_IMEM_AWADDR ADDR 1 64 }  { m_axi_IMEM_AWID ID 1 1 }  { m_axi_IMEM_AWLEN SIZE 1 8 }  { m_axi_IMEM_AWSIZE BURST 1 3 }  { m_axi_IMEM_AWBURST LOCK 1 2 }  { m_axi_IMEM_AWLOCK CACHE 1 2 }  { m_axi_IMEM_AWCACHE PROT 1 4 }  { m_axi_IMEM_AWPROT QOS 1 3 }  { m_axi_IMEM_AWQOS REGION 1 4 }  { m_axi_IMEM_AWREGION USER 1 4 }  { m_axi_IMEM_AWUSER DATA 1 1 }  { m_axi_IMEM_WVALID VALID 1 1 }  { m_axi_IMEM_WREADY READY 0 1 }  { m_axi_IMEM_WDATA FIFONUM 1 32 }  { m_axi_IMEM_WSTRB STRB 1 4 }  { m_axi_IMEM_WLAST LAST 1 1 }  { m_axi_IMEM_WID ID 1 1 }  { m_axi_IMEM_WUSER DATA 1 1 }  { m_axi_IMEM_ARVALID VALID 1 1 }  { m_axi_IMEM_ARREADY READY 0 1 }  { m_axi_IMEM_ARADDR ADDR 1 64 }  { m_axi_IMEM_ARID ID 1 1 }  { m_axi_IMEM_ARLEN SIZE 1 8 }  { m_axi_IMEM_ARSIZE BURST 1 3 }  { m_axi_IMEM_ARBURST LOCK 1 2 }  { m_axi_IMEM_ARLOCK CACHE 1 2 }  { m_axi_IMEM_ARCACHE PROT 1 4 }  { m_axi_IMEM_ARPROT QOS 1 3 }  { m_axi_IMEM_ARQOS REGION 1 4 }  { m_axi_IMEM_ARREGION USER 1 4 }  { m_axi_IMEM_ARUSER DATA 1 1 }  { m_axi_IMEM_RVALID VALID 0 1 }  { m_axi_IMEM_RREADY READY 1 1 }  { m_axi_IMEM_RDATA FIFONUM 0 32 }  { m_axi_IMEM_RLAST LAST 0 1 }  { m_axi_IMEM_RID ID 0 1 }  { m_axi_IMEM_RUSER DATA 0 1 }  { m_axi_IMEM_RRESP RESP 0 2 }  { m_axi_IMEM_BVALID VALID 0 1 }  { m_axi_IMEM_BREADY READY 1 1 }  { m_axi_IMEM_BRESP RESP 0 2 }  { m_axi_IMEM_BID ID 0 1 }  { m_axi_IMEM_BUSER DATA 0 1 } } }
	DMEM { m_axi {  { m_axi_DMEM_AWVALID VALID 1 1 }  { m_axi_DMEM_AWREADY READY 0 1 }  { m_axi_DMEM_AWADDR ADDR 1 64 }  { m_axi_DMEM_AWID ID 1 1 }  { m_axi_DMEM_AWLEN SIZE 1 8 }  { m_axi_DMEM_AWSIZE BURST 1 3 }  { m_axi_DMEM_AWBURST LOCK 1 2 }  { m_axi_DMEM_AWLOCK CACHE 1 2 }  { m_axi_DMEM_AWCACHE PROT 1 4 }  { m_axi_DMEM_AWPROT QOS 1 3 }  { m_axi_DMEM_AWQOS REGION 1 4 }  { m_axi_DMEM_AWREGION USER 1 4 }  { m_axi_DMEM_AWUSER DATA 1 1 }  { m_axi_DMEM_WVALID VALID 1 1 }  { m_axi_DMEM_WREADY READY 0 1 }  { m_axi_DMEM_WDATA FIFONUM 1 32 }  { m_axi_DMEM_WSTRB STRB 1 4 }  { m_axi_DMEM_WLAST LAST 1 1 }  { m_axi_DMEM_WID ID 1 1 }  { m_axi_DMEM_WUSER DATA 1 1 }  { m_axi_DMEM_ARVALID VALID 1 1 }  { m_axi_DMEM_ARREADY READY 0 1 }  { m_axi_DMEM_ARADDR ADDR 1 64 }  { m_axi_DMEM_ARID ID 1 1 }  { m_axi_DMEM_ARLEN SIZE 1 8 }  { m_axi_DMEM_ARSIZE BURST 1 3 }  { m_axi_DMEM_ARBURST LOCK 1 2 }  { m_axi_DMEM_ARLOCK CACHE 1 2 }  { m_axi_DMEM_ARCACHE PROT 1 4 }  { m_axi_DMEM_ARPROT QOS 1 3 }  { m_axi_DMEM_ARQOS REGION 1 4 }  { m_axi_DMEM_ARREGION USER 1 4 }  { m_axi_DMEM_ARUSER DATA 1 1 }  { m_axi_DMEM_RVALID VALID 0 1 }  { m_axi_DMEM_RREADY READY 1 1 }  { m_axi_DMEM_RDATA FIFONUM 0 32 }  { m_axi_DMEM_RLAST LAST 0 1 }  { m_axi_DMEM_RID ID 0 1 }  { m_axi_DMEM_RUSER DATA 0 1 }  { m_axi_DMEM_RRESP RESP 0 2 }  { m_axi_DMEM_BVALID VALID 0 1 }  { m_axi_DMEM_BREADY READY 1 1 }  { m_axi_DMEM_BRESP RESP 0 2 }  { m_axi_DMEM_BID ID 0 1 }  { m_axi_DMEM_BUSER DATA 0 1 } } }
}

set maxi_interface_dict [dict create]
dict set maxi_interface_dict DMEM { CHANNEL_NUM 0 BUNDLE DMEM NUM_READ_OUTSTANDING 16 NUM_WRITE_OUTSTANDING 16 MAX_READ_BURST_LENGTH 16 MAX_WRITE_BURST_LENGTH 16 READ_WRITE_MODE READ_WRITE}
dict set maxi_interface_dict IMEM { CHANNEL_NUM 0 BUNDLE IMEM NUM_READ_OUTSTANDING 16 NUM_WRITE_OUTSTANDING 16 MAX_READ_BURST_LENGTH 16 MAX_WRITE_BURST_LENGTH 16 READ_WRITE_MODE READ_ONLY}

# RTL port scheduling information:
set fifoSchedulingInfoList { 
}

# RTL bus port read request latency information:
set busReadReqLatencyList { 
	{ IMEM 1 }
	{ DMEM 1 }
}

# RTL bus port write response latency information:
set busWriteResLatencyList { 
	{ IMEM 1 }
	{ DMEM 1 }
}

# RTL array port load latency information:
set memoryLoadLatencyList { 
}
