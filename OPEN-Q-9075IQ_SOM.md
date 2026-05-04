# Lantronix Open-Q™ 9075IQ SOM

## Reference Document

`docs/lantronix/MPB-00244-RevF-Open-Q-9075IQ.pdf` (Rev. F, © 2026 Lantronix)

- Product page: https://www.lantronix.com/open-q-9075IQ-som
- Manufacturer: **Lantronix** (official Qualcomm SoM partner for IQ-9075)

> This is the SoM (IQ-9075M) integrated in the Qualcomm Dragonwing IQ-9075 EVK.

---

## 1. Ordering Information

| Part Number | Description |
|---|---|
| `QC9075-1AN-JXT` | Open-Q 9075IQ SOM — 36 GB LPDDR5 — TAA compliant |
| `LOQ-9075IQ-EVK` | Open-Q 9075IQ EVK — 36 GB LPDDR5 SOM + accessories |

> Alternate SOM configurations available by **special order** (minimum order quantities apply)
> — e.g. different memory size. Contact Lantronix sales.

---

## 2. Form Factor

| Feature | Value |
|---|---|
| Type | LGA SOM (Land Grid Array) |
| Dimensions | **65 × 65 × 4.55 mm** |
| Input voltage | 3.3 V typical |
| Status | Production Ready |

---

## 3. Hardware Specifications

### 3.1 Processors

| Component | Detail |
|---|---|
| SoC | Qualcomm® IQ-9075 — 5nm LPE process |
| CPU | Kryo™ Gen 6 octa-core |
| CPU config | 1× Prime @ 3.36 GHz + 3× Gold @ 2.8 GHz + 2× Silver @ 2.0 GHz |
| CPU cache | Quad Kryo Gold Prime, 512 KB L2/core, targeting up to 2.36 GHz, 2 MB shared L3/cluster |
| GPU | Adreno™ 663 |
| AI Engine | Up to 100 INT8 TOPS |
| NPU | Dual Hexagon Tensor Processor (HTP) with Hexagon DSP, quad HVX, dual HMX co-processors |
| DSPs | 2× general-purpose Hexagon DSPs + 1× audio DSP |
| ISP | Spectra™ 690 |
| VPU | Adreno™ 765 video processing unit |
| DPU | Adreno™ 1199 display processing unit |
| Real-time subsystem | SAIL domain (Cortex-R52 based RTSS, MCU-like, independent boot) |

> **Note on CPU frequency**: The datasheet states "targeting up to 2.36 GHz" for the Quad Kryo Gold Prime cores. The "3.36 GHz" figure for the Prime core listed in the spec table is likely a Lantronix marketing claim for a specific binning configuration — the QCS9075 datasheet (Rev. AG) indicates a maximum of 2.361 GHz (optional up to 2.55 GHz). Verify with Lantronix for production binning.

### 3.2 Memory & Storage

| Feature | Value |
|---|---|
| RAM | 36 GB LPDDR5 @ 3200 MHz |
| Primary storage | 2× UFS 3.1 Gear4, 2-lane |
| NVMe | Via PCIe (non-bootable) |
| Boot flash | NOR flash — SAIL (RTSS) domain boot device |

### 3.3 Wireless

| Feature | Value |
|---|---|
| Wi-Fi | Wi-Fi 6 — 802.11ax, 2×2 MU-MIMO |
| Interface | External PCIe module |

### 3.4 Display

| Feature | Value |
|---|---|
| MIPI DSI | 2× 4-lane with VESA DSC v1.2 |
| DSI D-PHY | v1.2, up to 20 Gbps total |
| DSI C-PHY | v1.1, up to 34 Gbps total |
| eDP / DisplayPort | 4× eDP/DP v1.4, 8.1 Gbps/lane, 32.4 Gbps/port, MST, VESA DSC v1.2a + FEC |
| Max display resolution | 48 MP |
| Max concurrent displays | 5× 4K |

### 3.5 Camera

| Feature | Value |
|---|---|
| MIPI CSI | 4× ports — D-PHY 1.2 or C-PHY 2.0 |
| Max concurrent cameras | 16 |
| IFE processors | 2× IFE + 5× IFE Lite |
| Camera control I²C | 8× dedicated CCI I²C |

### 3.6 Video Performance

