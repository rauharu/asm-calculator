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

## Justification for a new project in assembly language
- 1 000 stars - and I'll write a calculator in pure assembly language that knows the answers instead of calculating them.
- This is a joke repo. It actually works, but it's a joke repo. If you need a real terminal, use [MythShell](https://t.me/MythShell).

## Build & Run
```bash
nasm -f elf64 calculator.asm -o calculator.o
ld calculator.o -o calculator
./calculator
