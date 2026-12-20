# Lab 3 — Bit-Sequence Detector (Moore FSM)

## Objective
Design and implement a synchronous **Moore Finite State Machine (FSM)** with 9 states (`A`–`I`) that monitors a serial input `x` and sets output `y = '1'` whenever **4 or more consecutive identical bits** (`0000` or `1111`) are detected.

## Files & Architecture
* **`seq_detect_part1.vhd`**: Structural **One-Hot** implementation using 9 D-Flip-Flops and manual combinational next-state equations (`A = "000000001"`).
* **`seq_detect_part2.vhd`**: Structural **Modified One-Hot (Zero-Hot for Reset)** implementation (`A = "000000000"`) optimizing hardware reset logic by inverting `z(0)`.
* **`seq_detect_part3.vhd`**: Behavioral **Two-Process `CASE`** implementation using `type State_type`, with a `with-select` decoder for One-Hot LED output. Quartus Prime's State Machine Viewer confirms it automatically synthesizes the Zero-Hot encoding from Part 2.
* **`tb_seq_detect.vhd`**: Simulation testbench testing reset, 5 consecutive zeros, 5 consecutive ones, and alternating bits.

## Hardware Mapping (DE2-115)
| Signal | Board Element | DE2-115 Pin | Function |
| :--- | :--- | :---: | :--- |
| `clk` | `KEY0` | `PIN_M23` | Manual clock pulse |
| `reset_n` | `SW0` | `PIN_AB28` | Synchronous reset (active-low) |
| `x` | `SW1` | `PIN_AC28` | Serial bit input |
| `y` | `LEDG0` | `PIN_E21` | Sequence detected output (`1` at states `E` or `I`) |
| `ledr[8..0]` | `LEDR8..LEDR0` | `PIN_J17`..`PIN_G19` | Current state display |

## Verification
* Verified via **ModelSim** (`tb_seq_detect.vhd`) and on-board testing on **DE2-115** & **DE10-Lite**.
* Confirmed `y = '1'` activates on the 4th identical bit, stays `'1'` on subsequent identical bits, and resets immediately to `'0'` when the input bit changes.
