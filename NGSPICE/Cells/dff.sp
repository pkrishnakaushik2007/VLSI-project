* Post-Layout NGSPICE Simulation: 11T TSPC Rising-Edge D Flip-Flop (from dff_raw.txt)
* Part I Q4: Verifies functionality and measures t_cq (LH/HL), trise, tfall,
*            plus automated setup-time and hold-time characterization sweeps.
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

* --- Extracted Magic Netlist (dff_raw.txt) ---
M1000 Q Qbar VDD w_0_36# CMOSP w=20 l=2
+  ad=200 pd=60 as=800 ps=240
M1001 gnd D n2_dff Gnd CMOSN w=20 l=2
+  ad=800 pd=240 as=200 ps=60
M1002 tsp3_dff CLK Qbar Gnd CMOSN w=20 l=2
+  ad=200 pd=60 as=200 ps=60
M1003 Qbar n3_dff VDD w_0_36# CMOSP w=20 l=2
+  ad=200 pd=60 as=0 ps=0
M1004 tsp2_dff n2_dff n3_dff Gnd CMOSN w=20 l=2
+  ad=200 pd=60 as=200 ps=60
M1005 n3_dff CLK VDD w_0_36# CMOSP w=20 l=2
+  ad=200 pd=60 as=0 ps=0
M1006 tsp1_dff D VDD w_0_36# CMOSP w=20 l=2
+  ad=200 pd=60 as=0 ps=0
M1007 gnd CLK tsp2_dff Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1008 gnd Qbar Q Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=200 ps=60
M1009 n2_dff CLK tsp1_dff w_0_36# CMOSP w=20 l=2
+  ad=200 pd=60 as=0 ps=0
M1010 gnd n3_dff tsp3_dff Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=0 ps=0
C0 w_0_36# Gnd 6.87fF

* Tie extracted floating n-well to VDD
Vw_tie w_0_36# VDD 0

* --- Load Inverter (Wp/Wn = 20L/10L, L = 2L at scale=0.09u) ---
Mload_p q_load Q VDD VDD CMOSP w=20 l=2
Mload_n q_load Q 0   0   CMOSN w=10 l=2

* --- Power Supply & Stimulus ---
* CLK period = 4ns (rising edges at 2ns, 6ns, 10ns)
* D goes HIGH at td_rise (default 1.0n -> captured at CLK=2ns: Q 0->1)
* D goes LOW  at td_rise+td_pw (default 5.0n -> captured at CLK=6ns: Q 1->0)
.param td_rise=1.0n
.param td_pw=4.0n
Vdd  VDD 0 1.8
Vclk CLK 0 PULSE(0 1.8 2n 50p 50p 2n 4n)
Vd   D   0 PULSE(0 1.8 {td_rise} 50p 50p {td_pw} 16n)

.control
  echo "=== Nominal DFF Simulation (t_cq_LH, t_cq_HL, trise, tfall) ==="
  tran 1p 12n
  meas tran t_cq_LH TRIG v(CLK) VAL=0.9  TD=1.5n RISE=1 TARG v(Q) VAL=0.9  TD=1.5n RISE=1
  meas tran t_cq_HL TRIG v(CLK) VAL=0.9  TD=5.5n RISE=1 TARG v(Q) VAL=0.9  TD=5.5n FALL=1
  let t_cq_avg = (t_cq_LH + t_cq_HL) / 2
  print t_cq_avg
  meas tran trise_Q TRIG v(Q)   VAL=0.18 TD=1.5n RISE=1 TARG v(Q) VAL=1.62 TD=1.5n RISE=1
  meas tran tfall_Q TRIG v(Q)   VAL=1.62 TD=5.5n FALL=1 TARG v(Q) VAL=0.18 TD=5.5n FALL=1

  echo ""
  echo "=== Setup Time Sweep (CLK rising at 2.00ns; t_setup = 2.00n - D_rise at 5% t_cq degradation) ==="
  foreach t_d 1.50n 1.70n 1.80n 1.85n 1.90n 1.92n 1.94n 1.96n 1.98n
    alterparam td_rise = $t_d
    alterparam td_pw = 4.0n
    reset
    tran 1p 4n
    meas tran tcq_su TRIG v(CLK) VAL=0.9 TD=1.5n RISE=1 TARG v(Q) VAL=0.9 TD=1.5n RISE=1
    echo "D_rise=$t_d (t_setup_candidate = 2.00n - $t_d)"
  end

  echo ""
  echo "=== Hold Time Sweep (D rises at 1.0n, falls after CLK=2.00ns; t_hold = D_fall - 2.00n) ==="
  alterparam td_rise = 1.0n
  foreach pw 1.50n 1.30n 1.20n 1.15n 1.10n 1.05n 1.02n 1.00n
    alterparam td_pw = $pw
    reset
    tran 1p 4n
    meas tran tcq_hd TRIG v(CLK) VAL=0.9 TD=1.5n RISE=1 TARG v(Q) VAL=0.9 TD=1.5n RISE=1
    echo "D_fall=1.0n+$pw (t_hold_candidate = 1.0n + $pw - 2.00n)"
  end

  * Restore nominal parameters for interactive plotting if desired:
  alterparam td_rise = 1.0n
  alterparam td_pw = 4.0n
  reset
  tran 1p 12n
  * Uncomment to plot interactively:
  * set curplottitle = "Post-Layout TSPC DFF (180nm)"
  * plot v(CLK)+4 v(D)+2 v(Q)
.endc

.end
