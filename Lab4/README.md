# Lab 4 — 4-Bit Signed Booth Multiplier (Datapath & Control Unit)

## Objective
Design and implement a **4-bit signed Two's Complement multiplier** using **Booth's Algorithm**, structured into a dedicated **Datapath** and a **Moore FSM Control Unit**[cite: 8, 10].

## Files & Architecture
* **`booth_datapath.vhd`**: Implements registers `M`, `A` (with 5-bit sign extension to prevent overflow on `-8 × -8 = +64`), `P`, `P_last`, arithmetic right shift, and a 4-cycle counter.
* **`booth_control.vhd`**: Moore FSM (`S_IDLE`, `S_LOAD`, `S_CHECK`, `S_ADD`, `S_SUB`, `S_SHIFT`, `S_DONE`) generating control signals (`load_en`, `add_en`, `sub_en`, `shift_en`) and status flags (`busy`, `done`).
* **`booth_top.vhd`**: Top-level structural entity connecting the Datapath, Control Unit, and board I/O.
* **`tb_booth.vhd`**: Simulation testbench verifying positive, negative, and boundary multiplication cases.

## Hardware Mapping (DE2-115 & DE10-Lite)
| Signal | Function | DE2-115 Pin | DE10-Lite Pin |
| :--- | :--- | :---: | :---: |
| `clk` | `50 MHz` System Clock | `PIN_Y2` | `PIN_P11` |
| `reset_n` | `KEY0` (Reset, active-low) | `PIN_M23` | `PIN_B8` |
| `start_n` | `KEY1` (Start multiplication) | `PIN_M21` | `PIN_A7` |
| `in_x[3..0]` | `SW7..SW4` (Multiplicand `X`) | `PIN_AB26`..`PIN_AB27` | `PIN_A14`..`PIN_A12` |
| `in_y[3..0]` | `SW3..SW0` (Multiplier `Y`) | `PIN_AD27`..`PIN_AB28` | `PIN_C12`..`PIN_C10` |
| `outbus[7..0]` | `LEDR7..LEDR0` (8-bit Product) | `PIN_H19`..`PIN_G19` | `PIN_D14`..`PIN_A8` |
| `busy` / `done` | Status LEDs | `LEDG1` / `LEDG0` | `LEDR8` / `LEDR9` |

## Verification Test Cases
| Operation | `X` (4-bit) | `Y` (4-bit) | Expected `outbus` (8-bit) | Decimal |
| :--- | :---: | :---: | :---: | :---: |
| `2 × 2`[cite: 10] | `0010` | `0010` | `00000100` | `+4` |
| `6 × 7`[cite: 10] | `0110` | `0111` | `00101010` | `+42` |
| `6 × (-7)`[cite: 10] | `0110` | `1001` | `11010110` | `-42` |
| `(-8) × (-8)` | `1000` | `1000` | `01000000` | `+64` |
