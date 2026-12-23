# Register Analyzer

## A. Project Overview

I wrote an x64 assembly program to study registers, addressing modes, CPU flags and bitwise operations.

I used SASM with NASM in x64 mode and checked the results using the debugger.

## B. Registers

I loaded 100 into RAX, 250 into RBX and 500 into RCX.

![Registers](docs/screenshots/register_assignment.png)

I also loaded `0x3A` into AL and `0x1234` into DX.

![Small registers](docs/screenshots/small_registers.png)

### Register Relationships

| 64 bits | 32 bits | 16 bits | High byte of 16 bits | Low byte |
| --- | --- | --- | --- | --- |
| RAX | EAX | AX | AH | AL |
| RBX | EBX | BX | BH | BL |
| RCX | ECX | CX | CH | CL |
| RDX | EDX | DX | DH | DL |

![Register families](docs/screenshots/register_families.png)

I changed different parts of RAX and checked the results.

| Instruction | RAX |
| --- | --- |
| mov rax, 0x123456789ABCDEF0 | 0x123456789ABCDEF0 |
| mov al, 0x55 | 0x123456789ABCDE55 |
| mov ax, 0x1122 | 0x123456789ABC1122 |
| mov eax, 0xAABBCCDD | 0x00000000AABBCCDD |

AL changes the lowest 8 bits and AX changes the lowest 16 bits.
Writing to EAX clears the upper 32 bits of RAX.

![Before](docs/screenshots/registers_before.png)
![AL](docs/screenshots/registers_after_al.png)
![AX](docs/screenshots/registers_after_ax.png)
![EAX](docs/screenshots/registers_after_eax.png)

### Special Registers

- RIP stores the address of the next instruction.
- RSP points to the top of the stack.
- RBP is used as the stack frame reference in my program.
- RFLAGS stores status and control flags.
- CS, DS, SS and ES are code, data, stack and extra segment registers.

RIP changed by different amounts because instructions have different sizes.

![Special registers](docs/screenshots/special_registers.png)

## C. Addressing Modes

`mov rax, rbx` copies the value from RBX into RAX.

`mov rcx, 100` and `mov rdx, 0x1234` use immediate values.

I created an array with five numbers.

```asm
numbers dq 10, 20, 30, 40, 50
```

Each element takes 8 bytes.

| Addressing mode | Operand | Result |
| --- | --- | --- |
| Direct by label | [rel numbers] | 10 |
| Register indirect | [rbx] | 10 |
| Displacement | [rbx + 8] | 20 |
| Based-indexed | [rbx + rcx*8] | 30 |
| Indexed with displacement | [rbx + rcx*8 + 16] | 50 |

LEA loads the address of the array into RBX.

The effective address is calculated using `Base + Index * Scale + Displacement`.

RBX stores the starting address of the array.
RCX stores the index 2.
The scale is 8 because each element takes 8 bytes.
The displacement is an additional offset in bytes.

The third element has an offset of 16 bytes and the fifth element has an offset of 32 bytes.

![Addressing modes](docs/screenshots/addressing_modes.png)

## D. CPU Flags

| Operation | Result | ZF | CF | SF | OF |
| --- | --- | --- | --- | --- | --- |
| 25 - 25 | 0 | 1 | 0 | 0 | 0 |
| 3 - 5 | -2 | 0 | 1 | 1 | 0 |
| 127 + 1 (AL) | -128 signed | 0 | 0 | 1 | 1 |

ZF becomes 1 when the result is zero.

![Zero Flag](docs/screenshots/zero_flag.png)

CF becomes 1 because 3 - 5 requires a borrow.
SF becomes 1 because the highest bit of the result is 1.

![Carry and Sign Flags](docs/screenshots/carry_sign_flags.png)

OF becomes 1 because 128 is outside the signed 8-bit range of -128 to 127.

CF stays 0 because 128 fits in an unsigned byte.

![Overflow Flag](docs/screenshots/overflow_flag.png)

## E. Bitwise Operations

I used `0x3C` (00111100) and `0x0F` (00001111).

| Operation | Binary result | Hex | Set bits |
| --- | --- | --- | --- |
| AND | 00001100 | 0x0C | 2, 3 |
| OR | 00111111 | 0x3F | 0-5 |
| XOR | 00110011 | 0x33 | 0, 1, 4, 5 |
| NOT A | 11000011 | 0xC3 | 0, 1, 6, 7 |

- AND keeps bits that are 1 in both values.
- OR sets bits that are 1 in either value.
- XOR sets bits that are different.
- NOT reverses every bit and does not change flags.

![AND](docs/screenshots/bitwise_and.png)
![OR](docs/screenshots/bitwise_or.png)
![XOR](docs/screenshots/bitwise_xor.png)
![NOT](docs/screenshots/bitwise_not.png)

## F. How to Run

1. Open `src/register_analyzer.asm` in SASM.
2. Select NASM and x64 mode.
3. Press F9 to build and run.
4. Set breakpoints on lines 75, 79 and 83, then press F5 to start debugging.
5. Use `continue` to reach each breakpoint. Check the results with `info registers rax eflags`, `info registers ax eflags` and `info registers al eflags`, respectively.
6. At the third breakpoint, use `si 12` to finish the bitwise operations. Check memory with `x/5gd &direct_result` and `x/4xb &and_result`.

## G. Reflection

I had trouble entering debugger commands and restarted SASM. At the first breakpoint, I saw zero in RAX before the highlighted instruction ran. The result came from the previous instruction, which subtracted 25 from 25.

Writing to AL changed only the last byte of RAX. In the array, each number took eight bytes, so an offset of 16 bytes gave me the third number. I also saw how AND can extract part of a byte. Applying the mask `0x0F` to `0x3C` kept the lowest four bits and gave `0x0C`.

## Acknowledgment

I used ChatGPT to help with assembly code, debugging and drafting this report.
