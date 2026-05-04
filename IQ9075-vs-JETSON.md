# Qualcomm IQ-9075 vs NVIDIA Jetson - Comparative Analysis

## Reference Documents

- Qualcomm: `docs/80-73417-1_REV_AG_QCS9075_Data_Sheet.pdf` (Rev. AG, January 22, 2026)
- NVIDIA: Jetson Orin NX product brief (public specifications)

---

## 1. Target Jetson Module

The **Jetson Orin NX** is the closest NVIDIA equivalent to the QCS9075:

| QCS9075 variant | Closest Jetson |
|---|---|
| QCS9075-AA (96 Dense TOPS) | Jetson Orin NX 16 GB (100 TOPS) |
| QCS9075-AC (48 Dense TOPS) | Jetson Orin NX 8 GB (70 TOPS) |

The **Jetson AGX Orin** (275 TOPS) covers the upper sparse INT8 claim (200 TOPS) of the QCS9075-AA but represents a significantly higher power class.

| TOPS | Level | Typical Use Cases |
|---|---|---|
| < 10 TOPS | Basic AI | Simple voice recognition, wake word detection |
| 10 - 50 TOPS | Embedded AI | Smartphone, entry-level autonomous vehicle |
| 100 TOPS | Advanced real-time AI | Object detection, lightweight local LLM | 
| 1 000+ TOPS | Datacenter | Model training, large-scale inference |

---

## 2. Specifications Comparison

### 2.1 Processor

| Feature | QCS9075-AC | QCS9075-AA | Jetson Orin NX 8 GB | Jetson Orin NX 16 GB |
|---|---|---|---|---|
| CPU architecture | Arm v8.2 | Arm v8.2 | Arm v8.2 | Arm v8.2 |
| CPU | Kryo Gen 6 | Kryo Gen 6 | Cortex-A78AE | Cortex-A78AE |
| CPU cores | 8 | 8 | 8 | 8 |
| CPU frequency | 2.1 GHz | 2.36 GHz | 2.0 GHz | 2.0 GHz |
| Real-time subsystem | 4× Cortex-R52 @ 1.85 GHz | 4× Cortex-R52 @ 1.85 GHz | None | None |

### 2.2 Real-Time Subsystem (RTSS)

The RTSS is one of the most significant architectural differentiators of the QCS9075. It operates as an **independent MCU-like subsystem** with its own boot path, peripherals, and network stack - completely separate from the main application processor domain.

| Feature | QCS9075 | Jetson Orin NX |
|---|---|---|
| Real-time cores | 4× Cortex-R52 @ 1.85 GHz | 2× Cortex-R5F (RTCPU) |
| User-programmable | **Yes, open to user applications** | **No, closed, NVIDIA internal use only** |
| Supported RTOS | FreeRTOS, Zephyr, bare-metal, custom | N/A (not accessible) |
| Lock-step mode | Yes (configurable per pair) | Unknown (not documented) |
| Split mode | Yes (4 independent cores) | N/A |
| Independent boot | Yes (via OSPI/NOR flash) | No (controlled by NVIDIA firmware) |
| RTSS Ethernet | **1× RGMII with 1 GbE + TSN (AVB)** | N/A |
| RTSS CAN-FD | **8× CAN-FD, up to 10 Mbps each** | N/A (external chip required) |
| RTSS GPIO | 79 (RTSS_IO_0 to RTSS_IO_78) | N/A |
| RTSS QUP_SEs | 5× (UART/I2C/SPI) | N/A |
| RTSS clock | Dedicated 19.2 MHz RTSS_CXO | N/A |

**What this means in practice:**

- The RTSS is **fully open and user-programmable**. The user deploys their own firmware (FreeRTOS, Zephyr, bare-metal) on the Cortex-R52 cores, booted independently from NOR flash via OSPI, with no dependency on the Linux domain. This is confirmed by the datasheet: *"Independent booting capability through OSPI interface"* (§1.2, Processor table).
- The Jetson Orin NX also contains real-time Cortex-R5F cores (RTCPU), but they are **entirely closed**: NVIDIA uses them internally for power management and camera sequencing. No public SDK, no user access, no documentation. Users cannot run their own code on them.
- The QCS9075 RTSS manages **time-critical tasks** (motor control, sensor polling, safety watchdogs) with deterministic latency, without interference from the main Linux OS.
- The **1 GbE + TSN** port on the RTSS enables IEEE 802.1 time-sensitive networking (scheduled traffic, time synchronization) directly from the real-time domain - essential for industrial Ethernet protocols (EtherCAT, PROFINET RT, OPC-UA TSN PubSub).
- The **8× CAN-FD** interfaces are located entirely in the RTSS domain, allowing deterministic CAN bus management without any Linux kernel involvement.
- This architecture is equivalent to having a **fully programmable dedicated MCU** (e.g., STM32, TI TDA4) co-integrated on the same SoC - Jetson users must add a separate microcontroller board for equivalent functionality.

