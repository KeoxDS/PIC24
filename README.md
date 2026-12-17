# PIC24 Processor Implementation (VHDL & Xilinx ISE)



A 16-bit single-cycle **PIC24**-inspired processor implemented in **VHDL** and wired as a top-level **Xilinx ISE** schematic (`PIC24.sch` / `PIC24.ise`), featuring a 24-bit instruction ROM, 16 general-purpose registers, a 17-bit internal ALU with synchronous status flags (`N`, `OV`, `Z`, `C`), data memory with memory-mapped I/O, and conditional/unconditional branching.

---

## Architecture Overview

The processor datapath is built from the following hardware blocks:

1. **`ProgramCounter.vhd`** — 6-bit Program Counter register updated on the rising clock edge.
2. **`PCUpdate.vhd`** — Computes the next PC:
   * Sequential: `NewPC = PC + 2`
   * Branch taken: `NewPC = PC + 2 + (Offset << 1)` (using the 5 LSBs of the offset to match the 6-bit PC)
   * Evaluates `Branch`, `BranchType` (instruction bits `18:16`), and status flags (`N`, `C`, `Z`, `OV`).
3. **`ROM32x24.vhd`** — 32-word × 24-bit instruction memory addressed by `PC(5:1)`.
4. **`MUX2v4.vhd` (`RB_Sel` & `RD_Sel`)** — Two 2-to-1 4-bit multiplexers selecting register indices:
   * `RB_Sel` (`RegBase`): selects base/source register between instruction bits `18:15` (`1`) and `14:11` (`0`).
   * `RD_Sel` (`RegDest`): selects destination register between instruction bits `10:7` (`1`) and `3:0` (`0`).
5. **`File_Regs.vhd`** — 16 × 16-bit register file with two asynchronous read ports (`RdReg1`, `RdReg2`) and one synchronous write port (`WrReg`, `WrData`) enabled by `RegWr` on the rising clock edge.
6. **`ALU.vhd`** — 16-bit execution unit using 17-bit internal arithmetic for accurate `C` and `OV` calculation. Updates `N`, `OV`, `Z`, and `C` synchronously on the rising clock edge when their respective clock-enable signals (`CE_N`, `CE_OV`, `CE_Z`, `CE_C`) are asserted.
7. **`DataMem.vhd`** — 16 × 16-bit data RAM plus memory-mapped I/O (`1020h`, `1022h`, `1024h`) controlled by address bit `Addr(4)`:
   * Read (`Addr(4) = '0'`): reads internal RAM; (`Addr(4) = '1'`): reads `INW0` (`Addr(3:0) = 0`) or `INW1`.
   * Write (`Wr = '1'`): writes internal RAM, or drives `OUTW0` when `Addr(4) = '1'` and `Addr(1) = '1'`.
8. **`MUX2v16.vhd`** — Selects register write-back data between the ALU result (`Mem2Reg = '0'`) and `DataMem` output (`Mem2Reg = '1'`).
9. **`ControlBlock.vhd`** — Decodes the 5-bit instruction `OPCODE` (bits `23:19`) into `ALUOP`, `MemWr`, `Mem2Reg`, `RegWr`, `RegDest`, `RegBase`, `Branch`, and flag clock enables (`CE_N`, `CE_OV`, `CE_Z`, `CE_C`).

---

## Supported Instruction Set

