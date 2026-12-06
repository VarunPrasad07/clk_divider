# Parameterized Clock Divider (Verilog)

Even-ratio clock divider: `clk_out = clk / DIV` with a 50 % duty cycle.

## Features
- `DIV` parameter (default 100)
- Toggles `clk_out` every `DIV/2` input clocks
- Asynchronous active-high reset

## Interface
| Signal | Dir | Width | Description |
|---|---|---|---|
| `clk` | in | 1 | Input clock |
| `rst` | in | 1 | Async reset |
| `clk_out` | out | 1 | Divided clock |

## Verification
Self-running testbench with `DIV = 10` that prints `count` / `clk_out` and dumps a VCD.

## How to run
```bash
iverilog -o sim clk_divider.v clk_divider_tb.v && vvp sim
gtkwave clock_divider.vcd
```

## Files
```
clk_divider.v
clk_divider_tb.v
```

## Tools
Verilog / SystemVerilog · Verilator · Icarus Verilog · Yosys · GTKWave

---
Author: **Varun Prasad S** · [GitHub](https://github.com/VarunPrasad07) · [LinkedIn](https://www.linkedin.com/in/varunprasad07/)