### 2.3 AI Performance

| Feature | QCS9075-AC | QCS9075-AA | Jetson Orin NX 8 GB | Jetson Orin NX 16 GB |
|---|---|---|---|---|
| AI accelerator | Hexagon Tensor Processor (HTP) | Hexagon Tensor Processor (HTP) | NVDLA v3 + PVA | NVDLA v3 + PVA |
| AI TOPS (INT8) | 48 Dense / 100 Sparse | 96 Dense / 200 Sparse | 70 TOPS | 100 TOPS |
| LLM inference | Llama 2 7B: 22 tokens/sec | Llama 2 7B: 22 tokens/sec | N/A (no published figure) | N/A (no published figure) |
| DSP | Dual Hexagon DSP (HVX + HMX) | Dual Hexagon DSP (HVX + HMX) | None | None |

### 2.4 GPU

| Feature | QCS9075-AC | QCS9075-AA | Jetson Orin NX 8 GB | Jetson Orin NX 16 GB |
|---|---|---|---|---|
| GPU | Adreno 663 | Adreno 663 | Ampere (1024 CUDA cores) | Ampere (1024 CUDA cores) |
| GPU frequency | 530 MHz | 800 MHz | up to 918 MHz | up to 918 MHz |
| Graphics APIs | Vulkan 1.2, OpenGL ES 3.2 | Vulkan 1.2, OpenGL ES 3.2 | Vulkan 1.3, OpenGL 4.6 | Vulkan 1.3, OpenGL 4.6 |
| Compute APIs | Vulkan 1.2, OpenCL 2.0, Adreno NN | Vulkan 1.2, OpenCL 2.0, Adreno NN | CUDA 11.4, cuDNN, TensorRT | CUDA 11.4, cuDNN, TensorRT |

### 2.5 Memory

| Feature | QCS9075 | Jetson Orin NX 8 GB | Jetson Orin NX 16 GB |
|---|---|---|---|
| RAM type | LPDDR5 | LPDDR5 | LPDDR5 |
| RAM speed | 3200 MHz | 3200 MHz | 3200 MHz |
| RAM capacity | Up to 36 GB (with inline ECC) | 8 GB | 16 GB |
| Memory channels | 6× 16-bit | 128-bit | 128-bit |
| ECC support | Yes (inline) | No | No |

### 2.6 Storage

| Feature | QCS9075 | Jetson Orin NX | Jetson Xavier NX / Nano |
|---|---|---|---|
| eMMC on-module | External (carrier board) | **External (carrier board)** | **Integrated on module (16 GB)** |
| NOR flash on-module | External (carrier board) | **External (carrier board)** | Integrated on module |
| Primary boot storage | 2× UFS 3.1 Gen4 (external) | NVMe via PCIe (external) | eMMC 5.1 (on-module) |
| Secondary storage | eMMC 5.1 (external) | microSD (external) | microSD |
| NVMe | Yes (via PCIe, non-bootable) | Yes (primary boot) | No |

**Note on Jetson storage generations:**

The Jetson Orin NX represents a break from previous Jetson modules (Xavier NX, Nano) which shipped with **eMMC and NOR flash integrated directly on the module**. On the Orin NX, both eMMC and NOR are **external to the module** and must be provided by the carrier board, similar to the QCS9075 SoC approach. This increases carrier board complexity but gives more flexibility on storage capacity and type.

The QCS9075 SoC follows the same external storage model: UFS, eMMC and NOR flash are all off-chip components placed on the carrier board or SoM.

### 2.7 Camera

| Feature | QCS9075 | Jetson Orin NX |
|---|---|---|
| ISP | Qualcomm Spectra 690 | NVIDIA ISP |
| Max cameras | 16 (with off-chip MIPI aggregation) | 6 |
| CSI ports | 4× 4-lane MIPI CSI2 | 4-lane + 2-lane |
| Max resolution | 12 MP per sensor | 12 MP per sensor |
| C-PHY support | Yes | No |

### 2.8 Display

| Feature | QCS9075 | Jetson Orin NX |
|---|---|---|
| Display outputs | Up to 12 displays | 1× HDMI 2.1, 1× DP 1.4 |
| Max resolution | 5× 4K @ 60 Hz | 1× 4K @ 60 Hz |
| DSI | 2× 4-lane MIPI DSI | 1× |
| DisplayPort | 4× eDP/DP v1.4 (via SerDes) | 1× DP 1.4 |

