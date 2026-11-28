# Nand to Tetris – I (ETCCNT301) – Capstone Project: Make the Computer Draw a Box

**Name:** Karan Singh Negi <br>
**Roll No:** 2501010261 <br>
**K:** 61 (last two digits of roll number)

## Personal values from K
| Item | Calculation | Result |
|---|---|---|
| Box start row | K | row 61 |
| Box height | fixed | 20 rows (rows 61-80) |
| Box width | 16 x ((61 mod 4) + 1) = 16 x 2 | 32 pixels = 2 words |
| First screen address | 16384 + 32 x 61 | 18336 |
| Assembler extra feature | 61 mod 3 = 1 | Clear error messages with line numbers |

## Files
| File | Part | Description |
|---|---|---|
| `CPU.hdl` | A | Hack CPU (A/C instruction decode, ALU, A and D registers, jump logic, PC) |
| `Memory.hdl` | A | RAM16K + Screen + Keyboard memory map |
| `Computer.hdl` | A | ROM32K + CPU + Memory |
| `assembler.py` | B | Two-pass Hack assembler in Python |
| `Box.asm` | C | Box program in Hack assembly |
| `Box.hack` | C | Box.asm assembled with my own assembler.py |
| `REPORT.md` | - | Report content (convert to PDF/Word for submission) |

## How to run

**Part A - Hardware Simulator**
Load `CPU.hdl`, `Memory.hdl` or `Computer.hdl` together with the official `.tst` and `.cmp` files
(CPU.tst, Memory.tst, ComputerAdd.tst, ComputerMax.tst, ComputerRect.tst).

**Part B - Assembler**
```
python assembler.py Box.asm
```
This writes `Box.hack` in the same folder. Works for any Hack `.asm` file (Add, Max, Rect, Pong).

Example error output (extra feature for K = 61):
```
Line 3: invalid instruction "D=Z"
Line 5: address 99999 too large (max 32767)
Assembly failed: 2 error(s). No .hack file written.
```

**Part C - Box program**
1. Open the CPU Emulator and load `Box.hack`.
2. Set animation to "No animation" and run.
3. Press and hold any key: a black box appears. Release the key: it disappears.

## How Box.asm works
1. Read `KBD` (address 24576). If it is non-zero, set `color = -1` (black), otherwise `color = 0` (white).
2. Set `addr = 18336` (row 61) and `n = 20`.
3. For each of the 20 rows: write `color` into 2 words (32 pixels), then add 32 to `addr` to go to the next row.
4. Jump back to the start and repeat forever.

Variables: `color` = RAM[16], `addr` = RAM[17], `n` = RAM[18].

## Quick changes (useful for the viva)
- Move the box down: change `18336` to `16384 + 32 x newRow`.
- Change height: change `@20`.
- Change width: add or remove `A=A+1` / `M=D` pairs in the `ROW` loop.
