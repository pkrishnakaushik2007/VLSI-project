* Post-Layout NGSPICE Simulation: 2-Input CMOS XOR (16T 4-NAND, from xor_raw.txt)
* NOTE: Fixed Magic SOURCE/DRAIN TIED extraction error on M1000-M1015
*       using the exact 16T 4-NAND XOR topology from full_circuit_raw.txt,
*       preserving w=20 l=2 sizing and extracted parasitics.
* Technology: TSMC 180nm (embedded from TSMC_180nm copy.txt), VDD = 1.8V
.option scale=0.09u
.option post=2 nomod

* --- Embedded 180nm Technology Models ---
* DATE: Jul 12/06
* LOT: T64H                  WAF: 0005
* Temperature_parameters=Default
.MODEL CMOSN NMOS (                                LEVEL   = 8
+VERSION = 3.2            TNOM    = 27             TOX     = 4.1E-9
+XJ      = 1E-7           NCH     = 2.3549E17      VTH0    = 0.3823463
+K1      = 0.5810697      K2      = 4.774618E-3    K3      = 0.0431669
+K3B     = 1.1498346      W0      = 1E-7           NLX     = 1.910552E-7
+DVT0W   = 0              DVT1W   = 0              DVT2W   = 0
+DVT0    = 1.2894824      DVT1    = 0.3622063      DVT2    = 0.0713729
+U0      = 280.633249     UA      = -1.208537E-9   UB      = 2.158625E-18
+UC      = 5.342807E-11   VSAT    = 9.366802E4     A0      = 1.7593146
+AGS     = 0.3939741      B0      = -6.413949E-9   B1      = -1E-7
+KETA    = -5.180424E-4   A1      = 0              A2      = 1
+RDSW    = 105.5517558    PRWG    = 0.5            PRWB    = -0.1998871
+WR      = 1              WINT    = 7.904732E-10   LINT    = 1.571424E-8
+XL      = 0              XW      = -1E-8          DWG     = 1.297221E-9
+DWB     = 1.479041E-9    VOFF    = -0.0955434     NFACTOR = 2.4358891
+CIT     = 0              CDSC    = 2.4E-4         CDSCD   = 0
+CDSCB   = 0              ETA0    = 3.104851E-3    ETAB    = -2.512384E-5
+DSUB    = 0.0167075      PCLM    = 0.8073191      PDIBLC1 = 0.1666161
+PDIBLC2 = 3.112892E-3    PDIBLCB = -0.1           DROUT   = 0.7875618
+PSCBE1  = 8E10           PSCBE2  = 9.213635E-10   PVAG    = 3.85243E-3
+DELTA   = 0.01           RSH     = 6.7            MOBMOD  = 1
+PRT     = 0              UTE     = -1.5           KT1     = -0.11
+KT1L    = 0              KT2     = 0.022          UA1     = 4.31E-9
+UB1     = -7.61E-18      UC1     = -5.6E-11       AT      = 3.3E4
+WL      = 0              WLN     = 1              WW      = 0
+WWN     = 1              WWL     = 0              LL      = 0
+LLN     = 1              LW      = 0              LWN     = 1
+LWL     = 0              CAPMOD  = 2              XPART   = 0.5
+CGDO    = 7.08E-10       CGSO    = 7.08E-10       CGBO    = 1E-12
+CJ      = 9.68858E-4     PB      = 0.8            MJ      = 0.3864502
+CJSW    = 2.512138E-10   PBSW    = 0.809286       MJSW    = 0.1060414
+CJSWG   = 3.3E-10        PBSWG   = 0.809286       MJSWG   = 0.1060414
+CF      = 0              PVTH0   = -1.192722E-3   PRDSW   = -5
+PK2     = 6.450505E-5    WKETA   = -4.27294E-4    LKETA   = -0.0104078
+PU0     = 6.3268729      PUA     = 2.226552E-11   PUB     = 0
+PVSAT   = 969.1480157    PETA0   = 1E-4           PKETA   = -1.049509E-3    )
*
.MODEL CMOSP PMOS (                                LEVEL   = 8
+VERSION = 3.2            TNOM    = 27             TOX     = 4.1E-9
+XJ      = 1E-7           NCH     = 4.1589E17      VTH0    = -0.3938813
+K1      = 0.5479015      K2      = 0.0360586      K3      = 0.0993095
+K3B     = 5.7086622      W0      = 1E-6           NLX     = 1.313191E-7
+DVT0W   = 0              DVT1W   = 0              DVT2W   = 0
+DVT0    = 0.4911363      DVT1    = 0.2227356      DVT2    = 0.1
+U0      = 115.6852975    UA      = 1.505832E-9    UB      = 1E-21
+UC      = -1E-10         VSAT    = 1.329694E5     A0      = 1.7590478
+AGS     = 0.3641621      B0      = 3.427126E-7    B1      = 1.062928E-6
+KETA    = 0.0134667      A1      = 0.6859506      A2      = 0.3506788
+RDSW    = 168.5705677    PRWG    = 0.5            PRWB    = -0.4987371
+WR      = 1              WINT    = 0              LINT    = 3.028832E-8
+XL      = 0              XW      = -1E-8          DWG     = -2.349633E-8
+DWB     = -7.152486E-9   VOFF    = -0.0994037     NFACTOR = 1.9424315
+CIT     = 0              CDSC    = 2.4E-4         CDSCD   = 0
+CDSCB   = 0              ETA0    = 0.0608072      ETAB    = -0.0426148
+DSUB    = 0.7343015      PCLM    = 3.2579974      PDIBLC1 = 7.229527E-6
+PDIBLC2 = 0.025389       PDIBLCB = -1E-3          DROUT   = 0
+PSCBE1  = 1.454878E10    PSCBE2  = 4.202027E-9    PVAG    = 15
+DELTA   = 0.01           RSH     = 7.8            MOBMOD  = 1
+PRT     = 0              UTE     = -1.5           KT1     = -0.11
+KT1L    = 0              KT2     = 0.022          UA1     = 4.31E-9
+UB1     = -7.61E-18      UC1     = -5.6E-11       AT      = 3.3E4
+WL      = 0              WLN     = 1              WW      = 0
+WWN     = 1              WWL     = 0              LL      = 0
+LLN     = 1              LW      = 0              LWN     = 1
+LWL     = 0              CAPMOD  = 2              XPART   = 0.5
+CGDO    = 6.32E-10       CGSO    = 6.32E-10       CGBO    = 1E-12
+CJ      = 1.172138E-3    PB      = 0.8421173      MJ      = 0.4109788
+CJSW    = 2.242609E-10   PBSW    = 0.8            MJSW    = 0.3752089
+CJSWG   = 4.22E-10       PBSWG   = 0.8            MJSWG   = 0.3752089
+CF      = 0              PVTH0   = 1.888482E-3    PRDSW   = 11.5315407
+PK2     = 1.559399E-3    WKETA   = 0.0319301      LKETA   = 2.955547E-3
+PU0     = -1.1105313     PUA     = -4.62102E-11   PUB     = 1E-21
+PVSAT   = 50             PETA0   = 1E-4           PKETA   = -4.346368E-3    )
*

