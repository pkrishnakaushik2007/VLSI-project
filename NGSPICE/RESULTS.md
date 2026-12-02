# Verified ngspice measurement results

```
VERIFIED NGSPICE RESULTS (Krishna Kaushik, Roll 2025102069)
========================================================
Technology: TSMC 180 nm BSIM3 (TSMC_180nm.txt), VDD = 1.8 V, T = 27 C,
Magic SCN 6M DEEP 0.09 tech27, lambda = 0.09 um, all 50% = 0.9 V.

PART I - GATES, schematic / post-layout tpd (ps)
  INV 12.6 / 35.8    NAND2 31.6 / 56.0    NOR2 21.0 / --
  OR2 51.4 / 139.9   XOR2 94.2 / 78.0     AND2 49.6 / --
  INVLOAD (20L/10L) 12.3 ps (schematic)
  Post-layout slews: INV tr/tf = 66.2/31.8 ps, NAND2 99.6/71.5 ps,
                     OR2 89.8/79.2 ps, XOR2 55.8/48.2 ps.

PART I - TSPC DFF
                    tcq_LH   tcq_HL   tsetup    thold
  schematic          38 ps    91 ps   ~ -13 ps  ~ -25 ps
  post-layout        89 ps   146 ps   ~ -41 ps  ~ -37 ps
  Setup criterion: 10% tcq degradation from flat 88.7 ps (post-layout).
  Hold criterion: Q at 1 ns after edge fails between -35 and -40 ps.
  Original dff.sp powers up Q=1, so corrected startup decks were used.

PART I - 4-bit CLA
  Five CLA vectors in cla4_final.cir all match (see report Table 2.3).
  Worst-case combinational tpd: schematic 311 ps (S3 falling,
  cla4_wc_pre.cir); post-layout 1114 ps (full_circuit.sp, C0 falling ->
  C4 falling).  Post-layout carry chain from C0 up:
  S0 179 ps, S1 436 ps, S2 692 ps, S3 947 ps, C4 965 ps (C0 rising).
  fmax: 0.84 GHz conservative (0.97 GHz by literal handout expression).
  Pavg = 0.673 mW (2 ns-12 ns at 200 MHz), PDP = 0.749 pJ.

PART II - SIMD 8-bit
  A=0x2F B=0x35 Cin=0: mode0 S=0x64, mode1 S=0x54 (ngspice).
  Carry gate truth table: (Cout,MODE) (0,0)=0.008 V, (1,0)=1.8 V,
                          (0,1)=0.021 V, (1,1)=0.013 V.
  Post-layout mode0: tpd(C0->S7)=1.802 ns, tpd(C0->Cout)=1.689 ns,
                     gate delay Cout_low->Cin_hi=217 ps.
  Post-layout mode1: tpd(C0->S3)=810 ps, Cin_high stays <1.3 mV.
  Baseline (gate removed): tpd=1.711 ns, Pavg=2.801 mW, EDP=8.20e-21 J s.
  SIMD mode0: tpd=1.802 ns, Pavg=2.826 mW, EDP=9.17e-21 J s.
  Penalties: delay +90 ps (+5.3%), power +0.91%, EDP +11.8%.
  SIMD mode1: Pavg=1.992 mW (29% lower than baseline), EDP=1.31e-21 J s.

PART III - Verilog / FPGA
  iverilog: CLA4 512/512 arithmetic cases + scope check PASS.
  iverilog: SIMD8 262144/262144 input/mode cases + scope check PASS.
  FPGA DSO: divided scope clock measured 195.31 kHz; sum/carry outputs follow
  the switch inputs (see dso_sum.png, dso_setup.png).
```
