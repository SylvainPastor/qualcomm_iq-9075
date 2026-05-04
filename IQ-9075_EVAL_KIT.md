# Qualcomm Dragonwing IQ-9075 Evaluation Kit

## Reference Document

`docs/80-90441-253_REV_AE_Qualcomm_Dragonwing_IQ-9075_Evaluation_Kit_user_guide_–_Ubuntu.pdf`
(Rev. AE, November 2, 2025)

---

## 1. Architecture Overview

The EVK is a two-layer hardware stack:

```
┌──────────────────────────────────────┐
│         Mezzanine card (optional)    │  ← GMSL, RBx, eMMC, expansion
├──────────────────────────────────────┤
│            EVK Mainboard             │  ← Connectors, peripherals, sensors
│  ┌───────────────────────────────┐   │
│  │       IQ-9075M Module         │   │  ← SoM: SoC + LPDDR5 + 4× PMIC
│  │  ┌─────────────────────────┐  │   │
│  │  │    IQ-9075 SoC (QCS9075)│  │   │
│  │  └─────────────────────────┘  │   │
│  └───────────────────────────────┘   │
└──────────────────────────────────────┘
```

- **SoC**: IQ-9075 (QCS9075-AA), 8-core Kryo Gen 6, up to 2.55 GHz
- **Module (IQ-9075M)**: SoC + 3× 12 GB LPDDR5 chips + 4× PMM8650AU PMIC
- **Mainboard**: all connectors, storage, Wi-Fi/BT, sensors, expansion

---

## 2. What's in the Box

| Item | Description |
|---|---|
| Dragonwing IQ-9075 EVK | Main board with bottom case |
| Top cover + mini screwdriver | Protective enclosure |
| Power supply | Type-C with barrel plug adapter |
| USB Type-C cable | With Type-A adapter — ADB / flashing |
| Micro USB cable | With Type-A adapter — serial/debug UART |
| Mini DisplayPort to DP cable | Display output |
| Two mini speakers | Connected via I²S amp |
| PCIe edge card adapter | For NVMe M.2 expansion |
| Pick tool | To access DIP switches |
| Pin row header | For low-speed connector (JLS1) |

---

## 3. Hardware Specifications

| Interface or Feature | Description |
|---|---|
| SoC | IQ-9075 (QCS9075-AA) — part of IQ-9075M module |
| Memory | 3× 12 GB LPDDR5 @ 3200 MHz = **36 GB total** — part of IQ-9075M module |
| PMIC | 4× PMM8650AU — part of IQ-9075M module |
| External MCU | Not present |
| Storage | 2× 128 GB UFS 3.1 (Gear4), micro-SD, EEPROM (MAC addresses), eMMC via mezzanine |
| NOR Flash | 2 Gbit via OSPI (RTSS boot device) |
| Display | 4 total: 2× mini-DP (EDP0/EDP1, one with MST), 2× DSI (one to DSI flex/touchscreen, one to expansion) |
| Camera | 4× quad deserializers, 4× MIPI CSI (C-PHY or D-PHY) — OV9282, IMX577 validated |
| USB | USB0 Type-C (USB 3.1 Gen2, host/device), USB1 Type-C (USB 3.1 Gen2, host), USB2 Micro USB (USB 2.0, host) |
| Wi-Fi / Bluetooth | M.2 module NFA765A, 2× printed antennas (BT shared with one WLAN antenna) |
| PCIe | 1× PCIe x4 slot (mainboard) OR expansion (via DIP switch), 1× M.2 E-key (Wi-Fi) OR expansion |
| Ethernet | RJ45 — 2.5 GbE (SGMII, QCA8081 PHY) |
| CAN / CAN-FD | 1× CAN/CAN-FD on low-speed header (JLS1), full 8× CAN accessible via SAIL/RTSS on mezzanine |
| Audio | 1× I²S mic (MMICT5848), 2× I²S speaker amps (MAX98357A), additional I²S on GPIOs |
| Sensors | IMU: ICM-42688 (TDK InvenSense, I²C), Temp: TMP411DQDGKRQ1 (Texas Instruments, SPI) — connected to RTSS domain |
| TPM | ST33HTPH2x32AHE4 on mainboard (EVT-WNC version) |
| Low-speed expansion | JLS1 — 3.3 V, 40-pin: CAN, SPI, I²C, UART, I²S, GPIOs |
| High-speed expansion | 4× B2B connectors (JEXP1–JEXP4), 120-pin each — DSI, CSI, EDP, PCIe, RGMII, OSPI, CAN, I²S, GPIOs |
| Debug UART | Micro USB (JTAC) via FT4232HL FTDI chip |
| JTAG | 20-pin header (FTSH-110-01-L-D-RA-K, 1.27 mm pitch) |
| Power input | Barrel jack JPWR, **12 V–36 V DC**, max board consumption ~70 W |
| Thermal | Fan-based cooling (PWM), TI AMC6821SQDBQRQ1 fan controller |
| RGB LED | LED1 — software-controlled via GPIOs |

