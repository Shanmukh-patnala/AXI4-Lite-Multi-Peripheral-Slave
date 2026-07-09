# AXI4-Lite Multi-Peripheral Slave

![Verilog](https://img.shields.io/badge/Language-Verilog-blue)
![Protocol](https://img.shields.io/badge/Protocol-AMBA_AXI4--Lite-green)
![RTL](https://img.shields.io/badge/Design-RTL-orange)
![Verification](https://img.shields.io/badge/Verification-Self_Checking_Testbench-success)
![License](https://img.shields.io/badge/License-MIT-red)

---

## Project Overview

This project implements a **parameterized AMBA AXI4-Lite Multi-Peripheral Slave** using **Verilog HDL**.

The design provides a protocol-compliant AXI4-Lite slave capable of communicating with multiple memory-mapped peripherals through dedicated read and write controllers.

The architecture includes:

- AXI Write Controller
- AXI Read Controller
- AXI Address Decoder
- Peripheral Subsystem
- RAM
- GPIO
- Timer
- UART
- AXI-Lite Wrapper

The complete design was functionally verified using a **self-checking Verilog testbench** and **EPWave waveform analysis**.

---

# Features

- AMBA AXI4-Lite Protocol
- Independent Read & Write Channels
- Memory-Mapped Peripheral Interface
- Address Decoder
- Modular RTL Design
- Self-Checking Testbench
- Functional Verification
- Easily Extendable for SoC Integration

---

# Architecture Overview

<p align="center">
<img src="diagrams/architecture_overview.jpeg" width="900">
</p>

---

# Block Diagram

<p align="center">
<img src="diagrams/block_diagram.jpeg" width="900">
</p>

---

# Data Flow

<p align="center">
<img src="diagrams/dataflow_diagram.jpeg" width="900">
</p>

---

# Address Map

| Peripheral | Base Address | End Address |
| ---------- | -----------: | ----------: |
| RAM        |  0x0000_0000 | 0x0000_0FFF |
| GPIO       |  0x0000_1000 | 0x0000_1FFF |
| TIMER      |  0x0000_2000 | 0x0000_2FFF |
| UART       |  0x0000_3000 | 0x0000_3FFF |

---

# Project Structure

```text
rtl/
tb/
diagrams/
docs/
waveforms/
```

---

# Functional Verification

The design has been verified using a self-checking testbench.

### Test Cases

| Test             | Status  |
| ---------------- | ------- |
| RAM Read/Write   | ✅ PASS |
| GPIO Read/Write  | ✅ PASS |
| Timer Read/Write | ✅ PASS |
| UART Read/Write  | ✅ PASS |

---

# Simulation Waveform

The waveform below demonstrates successful AXI4-Lite write and read transactions across all implemented peripherals.

<p align="center">
<img src="waveforms/waveform_gpio.jpeg" width="950">
  
<img src="waveforms/waveform_ram.jpeg" width="950">

<img src="waveforms/waveform_timer.jpeg" width="950">

<img src="waveforms/waveform_uart.jpeg" width="950">

<img src="waveforms/simulation_summary.jpeg" width="950">

  
</p>

---

# Verification Summary

| Result | Count |
| ------ | ----: |
| PASS   |     4 |
| FAIL   |     0 |

---

# Tools Used

- Verilog HDL
- EDA Playground
- EPWave
- Git
- GitHub

---

# Future Improvements

- Tiny SoC Integration
- AXI4-Lite Bus Interconnect
- Interrupt Controller
- DMA Controller
- SPI Peripheral
- I²C Peripheral
- PWM Peripheral
- UVM Verification
- FPGA Implementation

---

# Repository Contents

- RTL Source Code
- Testbench
- Project Report
- Architecture Diagrams
- Functional Waveforms

---

# Author

**Shanmukh Patnala**

Electronics & Communication Engineering

Interested in:

- RTL Design
- Digital Design
- ASIC Design
- FPGA Design
- Functional Verification

---

⭐ If you found this project useful, consider giving it a **Star**.