| Mode | Capability |
|---|---|
| Decode | Up to UHD275 — AV1, HEVC, H.264, H.265, VP9, MPEG-2 |
| Encode | Up to UHD170 — HEVC, H.264, H.265 |
| Concurrent | UHD120 decode + UHD60 encode, or UHD60 decode + UHD120 encode |

### 3.7 Audio

| Feature | Value |
|---|---|
| Interfaces | LS-I²S, PCM/TDM, High-Speed I²S |

### 3.8 High-Speed Connectivity

| Interface | Detail |
|---|---|
| PCIe | 1× Gen4 2-lane + 1× Gen4 4-lane |
| USB | 2× USB 3.1 Gen2 (HS + SS, host/device) + 1× USB 2.0 (HS, host/device) |
| Ethernet | 1× SAIL domain RGMII with MDIO — Ethernet with AVB |
| CAN-FD | **8× CAN-FD — SAIL domain** |
| SGMII | 2× up to 2.5 Gbps each (TSN) |

### 3.9 I/O Interfaces

QUP (UART, I²C, SPI master, SPI slave, QSPI), GPIO — main domain and SAIL domain GPIO ports

### 3.10 Operating Environment

| Feature | Value |
|---|---|
| Input voltage | 3.3 V typical |
| Junction temperature | **-40°C to +115°C** |

---

## 4. Software

| Feature | Value |
|---|---|
| OS | **Qualcomm® Linux** |

---

## 5. Certifications

| Certification | Status |
|---|---|
| REACH | Compliant |
| RoHS | Compliant |
| TAA | Compliant (`QC9075-1AN-JXT`) |

---

## 6. Engineering Services (Lantronix)

Lantronix offers turnkey product development or team augmentation:

- Camera development and tuning
- Voice control
- Machine learning
- Mechanical & RF design
- Thermal & power optimization

> 20+ years of hardware/software experience, 1200+ successful projects.

---

## 7. Target Applications

- Multi-camera and smart camera systems
- Autonomous mobile robots (AMRs)
- Industrial drones
- Industrial gateways
- Edge AI gateways
- Video processing box systems
- Retail

---

## 8. Context: SoC → SoM → Custom Product

```
QCS9075 SoC  (bare die, 25×25 mm FCBGA1723)
    └── Open-Q 9075IQ SOM  (65×65 mm LGA, 4.55 mm height)
            SoC + 36 GB LPDDR5 + NOR flash + Wi-Fi PCIe module
            └── IQ-9075 EVK Mainboard  (evaluation only)
            └── Your custom carrier board  (product design)
```

The SoM exposes all SoC interfaces via the LGA footprint. The custom carrier board provides:
- Power input (3.3 V)
- LGA land pattern (65 × 65 mm)
- Peripheral connectors (USB, PCIe, CSI, eDP, Ethernet, CAN-FD, etc.)

---

## 9. SoM Comparison: Open-Q 9075IQ vs Jetson Orin NX

| Feature | Open-Q 9075IQ SOM | Jetson Orin NX |
|---|---|---|
| Dimensions | 65 × 65 mm (LGA) | 69.6 × 45 mm (SO-DIMM) |
| Connector type | LGA — soldered, high vibration robustness | SO-DIMM edge connector — swappable |
| RAM | 36 GB LPDDR5 | 8 or 16 GB LPDDR5 |
| Junction temperature | -40°C to +115°C | -40°C to +85°C (industrial) |
| CAN-FD on SoM | **8× (SAIL/RTSS domain)** | None |
| Ethernet on SoM | RGMII + 2× SGMII 2.5 GbE TSN | 1× GbE (no TSN) |
| Real-time subsystem | Yes — SAIL domain (user-programmable) | Cortex-R5F (closed, NVIDIA only) |
| Wi-Fi | Wi-Fi 6, 802.11ax (external PCIe module) | Wi-Fi 5 (module dependent) |
| OS | Qualcomm Linux (Yocto + Ubuntu) | Ubuntu only (JetPack) |
| Yocto BSP | Official (Qualcomm meta-qcom) | Community (meta-tegra) |
| Certifications | REACH, RoHS, TAA | — |

> **LGA vs SO-DIMM**: The LGA format is soldered onto the carrier board — mechanically more robust for industrial/vibration environments. Unlike SO-DIMM (Jetson), it cannot be swapped without rework, which is acceptable for production designs but less convenient for prototyping.

*Copyright © 2026 Sylvain Pastor. Licensed under
[CC-BY-4.0](https://creativecommons.org/licenses/by/4.0/).*