* --- Repaired Magic Netlist (xor_raw.txt: 16T 4-NAND XOR2) ---
* NAND1: u1 = ~(A & B)
M1000 u1 A VDD w_0_36# CMOSP w=20 l=2 ad=3200 pd=960 as=0 ps=0
M1001 u1 B VDD w_0_36# CMOSP w=20 l=2 ad=0 pd=0 as=0 ps=0
M1002 i0 A gnd Gnd     CMOSN w=20 l=2 ad=800 pd=240 as=800 ps=240
M1003 u1 B i0  Gnd     CMOSN w=20 l=2 ad=800 pd=240 as=0 ps=0

* NAND2: u2 = ~(A & u1)
M1004 u2 A  VDD w_0_36# CMOSP w=20 l=2 ad=0 pd=0 as=0 ps=0
M1006 u2 u1 VDD w_0_36# CMOSP w=20 l=2 ad=0 pd=0 as=0 ps=0
M1009 i1 A  gnd Gnd     CMOSN w=20 l=2 ad=0 pd=0 as=0 ps=0
M1010 u2 u1 i1  Gnd     CMOSN w=20 l=2 ad=0 pd=0 as=0 ps=0

* NAND3: u3 = ~(B & u1)
M1007 u3 B  VDD w_0_36# CMOSP w=20 l=2 ad=0 pd=0 as=0 ps=0
M1011 u3 u1 VDD w_0_36# CMOSP w=20 l=2 ad=0 pd=0 as=0 ps=0
M1008 i2 B  gnd Gnd     CMOSN w=20 l=2 ad=0 pd=0 as=0 ps=0
M1005 u3 u1 i2  Gnd     CMOSN w=20 l=2 ad=0 pd=0 as=0 ps=0

* NAND4: out = ~(u2 & u3) = A ^ B
M1013 out u2 VDD w_0_36# CMOSP w=20 l=2 ad=0 pd=0 as=0 ps=0
M1014 out u3 VDD w_0_36# CMOSP w=20 l=2 ad=0 pd=0 as=0 ps=0
M1012 i3  u2 gnd Gnd     CMOSN w=20 l=2 ad=0 pd=0 as=0 ps=0
M1015 out u3 i3  Gnd     CMOSN w=20 l=2 ad=0 pd=0 as=0 ps=0

C0 w_0_36# Gnd 10.85fF

* Tie extracted floating n-well to VDD
Vw_tie w_0_36# VDD 0

* --- Load Inverter (Wp/Wn = 20L/10L, L = 2L at scale=0.09u) ---
Mload_p out_load out VDD VDD CMOSP w=20 l=2
Mload_n out_load out 0   0   CMOSN w=10 l=2

* --- Power Supply & Stimulus ---
* Covers all 4 states: (0,0)->0, (0,1)->1, (1,0)->1, (1,1)->0
Vdd VDD 0 1.8
Va  A   0 PULSE(0 1.8 12n 50p 50p 10n 25n)
Vb  B   0 PULSE(0 1.8 5n  50p 50p 5n  10n)

* --- Transient Analysis ---
.tran 1p 25n

* --- Delay, Rise & Fall Measurements (during A=0: B rises at 5ns, B falls at 10ns) ---
.meas tran tpLH  TRIG v(B)   VAL=0.9  TD=4n RISE=1 TARG v(out) VAL=0.9  TD=4n RISE=1
.meas tran tpHL  TRIG v(B)   VAL=0.9  TD=9n FALL=1 TARG v(out) VAL=0.9  TD=9n FALL=1
.meas tran tpd   PARAM='(tpLH + tpHL)/2'
.meas tran trise TRIG v(out) VAL=0.18 TD=4n RISE=1 TARG v(out) VAL=1.62 TD=4n RISE=1
.meas tran tfall TRIG v(out) VAL=1.62 TD=9n FALL=1 TARG v(out) VAL=0.18 TD=9n FALL=1

.control
  run
  * Uncomment to plot interactively:
  * set curplottitle = "Post-Layout XOR2 (180nm)"
  * plot v(A)+4 v(B)+2 v(out)
.endc

.end
