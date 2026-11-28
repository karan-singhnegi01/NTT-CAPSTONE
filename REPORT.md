# Capstone Project: Make the Computer Draw a Box
**Course:** Nand to Tetris – I (ETCCNT301), K.R. Mangalam University
**Name:** Karan Singh Negi  **Roll No:** 2501010261  **K = 61**

| Item | Value |
|---|---|
| K mod 3 = 1 | Extra assembler feature: clear error messages with line numbers |
| K mod 4 = 1 | Width = 16 × (1+1) = 32 pixels = 2 words |
| Box | Starts at row 61, 20 rows tall (rows 61–80), 32 px wide, from left edge |
| Start address | SCREEN + 32×61 = 16384 + 1952 = 18336 |

## Part A – Computer
CPU.hdl, Memory.hdl, Computer.hdl built from my lab chips (ALU, ARegister, DRegister, PC, RAM16K, Screen, Keyboard).
- CPU: bit 15 selects A/C instruction; bit 12 selects A or M into the ALU; bits 11–6 go to the ALU control pins; bits 5/4/3 are the destination (A/D/M); bits 2/1/0 with ALU flags zr/ng decide the jump.
- Memory: address bits 13–14 choose RAM (00,01), Screen (10) or Keyboard (11).
- Computer: ROM32K → CPU ↔ Memory.

**Test screenshots:** [INSERT: CPU.tst, Memory.tst, ComputerAdd.tst, ComputerMax.tst, ComputerRect.tst – each showing "End of script – Comparison ended successfully"]
**Built-in chips used (if any):** [WRITE "None" or list them]

## Part B – Assembler (assembler.py)
- Pass 1: strips comments/blank lines and records labels with their ROM address.
- Pass 2: converts each line to 16 bits; new variables get addresses 16, 17, 18…
- Extra feature (K mod 3 = 1): wrong lines are reported as e.g. `Line 7: invalid instruction "D=Z"`; all errors are collected, no .hack is written, and the program does not crash.
- **Tests:** [INSERT: output of comparing Add, Max, Rect, Pong .hack with official assembler output]

## Part C – Box.asm
Loop: read KBD → set `color` to -1 (key) or 0 (no key) → draw 20 rows; each row writes 2 words, then adds 32 to the address.
Variables: color=16, addr=17, n=18. Assembled with my own assembler.py (36 instructions).
**Screenshot of box in CPU Emulator:** [INSERT]

## One mistake I fixed
While writing Box.asm I used `M=M+D` to move to the next row. My assembler rejected it with "Line 38: invalid instruction", because Hack only supports `D+M` in that form. I changed it to `M=D+M`, and the program assembled and ran correctly.