### 2.9 Connectivity

| Feature | QCS9075 | Jetson Orin NX |
|---|---|---|
| PCIe | 2× Gen4 (1×2-lane + 1×4-lane) | 3× Gen4 (1×4-lane, 2×2-lane) |
| USB | 2× USB 3.1 Gen2 + 1× USB 2.0 | 3× USB 3.2 Gen2 (Type-A + Type-C) |
| Ethernet | 2× 2.5 GbE with TSN (SGMII) | 1× GbE |
| CAN-FD | 8× (RTSS domain, up to 10 Mbps) | None (external chip required) |
| GPIO | 149 (main) + 79 (RTSS) | 40-pin header |
| UART/SPI/I2C | 21× QUP_SEs (main) + 5× (RTSS) | Limited to header pins |

### 2.10 Power

| Feature | QCS9075 (SoC only) | Jetson Orin NX (module) |
|---|---|---|
| Min power | 3.8 W | 10 W |
| Max power | 20 W | 25 W |
| Note | SoC only - add PMIC, DRAM, peripherals | Full module including RAM, storage |

### 2.11 Temperature & Industrial Grade

| Feature | QCS9075 | Jetson Orin NX |
|---|---|---|
| Junction temperature | -40°C to +115°C | -25°C to +85°C (industrial) |
| Qualification | Industrial grade (AEC-Q100 class) | Industrial variant available |

### 2.12 Operating System

| Feature | QCS9075 | Jetson Orin NX |
|---|---|---|
| Ubuntu | Yes (officially supported) | Yes, JetPack (officially supported) |
| Yocto Linux | **Yes, officially supported by Qualcomm** | Community only (meta-tegra, not supported by NVIDIA) |
| Yocto BSP layer | Qualcomm official meta-qcom | meta-tegra (third-party, community-maintained) |
| OS support model | Dual official support (Yocto + Ubuntu) | Ubuntu only (official) |

**Note on Yocto support:**

For industrial and embedded product development, Yocto Linux is the de facto standard - it enables a fully customized, minimal, reproducible OS image with fine-grained control over packages, kernel configuration, and security hardening.

- **QCS9075**: Qualcomm officially maintains and releases `meta-qcom`, the Yocto BSP layer for the IQ9 Series. It is part of Qualcomm's official SDK delivery and is supported by Qualcomm engineering teams.
- **Jetson Orin NX**: NVIDIA **does not officially support Yocto**. The community project `meta-tegra` exists and is actively maintained by third parties, but it is **not supported by NVIDIA**. Users adopting `meta-tegra` for production have no official NVIDIA support channel, no guaranteed update cadence with JetPack releases, and no security patch commitment from NVIDIA.

This is a significant difference for industrial OEMs and system integrators who require an official, vendor-backed Yocto BSP for product certification, long-term maintenance, and supply chain qualification.

---

## 3. Key Differentiators

### 3.1 Advantages of the QCS9075

- **Fully open and user-programmable RTSS**: 4× Cortex-R52 in lock-step or split mode, operating as an independent MCU-like subsystem with its own boot path, RTOS, GPIO, serial interfaces, and network stack. The user deploys their own firmware (FreeRTOS, Zephyr, bare-metal) - confirmed by the datasheet (*"Independent booting capability through OSPI interface"*). This is a fundamental architectural difference: Jetson also has Cortex-R5F cores (RTCPU) but they are **completely closed** - reserved for NVIDIA internal use, with no SDK, no documentation, and no user access whatsoever.
  - **1 GbE + TSN on the RTSS**: The RTSS has its own dedicated RGMII Ethernet port with Time-Sensitive Networking (IEEE 802.1 AVB/TSN). This enables deterministic industrial Ethernet (EtherCAT, PROFINET RT, OPC-UA TSN PubSub) managed entirely from the real-time domain, with no Linux jitter.
  - **8× CAN-FD on the RTSS**: All CAN-FD interfaces (up to 10 Mbps each) are located in the RTSS domain, ensuring deterministic CAN bus management independent of the main OS. Jetson Orin NX has zero native CAN-FD - external SPI-to-CAN controllers are required.
