# SR Flip-Flop Using Verilog HDL

## Overview

This project implements a **clocked SR (Set-Reset) Flip-Flop** using Verilog HDL.

An SR flip-flop is a basic sequential logic circuit used to store one bit of information.

The design has:

* Set input (`S`)
* Reset input (`R`)
* Clock input (`CLK`)
* Reset input (`RST`)
* Output (`Q`)
* Complementary output (`Q̅`)

The project also includes a Verilog testbench and waveform simulation.

---

## Block Diagram

```text
                 +------------------+
                 |                  |
       S ------->|                  |
       R ------->|    SR Flip-Flop  |------> Q
     CLK ------->|                  |
     RST ------->|                  |------> Q̅
                 |                  |
                 +------------------+
```

---

## Working Principle

The SR flip-flop changes its output on the rising edge of the clock.

The operation depends on the values of `S` and `R`.

### Truth Table

| S | R | Q(next) | Operation |
| - | - | ------- | --------- |
| 0 | 0 | Q       | Hold      |
| 0 | 1 | 0       | Reset     |
| 1 | 0 | 1       | Set       |
| 1 | 1 | X       | Invalid   |

---

## Operation

### 1. Hold

```text
S = 0
R = 0
```

The previous value of `Q` is retained.

```text
Q(next) = Q
```

### 2. Set

```text
S = 1
R = 0
```

The output becomes:

```text
Q = 1
Q̅ = 0
```

### 3. Reset

```text
S = 0
R = 1
```

The output becomes:

```text
Q = 0
Q̅ = 1
```

### 4. Invalid Condition

```text
S = 1
R = 1
```

This condition is treated as invalid in this implementation and produces:

```text
Q = X
Q̅ = X
```

---

## Project Structure

```text
sr-flip-flop-verilog/
│
├── README.md
├── sr_flip_flop.v
├── tb_sr_flip_flop.v
│
└── output/
    └── simulation_output.txt
```

---

## Verilog Design

The SR operation is implemented using a `case` statement:

```verilog
case ({s, r})
    2'b00: q <= q;
    2'b01: q <= 1'b0;
    2'b10: q <= 1'b1;
    2'b11: q <= 1'bx;
endcase
```

The complementary output is generated using:

```verilog
assign q_bar = ~q;
```

---

## Reset

The design contains an active-high synchronous reset.

When:

```text
RST = 1
```

the output is forced to:

```text
Q = 0
Q̅ = 1
```

The reset is evaluated on the rising edge of the clock.

---

## Testbench

The testbench verifies:

1. Reset operation
2. Set operation
3. Hold operation
4. Reset operation using the `R` input
5. Hold after reset
6. Set operation again
7. Invalid `S=1, R=1` condition

---

## Simulation

### Requirements

The project can be simulated using:

* Icarus Verilog
* ModelSim
* QuestaSim
* Vivado Simulator

GTKWave can be used to view the generated waveform.

---

## Run Using Icarus Verilog

Compile:

```bash
iverilog -o sr_sim sr_flip_flop.v tb_sr_flip_flop.v
```

Run:

```bash
vvp sr_sim
```

---

## Expected Output

```text
==========================================
          SR FLIP-FLOP TEST
==========================================
Time    S R     Q Qbar
------------------------------------------
6       0 0     0 1
16      1 0     1 0
26      0 0     1 0
36      0 1     0 1
46      0 0     0 1
56      1 0     1 0
66      1 1     x x
------------------------------------------
Simulation completed successfully.
==========================================
```

---

## Waveform Simulation

The testbench generates:

```text
sr_flip_flop.vcd
```

Open it using:

```bash
gtkwave sr_flip_flop.vcd
```

The following signals can be observed:

```text
clk
rst
s
r
q
q_bar
```

The waveform demonstrates that the output changes according to the SR flip-flop truth table at the rising edge of the clock.

---

## Verification

The expected behavior is:

```text
S R = 00 → Hold
S R = 01 → Reset
S R = 10 → Set
S R = 11 → Invalid
```

The testbench checks each of these conditions.

---

## Applications

SR flip-flops are used in:

* Sequential logic circuits
* Memory elements
* Control circuits
* Registers
* Counters
* Digital systems
* Switch debouncing
* State machines

---

## Learning Objectives

This project demonstrates:

* Verilog sequential logic
* Flip-flop design
* Clocked circuits
* Reset operation
* `case` statements
* Testbench development
* VCD waveform generation
* Digital circuit verification

---

## Future Improvements

The project can be extended to include:

* Asynchronous reset
* JK flip-flop
* D flip-flop
* T flip-flop
* Parameterized registers
* Register file
* FPGA implementation

---

## License

This project is intended for educational and academic purposes.

---

## Author

**Your Name**

SR Flip-Flop Using Verilog HDL
