// ==============================================================
// Vitis HLS - High-Level Synthesis from C, C++ and OpenCL v2025.1 (64-bit)
// Tool Version Limit: 2025.05
// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2025 Advanced Micro Devices, Inc. All Rights Reserved.
// 
// ==============================================================
#ifndef XRISCV_SINGLE_CYCLE_H
#define XRISCV_SINGLE_CYCLE_H

#ifdef __cplusplus
extern "C" {
#endif

/***************************** Include Files *********************************/
#ifndef __linux__
#include "xil_types.h"
#include "xil_assert.h"
#include "xstatus.h"
#include "xil_io.h"
#else
#include <stdint.h>
#include <assert.h>
#include <dirent.h>
#include <fcntl.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <sys/mman.h>
#include <unistd.h>
#include <stddef.h>
#endif
#include "xriscv_single_cycle_hw.h"

/**************************** Type Definitions ******************************/
#ifdef __linux__
typedef uint8_t u8;
typedef uint16_t u16;
typedef uint32_t u32;
typedef uint64_t u64;
#else
typedef struct {
#ifdef SDT
    char *Name;
#else
    u16 DeviceId;
#endif
    u64 Control_BaseAddress;
    u64 Ctrl_BaseAddress;
} XRiscv_single_cycle_Config;
#endif

typedef struct {
    u64 Control_BaseAddress;
    u64 Ctrl_BaseAddress;
    u32 IsReady;
} XRiscv_single_cycle;

typedef u32 word_type;

/***************** Macros (Inline Functions) Definitions *********************/
#ifndef __linux__
#define XRiscv_single_cycle_WriteReg(BaseAddress, RegOffset, Data) \
    Xil_Out32((BaseAddress) + (RegOffset), (u32)(Data))
#define XRiscv_single_cycle_ReadReg(BaseAddress, RegOffset) \
    Xil_In32((BaseAddress) + (RegOffset))
#else
#define XRiscv_single_cycle_WriteReg(BaseAddress, RegOffset, Data) \
    *(volatile u32*)((BaseAddress) + (RegOffset)) = (u32)(Data)
#define XRiscv_single_cycle_ReadReg(BaseAddress, RegOffset) \
    *(volatile u32*)((BaseAddress) + (RegOffset))

#define Xil_AssertVoid(expr)    assert(expr)
#define Xil_AssertNonvoid(expr) assert(expr)

#define XST_SUCCESS             0
#define XST_DEVICE_NOT_FOUND    2
#define XST_OPEN_DEVICE_FAILED  3
#define XIL_COMPONENT_IS_READY  1
#endif

/************************** Function Prototypes *****************************/
#ifndef __linux__
#ifdef SDT
int XRiscv_single_cycle_Initialize(XRiscv_single_cycle *InstancePtr, UINTPTR BaseAddress);
XRiscv_single_cycle_Config* XRiscv_single_cycle_LookupConfig(UINTPTR BaseAddress);
#else
int XRiscv_single_cycle_Initialize(XRiscv_single_cycle *InstancePtr, u16 DeviceId);
XRiscv_single_cycle_Config* XRiscv_single_cycle_LookupConfig(u16 DeviceId);
#endif
int XRiscv_single_cycle_CfgInitialize(XRiscv_single_cycle *InstancePtr, XRiscv_single_cycle_Config *ConfigPtr);
#else
int XRiscv_single_cycle_Initialize(XRiscv_single_cycle *InstancePtr, const char* InstanceName);
int XRiscv_single_cycle_Release(XRiscv_single_cycle *InstancePtr);
#endif

void XRiscv_single_cycle_Start(XRiscv_single_cycle *InstancePtr);
u32 XRiscv_single_cycle_IsDone(XRiscv_single_cycle *InstancePtr);
u32 XRiscv_single_cycle_IsIdle(XRiscv_single_cycle *InstancePtr);
u32 XRiscv_single_cycle_IsReady(XRiscv_single_cycle *InstancePtr);
void XRiscv_single_cycle_EnableAutoRestart(XRiscv_single_cycle *InstancePtr);
void XRiscv_single_cycle_DisableAutoRestart(XRiscv_single_cycle *InstancePtr);

void XRiscv_single_cycle_Set_imem_r(XRiscv_single_cycle *InstancePtr, u64 Data);
u64 XRiscv_single_cycle_Get_imem_r(XRiscv_single_cycle *InstancePtr);
void XRiscv_single_cycle_Set_dmem_r(XRiscv_single_cycle *InstancePtr, u64 Data);
u64 XRiscv_single_cycle_Get_dmem_r(XRiscv_single_cycle *InstancePtr);

void XRiscv_single_cycle_InterruptGlobalEnable(XRiscv_single_cycle *InstancePtr);
void XRiscv_single_cycle_InterruptGlobalDisable(XRiscv_single_cycle *InstancePtr);
void XRiscv_single_cycle_InterruptEnable(XRiscv_single_cycle *InstancePtr, u32 Mask);
void XRiscv_single_cycle_InterruptDisable(XRiscv_single_cycle *InstancePtr, u32 Mask);
void XRiscv_single_cycle_InterruptClear(XRiscv_single_cycle *InstancePtr, u32 Mask);
u32 XRiscv_single_cycle_InterruptGetEnabled(XRiscv_single_cycle *InstancePtr);
u32 XRiscv_single_cycle_InterruptGetStatus(XRiscv_single_cycle *InstancePtr);

#ifdef __cplusplus
}
#endif

#endif
