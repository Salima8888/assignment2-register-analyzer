\# Assignment 2 — Register \& Memory Operations Analyzer



NASM x86-64 lab in SASM covering register usage, `RAX` subregister overlap, array addressing, processor flags, and bitwise operations.



\## Repository Structure

\- `src/register\_analyzer.asm` — assembly source code

\- `screenshots/Снимок экрана 2026-12-23 153329.png` — GDB/SASM debugger output showing registers, `RIP`/`RSP`, flags, and bitwise results



\## Build \& Run

1\. Open `src/register\_analyzer.asm` in SASM (x64, NASM).

2\. Click \*\*Build\*\*, then start \*\*Debug\*\*.

3\. Step through with `F10` and inspect values via the GDB command bar (`info registers`, `p/x $al`).



\## Verification Notes

\- Register overlap: writing to `EAX` cleared the upper 32 bits of `RAX` (`0xaabbccdd`).

\- Pointers: `RIP` advances during execution, and `RSP` points to the stack.

\- Flags: `25 - 25` sets `ZF`, while `3 - 5` in 16-bit arithmetic produces borrow (`CF`) and sign (`SF`).

\- Bitwise operations on `0x3C` and `0x0F`: `AND` -> `0x0c`, `OR` -> `0x3f`, `XOR` -> `0x33`, `NOT` -> `0xc3`.



\## Takeaways

Stepping line by line makes it much clearer which instruction flips a given flag or overwrites a subregister.