---

## 4. Connectors Reference

### 4.1 External Ports (side panels)

| Side | Connectors |
|---|---|
| Front | USB2 (Micro), USB0 (Type-C), USB1 (Type-C), ETH0 (RJ45 2.5GbE), DisplayPort0, DisplayPort1, micro-SD |
| Right | PCIe x4, CSI3, CSI2, CSI1, CSI0 |
| Back | 12–36 VDC barrel, JTAG, JTAC (debug UART), DIP switches (S2/S3), ON/OFF |
| Left | Mode DIP switch (S1), Low-speed header (JLS1), Speakers |

### 4.2 Board Connectors

| Reference | Function |
|---|---|
| JPWR | DC barrel jack, 12–36 V input |
| JLS1 | Low-speed I/O header, 40-pin, 3.3 V — CAN, UART, SPI, I²C, I²S, GPIOs |
| JEXP1–JEXP4 | High-speed B2B mezzanine, 120-pin each |
| JCAM0–JCAM3 | MIPI CSI0–CSI3 camera receptacles |
| JEDP0–JEDP1 | mini-DP display connectors |
| JETH | Ethernet RJ45 (2.5 GbE) |
| JUSB0–JUSB1 | USB Type-C (USB0, USB1) |
| JUSB2 | Micro USB (USB2) |
| JDISP | DSI display flex connector (touchscreen) |
| JTAC | Micro USB — debug UART (FT4232HL) |
| JTAG | 20-pin JTAG header |
| JPCIE | PCIe x4 full-size connector |
| JRST | Tactile switch — graceful system reset |
| S4 | Slide switch — power or automation control |

### 4.3 DIP Switches

| Switch | ON | OFF (factory default) |
|---|---|---|
| SW1-1 | PCIe0 → mezzanine | PCIe0 → Wi-Fi module |
| SW1-2 | PCIe1 → mezzanine | PCIe1 → mainboard PCIe x4 |
| SW1-3 | SDIO → mezzanine | SDIO → micro-SD card |
| SW1-4 | DSI0 → mezzanine | DSI0 → mainboard DSI flex |
| SW1-5 | CSI0 → mezzanine | CSI0 → mainboard CSI flex |
| SW1-6 | CSI1 → mezzanine | CSI1 → mainboard CSI flex |
| SW1-7 | CSI1 → mezzanine | CSI2 → mainboard CSI flex |
| SW1-8 | CSI2 → mezzanine | CSI3 → mainboard CSI flex |
| SW2-1 | Main domain forced USB boot/EDL | no impact |
| SW2-2 | Main domain fastboot | no impact |
| SW2-3 | Main + SAIL domain forced USB boot/EDL | no impact (both domains enter EDL together) |
| SW2-4 | SAIL domain fastboot | no impact |
| SW3-1 | OSPI → mezzanine | OSPI → onboard NOR flash |
| SW3-3 | Watchdog disabled | RAM dump enabled |
| SW3-4 | Boot from eMMC | Boot from UFS (default) |

> **Note:** SW4, SW7, SW8, SW9 are reserved for internal use — do not change.

### 4.4 LEDs

| Reference | Color | Function |
|---|---|---|
| DS1 | Green | Reserved for debugging |
| DS8 | Green | Ethernet status |
| DS9 | Green | Ethernet status |
| DS10 | Green | VREG_3P3_SIP indicator |
| DS11 | Orange | VREG_3P3_SIP indicator |
| LED1 | RGB | Software-controlled via GPIOs |

