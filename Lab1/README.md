# Lab 1 — Basic Combinational Logic

## Objective
Introduction to Intel Quartus Prime and VHDL hardware description. This lab focuses on implementing fundamental combinational logic circuits (basic logic gates, multiplexers, and simple Boolean functions) and verifying them on FPGA hardware.

## Files & Architecture
* **VHDL Source Files (`.vhd`):** Structural and behavioral implementations of basic combinational logic circuits.
* **Quartus Project Files (`.qpf` / `.qsf`):** Project configuration and pin assignments.

## Hardware Mapping (DE2-115 / DE10-Lite)
| Signal | Board Element | Function |
| :--- | :--- | :--- |
| Inputs (`x`, `y`, `s`, etc.) | Slide Switches (`SW`) | Binary logic inputs |
| Outputs (`f`, `y`, etc.) | Red / Green LEDs (`LEDR` / `LEDG`) | Combinational logic output |

## Verification
* Synthesized in **Intel Quartus Prime Lite Edition**.
* Verified truth tables directly on the FPGA board by toggling slide switches and observing the corresponding LED states.
