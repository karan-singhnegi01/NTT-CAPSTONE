// Box.asm - Karan Singh Negi, Roll 2501010261, K = 61
// Black box while any key is pressed, blank when released.
// Start row 61, 20 rows tall, width 16*((61 mod 4)+1) = 32 px = 2 words.
// Start address = SCREEN + 32*61 = 16384 + 1952 = 18336

(LOOP)
    @KBD
    D=M
    @BLACK
    D;JNE           // key pressed -> black
    @color
    M=0             // no key -> white
    @DRAW
    0;JMP
(BLACK)
    @color
    M=-1
(DRAW)
    @18336
    D=A
    @addr
    M=D             // addr = first word of row 61
    @20
    D=A
    @n
    M=D             // n = 20 rows
(ROW)
    @color
    D=M
    @addr
    A=M
    M=D             // word 0 of this row
    A=A+1
    M=D             // word 1 of this row
    @32
    D=A
    @addr
    M=D+M           // next row
    @n
    M=M-1
    D=M
    @ROW
    D;JGT
    @LOOP
    0;JMP
