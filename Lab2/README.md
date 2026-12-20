# Lab 2 — Sequential Logic: BCD Counter, 24-Hour Clock & Stopwatch

## Objective
Design and implement clocked sequential logic circuits in VHDL, including frequency division (1 Hz and 100 Hz), edge detection, multi-digit BCD counting, and 7-segment display interfacing.

## Files & Architecture
* **`part1_bcd_counter.vhd`** *(or `Part1_BCD_Counter/`)*: 3-digit BCD counter with 7-segment display output.
* **`part2_clock_24h.vhd`** *(or `Part2_Clock_24h/`)*: 24-hour digital clock driven by a 1 Hz clock divider (`50 MHz` → `1 Hz`).
* **`part3_stopwatch.vhd`** *(or `Part3_Stopwatch/`)*: Stopwatch with 100 Hz resolution (`0.01 s`), start/stop/reset control, and a 2-bit shift register edge detector.

## Hardware Mapping (DE2-115 / DE10-Lite)
| Signal | Board Element | Function |
| :--- | :--- | :--- |
| `clk` | `50 MHz` System Clock | Master clock for frequency dividers |
| `reset_n` / Control | Push Buttons (`KEY`) & Switches (`SW`) | Synchronous/asynchronous reset, start/stop |
| Display Output | 7-Segment Displays (`HEX0`–`HEX5`) | Real-time decimal display of counter/time |

## Verification
* Simulated in **ModelSim** using dedicated testbenches to verify rollover conditions (e.g., `59` → `00`, `23:59` → `00:00`).
* Synthesized and verified on both **Terasic DE2-115** and **DE10-Lite** FPGA boards.