| Instruction           | Opcode (`23:19`) | `ALUOP` | `MemWr` | `Mem2Reg` | `RegWr` | `RegDest` | `RegBase` | `Branch` | Flags Updated             |
|:--------------------- |:----------------:|:-------:|:-------:|:---------:|:-------:|:---------:|:---------:|:--------:|:------------------------- |
| `ADD`                 | `01000`          | `000`   | `0`     | `0`       | `1`     | `1`       | `1`       | `0`      | `N, OV, Z, C`             |
| `SUB`                 | `01010`          | `001`   | `0`     | `0`       | `1`     | `1`       | `1`       | `0`      | `N, OV, Z, C`             |
| `AND`                 | `01100`          | `010`   | `0`     | `0`       | `1`     | `1`       | `1`       | `0`      | `N, Z`                    |
| `IOR`                 | `01110`          | `011`   | `0`     | `0`       | `1`     | `1`       | `1`       | `0`      | `N, Z`                    |
| `MOV f, Wnd`          | `10000`          | `-`     | `0`     | `1`       | `1`     | `0`       | `X`       | `0`      | None                      |
| `MOV Wns, f`          | `10001`          | `-`     | `1`     | `0`       | `0`     | `X`       | `X`       | `0`      | None                      |
| `BRA expr`            | `00110`          | `-`     | `0`     | `0`       | `0`     | `X`       | `X`       | `1`      | None                      |
| `LSR Wb, Wns, Wnd`    | `11011`          | `100`   | `0`     | `0`       | `1`     | `1`       | `0`       | `0`      | `N, Z`                    |
| `SUBBR Wb, #lit5, Wd` | `00011`          | `101`   | `0`     | `0`       | `1`     | `1`       | `1`       | `0`      | `N, OV, Z, C`             |
| `ADDC Wb, #lit5, Wd`  | `01001`          | `110`   | `0`     | `0`       | `1`     | `1`       | `1`       | `0`      | `N, OV, Z, C`             |
| `XOR #lit10, Wn`      | `10110`          | `111`   | `0`     | `0`       | `1`     | `0`       | `X`       | `0`      | `N, Z`                    |
| `BRA OV, expr`        | `00110`          | `-`     | `0`     | `0`       | `0`     | `X`       | `X`       | `1`      | None (`BranchType = 000`) |
| `BRA C, expr`         | `00110`          | `-`     | `0`     | `0`       | `0`     | `X`       | `X`       | `1`      | None (`BranchType = 001`) |
| `BRA N, expr`         | `00110`          | `-`     | `0`     | `0`       | `0`     | `X`       | `X`       | `1`      | None (`BranchType = 011`) |
| `BRA Z, expr`         | `00110`          | `-`     | `0`     | `0`       | `0`     | `X`       | `X`       | `1`      | None (`BranchType = 010`) |

---

## Project Files & Testbenches

```text
PIC24/
├── PIC24.ise                  # Xilinx ISE project file
├── PIC24.sch                  # Top-level schematic connecting all processor blocks
├── ProgramCounter.vhd         # 6-bit PC register
├── PCUpdate.vhd               # Next-PC & branch target/condition logic
├── ControlBlock.vhd           # Opcode decoder & control signal generator
├── MUX2v4.vhd                 # 4-bit 2:1 MUX (RB_Sel, RD_Sel)
├── MUX2v16.vhd                # 16-bit 2:1 MUX (write-back source)
├── File_Regs.vhd              # 16x16 register file
├── ALU.vhd                    # 16-bit ALU + synchronous flag registers (N, OV, Z, C)
├── DataMem.vhd                # 16x16 RAM + INW0 / INW1 / OUTW0 I/O ports
├── ROM32x24.vhd               # Default 32x24 instruction ROM
├── ROM32x24_*.vhd             # Test ROMs (branches, Carry, negative, overflow, specific, zero)
└── tbw*.tbw                   # Xilinx ISE waveform testbenches
```

### Verification Testbenches

Each behavior and status flag has a dedicated Xilinx testbench waveform (`.tbw`) and instruction ROM:

* `tbw_all.tbw` — Sequence A (full datapath / instruction suite)
* `tbw_carry.tbw` + `ROM32x24_Carry.vhd` — Carry (`C`) flag tests
* `tbw_negative.tbw` + `ROM32x24_negative.vhd` — Negative (`N`) flag tests
* `tbw_overflow.tbw` + `ROM32x24_overflow.vhd` — Overflow (`OV`) flag tests
* `tbw_zero.tbw` + `ROM32x24_zero.vhd` — Zero (`Z`) flag tests
* `tbw_branches.tbw` + `ROM32x24_branches.vhd` — Unconditional and conditional branch tests
* `tbw_specific.tbw` + `ROM32x24_specific.vhd` — Specific instruction tests (`LSR`, `SUBBR`, `ADDC`, `XOR`)

---

## How to Open & Simulate

1. Open `PIC24.ise` in **Xilinx ISE Design Suite**.
2. Set the desired testbench (`tbw_all.tbw`, `tbw_branches.tbw`, `tbw_carry.tbw`, etc.) as the active behavioral simulation source (linking the matching `ROM32x24_*.vhd` if testing a specific scenario).
3. Run **Simulate Behavioral Model** to inspect waveforms across `PC`, `Instruction`, `ALU` outputs, status flags (`N`, `OV`, `Z`, `C`), `File_Regs`, and `DataMem` (`INW0`, `INW1`, `OUTW0`).
