## 🧭 CPU Jumps & Flags

### 🔹 1. Program Counter (PC)

- **Holds the address** of the next instruction.
- Normally increments by 1 after each instruction:

  ```
  PC ← PC + 1
  ```

- Can be **overridden** by a **jump** instruction to load a new address:

  ```
  PC ← jump_addr
  ```

---

### 🔹 2. Types of Jumps

| Type                   | Meaning                                       | Example          |
| ---------------------- | --------------------------------------------- | ---------------- |
| **Unconditional Jump** | Always jumps to the target address.           | `JMP label`      |
| **Conditional Jump**   | Jumps **only if** a condition (flag) is true. | `JG`, `JL`, `JE` |

---

### 🔹 3. Flags (Status Bits)

Flags are 1-bit values that describe the **result of the last ALU operation**.

| Flag   | Full Name     | Meaning                                                |
| ------ | ------------- | ------------------------------------------------------ |
| **ZF** | Zero Flag     | 1 if the result = 0                                    |
| **CF** | Carry Flag    | 1 if addition produced a carry or subtraction borrowed |
| **SF** | Sign Flag     | 1 if the result is negative (MSB = 1)                  |
| **OF** | Overflow Flag | 1 if signed overflow occurred                          |

---

### 🔹 4. Conditional Jump Logic

After an ALU operation:

- Flags are updated.
- A conditional jump instruction checks a specific flag.

Examples:

| Instruction | Condition                                     |
| ----------- | --------------------------------------------- |
| `JZ label`  | Jump if Zero Flag = 1                         |
| `JG label`  | Jump if Greater (Sign/Zero Flags combination) |
| `JL label`  | Jump if Less                                  |
| `JMP label` | Always jump (unconditional)                   |

---

### 🔹 5. In Your RISC Project

- Start with **unconditional JUMP** (simpler):
  `if (jump) PC = jump_addr;`
- Later, you can extend with flags for conditional jumps:

  - Add a **status register** to hold `ZF`, `CF`, etc.
  - Control Unit checks these bits before updating the PC.

---

Would you like me to add a **tiny diagram** (text form) showing how the PC, Control Unit, and Flags Register connect inside your CPU datapath? It’ll help you visualize how jumps work physically in hardware.
