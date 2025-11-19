// ==============================================================
// Vitis HLS - High-Level Synthesis from C, C++ and OpenCL v2025.1 (64-bit)
// Tool Version Limit: 2025.05
// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2025 Advanced Micro Devices, Inc. All Rights Reserved.
// 
// ==============================================================
#ifndef __linux__

#include "xstatus.h"
#ifdef SDT
#include "xparameters.h"
#endif
#include "xriscv_single_cycle.h"

extern XRiscv_single_cycle_Config XRiscv_single_cycle_ConfigTable[];

#ifdef SDT
XRiscv_single_cycle_Config *XRiscv_single_cycle_LookupConfig(UINTPTR BaseAddress) {
	XRiscv_single_cycle_Config *ConfigPtr = NULL;

	int Index;

	for (Index = (u32)0x0; XRiscv_single_cycle_ConfigTable[Index].Name != NULL; Index++) {
		if (!BaseAddress || XRiscv_single_cycle_ConfigTable[Index].Control_BaseAddress == BaseAddress) {
			ConfigPtr = &XRiscv_single_cycle_ConfigTable[Index];
			break;
		}
	}

	return ConfigPtr;
}

int XRiscv_single_cycle_Initialize(XRiscv_single_cycle *InstancePtr, UINTPTR BaseAddress) {
	XRiscv_single_cycle_Config *ConfigPtr;

	Xil_AssertNonvoid(InstancePtr != NULL);

	ConfigPtr = XRiscv_single_cycle_LookupConfig(BaseAddress);
	if (ConfigPtr == NULL) {
		InstancePtr->IsReady = 0;
		return (XST_DEVICE_NOT_FOUND);
	}

	return XRiscv_single_cycle_CfgInitialize(InstancePtr, ConfigPtr);
}
#else
XRiscv_single_cycle_Config *XRiscv_single_cycle_LookupConfig(u16 DeviceId) {
	XRiscv_single_cycle_Config *ConfigPtr = NULL;

	int Index;

	for (Index = 0; Index < XPAR_XRISCV_SINGLE_CYCLE_NUM_INSTANCES; Index++) {
		if (XRiscv_single_cycle_ConfigTable[Index].DeviceId == DeviceId) {
			ConfigPtr = &XRiscv_single_cycle_ConfigTable[Index];
			break;
		}
	}

	return ConfigPtr;
}

int XRiscv_single_cycle_Initialize(XRiscv_single_cycle *InstancePtr, u16 DeviceId) {
	XRiscv_single_cycle_Config *ConfigPtr;

	Xil_AssertNonvoid(InstancePtr != NULL);

	ConfigPtr = XRiscv_single_cycle_LookupConfig(DeviceId);
	if (ConfigPtr == NULL) {
		InstancePtr->IsReady = 0;
		return (XST_DEVICE_NOT_FOUND);
	}

	return XRiscv_single_cycle_CfgInitialize(InstancePtr, ConfigPtr);
}
#endif

#endif

