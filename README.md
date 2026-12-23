# Verilog counter labs

This is a university course (classroom) project. Two Verilog exercises implement the same 4-bit counter. Each lab has RTL, a testbench, and a Quartus II project targeting a Cyclone II `EP2C35F672C6` device.

Course PDFs, assignment specs, and other instructor-provided files belong in this repository and are kept as course-provided material. This snapshot currently contains the lab sources and Quartus project files only; no course PDFs or assignment specs were present in the repository history.

## What the design does

`counter` is a 4-bit register with:

- `clk_i`: clock input
- `rst_n_i`: asynchronous reset, active low
- `count_o`: 4-bit count output

On each rising clock edge the count increments by 1 and wraps from 15 to 0. When `rst_n_i` is low, the count is cleared to 0.

## How the two labs differ

`t1/src/counter.v` and `t2/src/counter.v` are identical. The labs differ in the testbench stimulus and in the Quartus project settings.

| | Lab `t1` | Lab `t2` |
|---|---|---|
| RTL | 4-bit counter | Same 4-bit counter |
| Testbench clock | Toggles every 10 ns (20 ns period) | Toggles every 0.5 ns (1 ns period; comment says 1 GHz) |
| Reset hold | 455 ns | 20 ns |
| Run time after reset release | 4000 ns | 1000 ns |
| Quartus testbench setup | Project files do not attach a NativeLink testbench | NativeLink is set to `test_counter` (`t2/tb/test_counter.v`) |
| Timing constraints | None listed | `t2/syn/counter.qsf` references `timing_constraints.sdc`, which is not in this repository |

Both testbenches only generate clock and reset. They print no pass/fail result. Checking the count requires a waveform viewer or an external checker.

The testbench comment `Generador de rellotge` is Catalan for “clock generator”.

## Layout

```
t1/src/counter.v          Lab 1 RTL
t1/tb/test_counter.v      Lab 1 testbench
t1/syn/counter.qpf        Lab 1 Quartus project
t1/syn/counter.qsf        Lab 1 Quartus settings
t2/src/counter.v          Lab 2 RTL (same source as lab 1)
t2/tb/test_counter.v      Lab 2 testbench
t2/syn/counter.qpf        Lab 2 Quartus project
t2/syn/counter.qsf        Lab 2 Quartus settings
```

## Build and run

### Simulation with Icarus Verilog

From the repository root:

```bash
iverilog -g2005 -o t1.vvp t1/src/counter.v t1/tb/test_counter.v
vvp t1.vvp

iverilog -g2005 -o t2.vvp t2/src/counter.v t2/tb/test_counter.v
vvp t2.vvp
```

Each run ends when the testbench calls `$finish`. Add `$dumpfile` / `$dumpvars` in a wrapper, or inspect waves in another simulator, to see `count_o`.

Icarus Verilog 12.0 compiles and runs both labs. During reset the count stays 0. After reset is released, the count increments on every rising clock and wraps at 16.

### Quartus II

1. Open `t1/syn/counter.qpf` or `t2/syn/counter.qpf` in Quartus II (the committed projects were created with 13.0 SP1).
2. Compile the `counter` revision.
3. Simulate with the matching `test_counter` testbench in a Verilog simulator supported by that Quartus install (the `.qsf` files name ModelSim-Altera).

Quartus synthesis, place-and-route, and FPGA programming have not been re-run for this repository snapshot. Lab `t2` still points at the missing `timing_constraints.sdc` file, so timing analysis in that project is unfinished until that file is restored.

## Status

This is a university course (classroom) project. The RTL is a small complete counter. The testbenches are stimulus-only. Automatic self-checking tests are unfinished. Hardware results are not included. Course-provided files stay in the tree.
