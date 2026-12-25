# asm-calculator
> Calculator written in pure x86-64 assembly.

## Features
- `+` addition
- `-` subtraction
- `*` multiplication
- `/` division
- That's it
- No negative input numbers (I'm not a maniac)
- No overflow checks (real programmers don't need them)
- x86-64 Linux only (porting = rewriting, that's the point)

## Build & Run
```bash
nasm -f elf64 calculator.asm -o calculator.o
ld calculator.o -o calculator
./calculator
