# FPGA flow files

The original project zip provided the board RTL and the self-checking
testbenches, but no separate XDC constraints file and no Vivado TCL build
script. Those files are therefore not invented here.

- `rtl/kkcla4_xdcfix.v` — registered 4-bit CLA top level (`fpga_top`)
- `rtl/kksimd8_xdcfix.v` — SIMD-reconfigurable 8-bit adder top level (`fpga_top`)
- `sim/tb_kkcla4_xdcfix.v` — 512-vector CLA testbench with scope-mode check
- `sim/tb_kksimd8_xdcfix.v` — 262144-vector SIMD testbench with scope-mode check

Pin mapping (from the RTL comments): `sw[3:0]=A`, `sw[7:4]=B`, `btnU=Cin`,
`btnR=SIMD_MODE`, `btnC=reset`, `btnL=slow scope update`; `ja[4:0]=SUM/Cout`
for Part I and `ja[7:0]=SUM` for Part II; `jb[7:0]` carries the internal carry
and debug signals together with the divided scope clock. Oscilloscope captures
and Vivado simulation screenshots are in `../Figures/`.
