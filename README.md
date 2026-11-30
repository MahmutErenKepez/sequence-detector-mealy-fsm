# Mealy FSM Sequence Detector — "Three or More Consecutive Zeros"

A Mealy finite state machine in SystemVerilog. It watches a serial bit stream `X` and drives `Z = 1` while three or more consecutive `0`s have been received.

- **Inputs:** `clk` (rising edge), `rst` (asynchronous, active-low), `X` (serial data)
- **Output:** `Z` (Mealy output, depends on the current state and `X`)
- **States:** `S0` (no zero), `S1` (one zero), `S2` (two zeros), `S3` (three or more zeros)

```
S0 --0--> S1 --0--> S2 --0/Z=1--> S3 --0/Z=1--> S3
 ^          |         |              |
 +----1-----+----1----+------1-------+
```

The design uses an `always_comb` block for next-state and output logic and an `always_ff` block for the state register.

## Files
- `src/seq_detector_mealy.sv`: the FSM (the assignment required the module to be named after the student, so it is `MahmutEren_Kepez`)
- `sim/tb_seq_detector_mealy.sv`: testbench that applies a 32-bit pattern plus edge cases and prints `X` and `Z` each clock

## Simulate (Vivado xsim)

```bash
xvlog -sv src/seq_detector_mealy.sv sim/tb_seq_detector_mealy.sv
xelab tb_MahmutEren_Kepez -s sim
xsim sim -R
```

*Course project: EED4521 Advanced Logic Design, Assignment 2 (Dokuz Eylül University).*
