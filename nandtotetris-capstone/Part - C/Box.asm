
// Nand2Tetris Capstone
// Personal Number K = 42
// Starting Row = 42
// Starting Column = 0
// Height = 20 rows
// Width = 48 pixels (3 words)

// Check keyboard
(LOOP)
@KBD
D=M
@DRAW
D;JGT

// Clear box
@17728
D=A
@R13
M=D

@20
D=A
@R14
M=D

(CLEAR)
@R13
A=M
M=0

@R13
M=M+1
A=M
M=0

@R13
M=M+1
A=M
M=0

// Move to next screen row
@R13
M=M+1
@29
D=A
@R13
D=D+M
@R13
M=D

// Decrease row counter
@R14
M=M-1
D=M
@CLEAR
D;JGT

@LOOP
0;JMP

// Draw black box
(DRAW)
@17728
D=A
@R13
M=D

@20
D=A
@R14
M=D

(DRAWLOOP)
@R13
A=M
M=-1

@R13
M=M+1
A=M
M=-1

@R13
M=M+1
A=M
M=-1

// Move to next screen row
@R13
M=M+1
@29
D=A
@R13
D=D+M
@R13
M=D

// Decrease row counter
@R14
M=M-1
D=M
@DRAWLOOP
D;JGT

@LOOP
0;JMP