---

## 5. Storage Details

| Device | Interface | Part Number | Capacity | Notes |
|---|---|---|---|---|
| UFS0 (U38) | UFS 3.1 Gear4 | THGJFGT0T25BA (Kioxia) | 128 GB | Main domain primary boot device |
| UFS1 | UFS 3.1 Gear4 | — | 128 GB | Secondary UFS |
| NOR Flash (U41) | OSPI (RTSS) | MX66UW2G345GXRR00 | 2 Gbit | RTSS boot device |
| EEPROM (U20) | I²C | EEPROM93LC46B-I/SN (Microchip) | 1 Kbit | MAC addresses (Ethernet + Wi-Fi/BT) |
| micro-SD | SDIO (SDC1) | — | — | Via analog switch, or routed to mezzanine |
| eMMC | SDIO (SDC1) | — | — | Via mezzanine card only |

---

## 6. Camera Interface

- **4× MIPI CSI** ports (CSI0–CSI3), each via analog switch (TMUX646ZECR)
- Both **C-PHY and D-PHY** modes supported
- Validated sensors: **OV9282**, **IMX577**
- GMSL cameras supported via optional **GMSL mezzanine** (ordered separately)
- Validated concurrent configuration: 2× YUV GMSL (Port2/Port3) + 2× MIPI CSI (CSI0/CSI1)
- CSI ports routable to mainboard connectors OR mezzanine via DIP switches (SW1-5 to SW1-8)

---

## 7. Audio

| Component | Interface | Part | Role |
|---|---|---|---|
| Speaker amps (×2) | HS0_MI2S | MAX98357AETE+ | Stereo output, onboard |
| Microphone | HS2_MI2S | MMICT5848-00-012 | Mono input, onboard (right side default) |
| I²S MUX | — | TMUX1574PWR | Switches between onboard and mezzanine |

- Speakers use I²S amp (MAX98357A) — both L/R driven by HS0_MI2S (shared stereo)
- Microphone uses HS2_MI2S interface
- Both can be optionally routed to mezzanine connectors (JEXP2)

---

## 8. Debug Interfaces

| Interface | Connector | Chip | Notes |
|---|---|---|---|
| Serial / UART | JTAC (Micro USB) | FT4232HL (FTDI) | Primary debug console — 115200 baud typical |
| JTAG | JTAG header (20-pin, 1.27 mm) | — | Part: FTSH-110-01-L-D-RA-K, adapter 65-PM339-1 may be needed |
| ADB / Flash | JUSB0 (USB Type-C) | — | USB 3.1 Gen2 — ADB connection and image flashing |

---

## 9. Power

- **Input**: 12 V–36 V DC via barrel jack (JACK-C-PC-10A-RA(R))
- **Max board power**: ~70 W (requires active fan cooling)
- **4× PMM8650AU PMICs** on the IQ-9075M module manage all SoC, DRAM, and peripheral rails
- **Thermal**: PWM fan controller (TI AMC6821SQDBQRQ1) mounted under the board

### Power up

1. Connect the 12 V (or up to 36 V) power adapter to JPWR
2. Plug in USB Type-C cable (JUSB0) for ADB connection and image flashing

### Power cycle

1. Disconnect power adapter
2. Disconnect USB Type-C cable
3. Reconnect and power up

---

## 10. Emergency Download Mode (EDL)

If no image is loaded, the EVK automatically enters EDL mode at power-on.

To force EDL manually:

1. Set **SW2-3 ON** (forces both main domain and SAIL domain into USB boot/EDL)
2. Power cycle the EVK
3. The device appears as a Qualcomm EDL USB device on the host
4. Flash the image using `fastboot` or Qualcomm Flash Image Loader (QFIL)
5. After flashing, set **SW2-3 back to OFF** and power cycle

---

## 11. Target Applications

Per the EVK user guide (§2.7):

- Factory automation
- Industrial robots
- Industrial personal computers
- Drones
- Edge AI Boxes
- Machine Vision
- Autonomous Mobile Robots (AMRs)
- Industrial gateways

*Copyright © 2026 Sylvain Pastor. Licensed under
[CC-BY-4.0](https://creativecommons.org/licenses/by/4.0/).*
