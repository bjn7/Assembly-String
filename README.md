# Assembly String

Nothing much, just a basic assembly program that takes a username as input and splits it into **reversed**, **lowercase**, and **uppercase** versions.

Some functions like `allocate`, `free`, and `mset` in `memory.asm` are unnecessary, but I wrote them anyway. Since they exist, I use them in a few places.

It is written in x86_64 instructions, and its system calls are based on the Linux x86_64 ABI, so it only works on Linux with an x86_64 architecture.

---


## Calling Convention

Arguments are passed using a **Linux x86_64 syscall calling convention** for procedure: rdi, rsi, rdx, rcx, r10, r8, r9.

The order of `r10`, `r8`, and `r9` is intentional and not a typo, tbh, looks bit counterintuitive.

---

## Comment-Argument Conventions

- `*` → memory pointer
- `*string` → memory pointer to a null-terminated strinG
- `int` → valid integer value

---

## File Overview

### `string.asm`
Functions for operating on `*string`:
- `strlen`
- `uppercase`
- `lowercase`
- `reverse`

---

### `std.asm`
Standard input/output utilities:
- `print`
- `input`
- `error`

---

### `memory.asm`
Basic memory utilities:
- `allocate`
- `free`
- `mcopy`
- `mset`

---

### `main.asm`
Name speaks itself.