- **16-camera support**: Spectra 690 ISP supports up to 16 concurrent cameras with off-chip MIPI aggregation. Jetson Orin NX is limited to 6.
- **Extended temperature range**: Junction temperature up to +115°C vs +85°C for Jetson Orin NX industrial. Better suited for harsh environments.
- **Large memory capacity**: Up to 36 GB LPDDR5 with inline ECC, versus 16 GB maximum for Jetson Orin NX.
- **Lower SoC power floor**: 3.8 W minimum for the SoC enables more aggressive power optimization.
- **Official Yocto Linux support**: Qualcomm officially maintains `meta-qcom`, the Yocto BSP layer for the IQ9 Series, with engineering support and guaranteed update cadence. NVIDIA only officially supports Ubuntu via JetPack - the community `meta-tegra` Yocto layer for Jetson is not maintained or supported by NVIDIA. For industrial OEMs requiring a certified, reproducible, minimal OS image, this is a critical differentiator.
- **Audio subsystem (LPASS)**: Dedicated Hexagon DSP for audio, SDR-oriented HS-I2S interfaces - no equivalent on Jetson.

### 3.2 Advantages of the Jetson Orin NX

- **CUDA ecosystem**: Ampere GPU with CUDA 11.4, cuDNN, TensorRT - extensive ML/AI tooling and framework support (PyTorch, TensorFlow, TensorRT-LLM).
- **NVDLA + PVA**: Dedicated deep learning accelerator and programmable vision accelerator well integrated with NVIDIA's SW stack.
- **NVMe as primary boot device**: More flexible storage topology for development.
- **Broader display standard support**: HDMI 2.1 natively on module connector.
- **JetPack SDK**: Mature, well-documented SDK with broad community support.
- **More PCIe lanes**: 3× Gen4 slots available for expansion.

---

## 4. Summary Table

| Criteria | QCS9075 | Jetson Orin NX | Edge |
|---|---|---|---|
| AI TOPS | 48–96 Dense / 100–200 Sparse | 70–100 TOPS | Draw |
| CPU performance | 8-core Kryo Gen 6 @ 2.36 GHz | 8-core A78AE @ 2.0 GHz | QCS9075 |
| Real-time subsystem (RTSS) | Yes, 4× Cortex-R52, **user-programmable** (FreeRTOS/Zephyr/bare-metal) | 2× Cortex-R5F (RTCPU) - **closed, NVIDIA only, no user access** | **QCS9075** |
| RTSS 1 GbE + TSN | Yes - dedicated RGMII port on RTSS | **None** | **QCS9075** |
| RTSS CAN-FD | 8× on-chip (RTSS domain) | **None** (external chip required) | **QCS9075** |
| GPU compute ecosystem | Adreno + OpenCL | Ampere + CUDA | **Jetson** |
| AI SW ecosystem | Qualcomm AI Stack / QNN | NVIDIA JetPack / TensorRT | **Jetson** |
| Camera support | Up to 16 cameras | Up to 6 cameras | **QCS9075** |
| Display outputs | Up to 12 | Up to 2 | **QCS9075** |
| CAN-FD | 8× (on-chip, RTSS domain) | None | **QCS9075** |
| TSN Ethernet (main) | 2× 2.5 GbE (SGMII) | 1× GbE (no TSN) | **QCS9075** |
| Memory capacity | Up to 36 GB + ECC | Up to 16 GB, no ECC | **QCS9075** |
| Temperature range | -40°C to +115°C | -40°C to +85°C | **QCS9075** |
| Power efficiency | 3.8–20 W (SoC) | 10–25 W (module) | **QCS9075** |
| Yocto Linux support | **Official** (meta-qcom, Qualcomm-maintained) | Community only (meta-tegra, **not supported by NVIDIA**) | **QCS9075** |
| Ubuntu support | Yes (official) | Yes, JetPack (official) | Draw |
| Developer ecosystem | Growing | Mature | **Jetson** |

---

## 5. Positioning

| Use case | Recommended |
|---|---|
| Industrial automation / robotics with real-time control loops | **QCS9075** |
| Mixed-criticality systems (RT + AI on same SoC) | **QCS9075** |
| CAN-FD bus management (deterministic, no external MCU) | **QCS9075** |
| Time-sensitive networking (TSN / EtherCAT / PROFINET RT) | **QCS9075** |
| Multi-camera vision systems (>6 cameras) | **QCS9075** |
| Harsh environment (-40°C to +115°C) | **QCS9075** |
| Yocto-based product with official vendor BSP support | **QCS9075** |
| CUDA-based ML workloads, standard DNN frameworks | **Jetson Orin NX** |
| Rapid prototyping with existing NVIDIA SW stack | **Jetson Orin NX** |
| General-purpose edge AI with broad community support | **Jetson Orin NX** |

*Copyright © 2026 Sylvain Pastor. Licensed under
[CC-BY-4.0](https://creativecommons.org/licenses/by/4.0/).*
