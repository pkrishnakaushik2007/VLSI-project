# 4-bit CLA and SIMD-Reconfigurable 8-bit Adder

**Krishna Kaushik — Roll number 2025102069**
EC2.201 VLSI Design, Monsoon 2026, IIIT Hyderabad

GitHub: https://github.com/pkrishnakaushik2007/VLSI-project

This is the submission folder. The single answer document is
`KrishnaKaushik_2025102069.pdf` (14-page course project report, all questions
from the handout answered). Everything else is supporting source, technology
data, evidence and figures.

## Folder layout

```
KrishnaKaushik_2025102069/
├── KrishnaKaushik_2025102069.pdf   <-- final report (submit this)
├── README.md                        <-- this file
├── Tech/       TSMC_180nm.txt (SPICE model card),
│               SCN6M_DEEP.09.tech27 (MAGIC technology)
├── NGSPICE/    schematic decks (.cir), analysis decks, model card copy,
│               RESULTS.md (measured values), logs, hardcopy plot originals,
│               report.tex (LaTeX source)
│   ├── Cells/  extracted post-layout cell nets: inv, nand, or, xor, dff, simd_gate
│   ├── Top/    extracted full registered CLA, registered CLA, SIMD8, baseline
│   ├── plots/  ngspice hardcopy EPS and PDF originals of every report figure
│   └── logs/   raw ngspice logs of the submitted decks
├── Magic/      .mag layouts of all cells and the two full macros;
│   └── Raw/    raw Magic extraction text files
├── Verilog/    RTL modules and self-checking testbenches (as submitted)
├── Fpga/       rtl/ and sim/ copies of the board RTL and testbenches;
│               see Fpga/README.md for the constraint mapping
└── Figures/    report figures: ngspice waveforms, MAGIC layout screenshots,
                Vivado simulation screenshots, oscilloscope and board photos.
                Every file is named KrishnaKaushik_2025102069_<question>_<item>,
                e.g. I5_inv_postlayout.png, I7_layout_cla4_reg.png,
                II1_layout_simd8_reg.png, III2_cla4_dso.png.
```

## How to run everything

All commands below are run from this folder. Tools needed: NGSPICE, MAGIC with
the course technology, Icarus Verilog (`iverilog` and `vvp`), and Vivado for the
FPGA flow. No Python is needed to reproduce the simulations.

### 1. NGSPICE — schematic and post-layout

```bash
cd NGSPICE
ngspice -b inv.cir            # schematic inverter
ngspice -b cla4_final.cir     # registered 4-bit CLA, all five handout vectors
ngspice -b simdfinal.cir      # SIMD8, both modes
ngspice -b Cells/dff.sp       # extracted 11T TSPC DFF (models embedded)
ngspice -b Top/full_circuit.sp # post-layout worst-case carry path
ngspice -b Top/simd8_reg.sp    # post-layout SIMD8, modes 0 and 1
```

The schematic decks include `TSMC_180nm.txt` from this folder. The extracted
`*.sp` netlists carry the 180 nm models and the extracted node capacitances.
The corrected timing/baseline decks are also in `NGSPICE/`; their purpose is
described in `NGSPICE/RESULTS.md`. All numbers quoted in the report come from
ngspice `.meas` statements; the raw output is kept in `NGSPICE/logs/`.

### 2. MAGIC — open and extract a layout

```bash
magic -d XR -T Tech/SCN6M_DEEP.09.tech27 Magic/cla4_reg.mag
magic -d XR -T Tech/SCN6M_DEEP.09.tech27 Magic/simd8_reg.mag
```

Inside MAGIC use `view` to fit the cell, `expand` for subcells, `drc check`,
then `extract all` and `ext2spice cthresh 0`. The raw extraction text is in
`Magic/Raw/`.

### 3. Verilog — functional verification

```bash
cd Verilog
iverilog -g2012 -o tb_cla.out tb_kkcla4_xdcfix.v kkcla4_xdcfix.v
vvp tb_cla.out
iverilog -g2012 -o tb_simd.out tb_kksimd8_xdcfix.v kksimd8_xdcfix.v
vvp tb_simd.out
```

The CLA testbench covers 512 operand/carry combinations and the SIMD testbench
covers all 262144 input/mode combinations; both report zero errors.

### 4. FPGA

The RTL and testbenches are repeated under `Fpga/rtl/` and `Fpga/sim/` in the
same layout used by the FPGA flow. The original project zip contained no
separate `.xdc` or Vivado `.tcl` files; the switch, button and Pmod mapping is
documented in the comments of `Verilog/kkcla4_xdcfix.v` and
`Verilog/kksimd8_xdcfix.v` and summarised in Part III of the report. The
oscilloscope captures in `Figures/` are the hardware evidence.
