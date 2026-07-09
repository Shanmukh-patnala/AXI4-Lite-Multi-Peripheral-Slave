# AXI4-Lite Multi-Peripheral Slave

![Verilog](https://img.shields.io/badge/Language-Verilog-blue)
![Protocol](https://img.shields.io/badge/Protocol-AMBA_AXI4--Lite-green)
![RTL](https://img.shields.io/badge/Design-RTL-orange)
![Verification](https://img.shields.io/badge/Verification-Self_Checking_Testbench-success)
![License](https://img.shields.io/badge/License-MIT-red)

---

# Project Overview

This project presents the design and functional verification of a **parameterized AMBA AXI4-Lite Multi-Peripheral Slave** implemented using **Verilog HDL**.

The design provides a protocol-compliant AXI4-Lite slave interface capable of communicating with multiple memory-mapped peripherals through dedicated read and write controllers. A modular RTL architecture has been adopted to improve scalability, maintainability, and ease of integration into larger System-on-Chip (SoC) designs.

The implemented subsystem integrates:

- AXI Write Controller
- AXI Read Controller
- AXI Address Decoder
- Peripheral Subsystem
- RAM
- GPIO
- Timer
- UART
- AXI-Lite Wrapper

The complete design has been functionally verified using a **self-checking Verilog testbench** and **EPWave simulation**, demonstrating successful read and write operations across all peripherals.

---

# Key Features

- AMBA AXI4-Lite Protocol Compliant
- Independent Read & Write Channels
- Memory-Mapped Peripheral Architecture
- Dedicated Address Decoder
- Modular RTL Design
- Parameterized Implementation
- Self-Checking Verification Environment
- Easily Extendable for Future SoC Integration

---

# System Architecture

<p align="center">
<img src="diagrams/architecture_overview.jpeg" width="900">
</p>

The architecture consists of dedicated AXI read and write controllers connected to an Address Decoder and a Peripheral Subsystem integrating RAM, GPIO, Timer, and UART modules.

---

# Block Diagram

<p align="center">
<img src="diagrams/block_diagram.jpeg" width="900">
</p>

The block diagram illustrates the interaction between the AXI master, AXI-Lite Wrapper, Address Decoder, and all memory-mapped peripherals.

---

# Data Flow

<p align="center">
<img src="diagrams/dataflow_diagram.jpeg" width="900">
</p>

The data flow diagram shows the complete sequence of read and write transactions from the AXI master to the selected peripheral and back.

---

# Memory Map

| Peripheral | Base Address | End Address |
|------------|-------------:|------------:|
| RAM | 0x0000_0000 | 0x0000_0FFF |
| GPIO | 0x0000_1000 | 0x0000_1FFF |
| TIMER | 0x0000_2000 | 0x0000_2FFF |
| UART | 0x0000_3000 | 0x0000_3FFF |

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

The complete RTL design was verified using a **self-checking Verilog testbench**. The verification environment exercised write and read transactions for every implemented peripheral while monitoring AXI handshakes and returned data.

## Verification Test Cases

| Test ID | Description | Expected Result | Status |
|---------|-------------|----------------|--------|
| TC-01 | RAM Write Operation | Data written successfully | ✅ PASS |
| TC-02 | RAM Read Operation | Correct data returned | ✅ PASS |
| TC-03 | GPIO Write Operation | GPIO register updated | ✅ PASS |
| TC-04 | GPIO Read Operation | GPIO data read correctly | ✅ PASS |
| TC-05 | Timer Write Operation | Timer register updated | ✅ PASS |
| TC-06 | Timer Read Operation | Timer value returned correctly | ✅ PASS |
| TC-07 | UART Write Operation | UART register updated | ✅ PASS |
| TC-08 | UART Read Operation | UART data returned correctly | ✅ PASS |

---

# Simulation Results

## GPIO Verification

<p align="center">
<img src="waveforms/waveform_gpio.jpeg" width="950">
</p>

The GPIO waveform verifies successful AXI write and read transactions to the GPIO peripheral.

---

## RAM Verification

<p align="center">
<img src="waveforms/waveform_ram.jpeg" width="950">
</p>

The RAM waveform demonstrates correct memory write and read operations using the AXI4-Lite interface.

---

## Timer Verification

<p align="center">
<img src="waveforms/waveform_timer.jpeg" width="950">
</p>

The Timer waveform confirms successful register access and counter operation through AXI transactions.

---

## UART Verification

<p align="center">
<img src="waveforms/waveform_uart.jpeg" width="950">
</p>

The UART waveform verifies proper communication with the UART registers via memory-mapped AXI transactions.

---

## Overall Simulation Summary

<p align="center">
<img src="waveforms/simulation_summary.jpeg" width="950">
</p>

The overall simulation confirms protocol-compliant AXI4-Lite operation across all implemented peripherals.

---

# Verification Summary

| Verification Item | Result |
|-------------------|--------|
| RAM Verification | ✅ PASS |
| GPIO Verification | ✅ PASS |
| Timer Verification | ✅ PASS |
| UART Verification | ✅ PASS |
| Overall Functional Verification | ✅ PASS |

### Simulation Statistics

| Metric | Value |
|---------|------:|
| Total Test Cases | 8 |
| Passed | 8 |
| Failed | 0 |

---

# Development Tools

- Verilog HDL
- EDA Playground
- EPWave
- Git
- GitHub

---

# Future Enhancements

- Tiny SoC Integration (RVCore-32 + AXI4-Lite)
- AXI4-Lite Bus Interconnect
- Interrupt Controller
- DMA Controller
- SPI Peripheral
- I²C Peripheral
- PWM Peripheral
- UVM-Based Verification
- FPGA Implementation

---

# Repository Contents

- RTL Source Code
- Self-Checking Testbench
- Project Documentation
- System Architecture
- Block Diagram
- Data Flow Diagram
- EPWave Verification Results

---

# Author

**Shanmukh Patnala**

Electronics and Communication Engineering

**Areas of Interest**

- RTL Design
- Digital Design
- FPGA Design
- ASIC Design
- Functional Verification
- AMBA Bus Architectures
- System-on-Chip (SoC) Design

---

If you found this project useful, consider giving it a ⭐ Star.
