* Post-Layout NGSPICE Simulation: Registered 4-bit CLA (from cla4_reg_raw.txt)
* Part I Q8, Q9, Q10, Q11: Worst-case critical path delay (A=1111, B=0000, Cin: 0->1->0),
*                          internal combinational delays, rise/fall times, Pavg & PDP.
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

* --- Extracted Magic Subcircuit (cla4_reg_raw.txt) ---
.subckt cla4_reg a0_in a1_in a2_in a3_in b0_in b1_in b2_in b3_in cin_in clk sum0 sum1
+ sum2 sum3 cout vdd gnd
M1000 xrci_qm xrci_xm_xb gnd Gnd CMOSN w=40 l=2
+  ad=880 pd=226 as=44440 ps=10896
M1001 xra0_xs_xb xra0_xs_x gnd Gnd CMOSN w=40 l=2
+  ad=440 pd=102 as=0 ps=0
M1002 a_291_1429# xcla_t20 a_281_1429# vdd CMOSP w=100 l=2
+  ad=800 pd=216 as=800 ps=216
M1003 sum2 xrs2_xs_xb vdd vdd CMOSP w=100 l=2
+  ad=1650 pd=344 as=111100 ps=23324
M1004 vdd xrc4_xs_x xrc4_xs_xb vdd CMOSP w=100 l=2
+  ad=0 pd=0 as=1100 ps=222
M1005 cout clk xrc4_xs_x vdd CMOSP w=50 l=2
+  ad=1650 pd=344 as=1100 ps=244
M1006 s0 clk xrs0_xm_x vdd CMOSP w=50 l=2
+  ad=1650 pd=366 as=1100 ps=244
M1007 xrb0_qm clk xrb0_xm_x Gnd CMOSN w=20 l=2
+  ad=880 pd=226 as=440 ps=124
M1008 xcla_xs0_bb cir gnd Gnd CMOSN w=10 l=2
+  ad=330 pd=104 as=0 ps=0
M1009 xrc4_xs_xb xrc4_xs_x gnd Gnd CMOSN w=40 l=2
+  ad=440 pd=102 as=0 ps=0
M1010 sum3 clkb xrs3_xs_x Gnd CMOSN w=20 l=2
+  ad=660 pd=164 as=440 ps=124
M1011 xrs0_qm clk xrs0_xs_x Gnd CMOSN w=20 l=2
+  ad=880 pd=226 as=440 ps=124
M1012 xra3_qm clk xra3_xs_x Gnd CMOSN w=20 l=2
+  ad=880 pd=226 as=440 ps=124
M1013 xrs2_qm clkb xrs2_xm_x vdd CMOSP w=50 l=2
+  ad=2200 pd=466 as=1100 ps=244
M1014 xcla_t00 xcla_xt00_nint gnd Gnd CMOSN w=40 l=2
+  ad=440 pd=102 as=0 ps=0
M1015 sum0 xrs0_xs_xb gnd Gnd CMOSN w=40 l=2
+  ad=660 pd=164 as=0 ps=0
M1016 xcla_xs3_bb xcla_p3 s3 Gnd CMOSN w=20 l=2
+  ad=330 pd=104 as=660 ps=186
M1017 vdd clk clkb vdd CMOSP w=100 l=2
+  ad=0 pd=0 as=11000 ps=2220
M1018 xrb1_qm clk xrb1_xm_x Gnd CMOSN w=20 l=2
+  ad=880 pd=226 as=440 ps=124
M1019 xrb2_qm clk xrb2_xm_x Gnd CMOSN w=20 l=2
+  ad=880 pd=226 as=440 ps=124
M1020 gnd xcla_g0 a_1501_724# Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=160 ps=56
M1021 b1r a1r xcla_p1 vdd CMOSP w=100 l=2
+  ad=2750 pd=566 as=2200 ps=444
M1022 b0_in clk xrb0_xm_x vdd CMOSP w=50 l=2
+  ad=550 pd=122 as=1100 ps=244
M1023 xcla_t31 xcla_xt31_nint gnd Gnd CMOSN w=40 l=2
+  ad=440 pd=102 as=0 ps=0
M1024 vdd cir xcla_xt22_nint vdd CMOSP w=25 l=2
+  ad=0 pd=0 as=1100 ps=288
M1025 xra0_qm clk xra0_xm_x Gnd CMOSN w=20 l=2
+  ad=880 pd=226 as=440 ps=124
M1026 xrb3_qm clk xrb3_xm_x Gnd CMOSN w=20 l=2
+  ad=880 pd=226 as=440 ps=124
M1027 a_1771_1029# xcla_t11 vdd vdd CMOSP w=75 l=2
+  ad=600 pd=166 as=0 ps=0
M1028 vdd xcla_xt00_nint xcla_t00 vdd CMOSP w=100 l=2
+  ad=0 pd=0 as=1100 ps=222
M1029 xcla_xg3_nint a3r vdd vdd CMOSP w=25 l=2
+  ad=550 pd=144 as=0 ps=0
M1030 gnd xcla_t32 xcla_xc4_nint Gnd CMOSN w=10 l=2
+  ad=0 pd=0 as=550 ps=210
M1031 a2_in clkb xra2_xm_x Gnd CMOSN w=20 l=2
+  ad=220 pd=62 as=440 ps=124
M1032 b1_in clk xrb1_xm_x vdd CMOSP w=50 l=2
+  ad=550 pd=122 as=1100 ps=244
M1033 a_761_1149# xcla_p2 a_751_1149# Gnd CMOSN w=40 l=2
+  ad=320 pd=96 as=320 ps=96
M1034 xcla_xs0_bb xcla_xs0_ab s0 vdd CMOSP w=50 l=2
+  ad=825 pd=194 as=0 ps=0
M1035 xcla_xp3_bb b3r vdd vdd CMOSP w=50 l=2
+  ad=1650 pd=344 as=0 ps=0
M1036 a3r xra3_xs_xb vdd vdd CMOSP w=100 l=2
+  ad=1650 pd=344 as=0 ps=0
M1037 xra3_xm_xb xra3_xm_x gnd Gnd CMOSN w=40 l=2
+  ad=440 pd=102 as=0 ps=0
M1038 vdd clk clkb vdd CMOSP w=100 l=2
+  ad=0 pd=0 as=0 ps=0
M1039 xrs0_qm xrs0_xm_xb vdd vdd CMOSP w=100 l=2
+  ad=2200 pd=466 as=0 ps=0
M1040 vdd xrs2_xm_x xrs2_xm_xb vdd CMOSP w=100 l=2
+  ad=0 pd=0 as=1100 ps=222
M1041 xrci_qm clk xrci_xm_x Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=440 ps=124
M1042 xcla_c1 xcla_xs1_ab s1 Gnd CMOSN w=20 l=2
+  ad=440 pd=124 as=660 ps=186
M1043 vdd xcla_g1 xcla_xt20_nint vdd CMOSP w=25 l=2
+  ad=0 pd=0 as=550 ps=144
M1044 xcla_xt11_nint xcla_p1 vdd vdd CMOSP w=25 l=2
+  ad=825 pd=216 as=0 ps=0
M1045 vdd cir xcla_xt00_nint vdd CMOSP w=25 l=2
+  ad=0 pd=0 as=550 ps=144
M1046 b2_in clk xrb2_xm_x vdd CMOSP w=50 l=2
+  ad=550 pd=122 as=1100 ps=244
M1047 b3_in clk xrb3_xm_x vdd CMOSP w=50 l=2
+  ad=550 pd=122 as=1100 ps=244
M1048 xcla_xp0_bb xcla_xp0_ab xcla_p0 vdd CMOSP w=100 l=2
+  ad=1650 pd=344 as=2200 ps=444
M1049 a_471_1149# xcla_p3 xcla_xt30_nint Gnd CMOSN w=20 l=2
+  ad=160 pd=56 as=220 ps=62
M1050 xrs2_qm clk xrs2_xs_x Gnd CMOSN w=20 l=2
+  ad=880 pd=226 as=440 ps=124
M1051 a_101_1149# xcla_p0 a_91_1149# Gnd CMOSN w=40 l=2
+  ad=320 pd=96 as=320 ps=96
M1052 sum2 xrs2_xs_xb gnd Gnd CMOSN w=40 l=2
+  ad=660 pd=164 as=0 ps=0
M1053 a1r xra1_xs_xb gnd Gnd CMOSN w=40 l=2
+  ad=660 pd=164 as=0 ps=0
M1054 xrs2_xm_xb xrs2_xm_x gnd Gnd CMOSN w=40 l=2
+  ad=440 pd=102 as=0 ps=0
M1055 xrs1_qm clk xrs1_xm_x Gnd CMOSN w=20 l=2
+  ad=880 pd=226 as=440 ps=124
M1056 b0r clk xrb0_xs_x vdd CMOSP w=50 l=2
+  ad=2750 pd=566 as=1100 ps=244
M1057 cin_in clk xrci_xm_x vdd CMOSP w=50 l=2
+  ad=550 pd=122 as=1100 ps=244
M1058 vdd clk clkb vdd CMOSP w=100 l=2
+  ad=0 pd=0 as=0 ps=0
M1059 a_1191_1404# xcla_t32 a_1181_1404# vdd CMOSP w=125 l=2
+  ad=1000 pd=266 as=1000 ps=266
M1060 a_951_1149# xcla_p3 xcla_xt33_nint Gnd CMOSN w=50 l=2
+  ad=400 pd=116 as=550 ps=122
M1061 xcla_xs3_bb xcla_c3 vdd vdd CMOSP w=25 l=2
+  ad=825 pd=194 as=0 ps=0
M1062 vdd clk clkb vdd CMOSP w=100 l=2
+  ad=0 pd=0 as=0 ps=0
M1063 a2r clkb xra2_xs_x Gnd CMOSN w=20 l=2
+  ad=660 pd=164 as=440 ps=124
M1064 b2r clk xrb2_xs_x vdd CMOSP w=50 l=2
+  ad=2750 pd=566 as=1100 ps=244
M1065 b1r clk xrb1_xs_x vdd CMOSP w=50 l=2
+  ad=0 pd=0 as=1100 ps=244
M1066 vdd xcla_xt10_nint xcla_t10 vdd CMOSP w=100 l=2
+  ad=0 pd=0 as=1100 ps=222
M1067 a3r clkb xra3_xs_x Gnd CMOSN w=20 l=2
+  ad=660 pd=164 as=0 ps=0
M1068 vdd xrb0_xs_x xrb0_xs_xb vdd CMOSP w=100 l=2
+  ad=0 pd=0 as=1100 ps=222
M1069 xcla_xs0_bb xcla_p0 s0 Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=660 ps=186
M1070 gnd cir a_981_1149# Gnd CMOSN w=50 l=2
+  ad=0 pd=0 as=400 ps=116
M1071 vdd xcla_p2 xcla_xs2_ab vdd CMOSP w=25 l=2
+  ad=0 pd=0 as=275 ps=72
M1072 gnd xcla_g1 a_1931_724# Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=160 ps=56
M1073 vdd xcla_p1 xcla_xt22_nint vdd CMOSP w=25 l=2
+  ad=0 pd=0 as=0 ps=0
M1074 xcla_c2 xcla_p2 s2 vdd CMOSP w=50 l=2
+  ad=1100 pd=244 as=1650 ps=366
M1075 xra0_qm xra0_xm_xb vdd vdd CMOSP w=100 l=2
+  ad=2200 pd=466 as=0 ps=0
M1076 xra1_qm xra1_xm_xb vdd vdd CMOSP w=100 l=2
+  ad=2200 pd=466 as=0 ps=0
M1077 vdd xrc4_xm_x xrc4_xm_xb vdd CMOSP w=100 l=2
+  ad=0 pd=0 as=1100 ps=222
M1078 xrc4_qm clkb xrc4_xs_x vdd CMOSP w=50 l=2
+  ad=2200 pd=466 as=0 ps=0
M1079 b3r clk xrb3_xs_x vdd CMOSP w=50 l=2
+  ad=2750 pd=566 as=1100 ps=244
M1080 vdd xrb2_xs_x xrb2_xs_xb vdd CMOSP w=100 l=2
+  ad=0 pd=0 as=1100 ps=222
M1081 vdd xrb1_xs_x xrb1_xs_xb vdd CMOSP w=100 l=2
+  ad=0 pd=0 as=1100 ps=222
M1082 gnd xcla_t30 xcla_xc4_nint Gnd CMOSN w=10 l=2
+  ad=0 pd=0 as=0 ps=0
M1083 vdd xcla_p0 xcla_xt33_nint vdd CMOSP w=25 l=2
+  ad=0 pd=0 as=1375 ps=360
M1084 vdd clk clkb vdd CMOSP w=100 l=2
+  ad=0 pd=0 as=0 ps=0
M1085 xra0_qm clkb xra0_xs_x vdd CMOSP w=50 l=2
+  ad=0 pd=0 as=1100 ps=244
M1086 xra1_qm clkb xra1_xs_x vdd CMOSP w=50 l=2
+  ad=0 pd=0 as=1100 ps=244
M1087 vdd xcla_g0 xcla_xt10_nint vdd CMOSP w=25 l=2
+  ad=0 pd=0 as=550 ps=144
M1088 a_1631_724# xcla_p0 a_1621_724# Gnd CMOSN w=30 l=2
+  ad=240 pd=76 as=240 ps=76
M1089 xrc4_xm_xb xrc4_xm_x gnd Gnd CMOSN w=40 l=2
+  ad=440 pd=102 as=0 ps=0
M1090 xra2_qm xra2_xm_xb vdd vdd CMOSP w=100 l=2
+  ad=2200 pd=466 as=0 ps=0
M1091 xrs3_qm clk xrs3_xm_x Gnd CMOSN w=20 l=2
+  ad=880 pd=226 as=440 ps=124
M1092 vdd xcla_xt22_nint xcla_t22 vdd CMOSP w=100 l=2
+  ad=0 pd=0 as=1100 ps=222
M1093 xrs0_qm xrs0_xm_xb gnd Gnd CMOSN w=40 l=2
+  ad=0 pd=0 as=0 ps=0
M1094 xrb0_qm clk xrb0_xs_x Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=440 ps=124
M1095 vdd xrb3_xs_x xrb3_xs_xb vdd CMOSP w=100 l=2
+  ad=0 pd=0 as=1100 ps=222
M1096 xra2_qm clkb xra2_xs_x vdd CMOSP w=50 l=2
+  ad=0 pd=0 as=1100 ps=244
M1097 vdd xcla_xg2_nint xcla_g2 vdd CMOSP w=100 l=2
+  ad=0 pd=0 as=1100 ps=222
M1098 gnd b1r a_911_724# Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=160 ps=56
M1099 vdd xcla_xg0_nint xcla_g0 vdd CMOSP w=100 l=2
+  ad=0 pd=0 as=1100 ps=222
M1100 a0r xra0_xs_xb gnd Gnd CMOSN w=40 l=2
+  ad=660 pd=164 as=0 ps=0
M1101 xcla_xt33_nint xcla_p3 vdd vdd CMOSP w=25 l=2
+  ad=0 pd=0 as=0 ps=0
M1102 xra3_qm xra3_xm_xb vdd vdd CMOSP w=100 l=2
+  ad=2200 pd=466 as=0 ps=0
M1103 vdd xra3_xs_x xra3_xs_xb vdd CMOSP w=100 l=2
+  ad=0 pd=0 as=1100 ps=222
M1104 gnd clk clkb Gnd CMOSN w=40 l=2
+  ad=0 pd=0 as=4400 ps=1020
M1105 xra3_xs_xb xra3_xs_x gnd Gnd CMOSN w=40 l=2
+  ad=440 pd=102 as=0 ps=0
M1106 a_281_1429# xcla_t21 a_271_1429# vdd CMOSP w=100 l=2
+  ad=0 pd=0 as=800 ps=216
M1107 xra0_qm clkb xra0_xm_x vdd CMOSP w=50 l=2
+  ad=0 pd=0 as=1100 ps=244
M1108 vdd clk clkb vdd CMOSP w=100 l=2
+  ad=0 pd=0 as=0 ps=0
M1109 xra1_qm clkb xra1_xm_x vdd CMOSP w=50 l=2
+  ad=0 pd=0 as=1100 ps=244
M1110 xrb1_qm clk xrb1_xs_x Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=440 ps=124
M1111 xrb2_qm clk xrb2_xs_x Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=440 ps=124
M1112 vdd xrci_xs_x xrci_xs_xb vdd CMOSP w=100 l=2
+  ad=0 pd=0 as=1100 ps=222
M1113 xcla_t30 xcla_xt30_nint gnd Gnd CMOSN w=40 l=2
+  ad=440 pd=102 as=0 ps=0
M1114 b0r xrb0_xs_xb vdd vdd CMOSP w=100 l=2
+  ad=0 pd=0 as=0 ps=0
M1115 vdd b0r xcla_xg0_nint vdd CMOSP w=25 l=2
+  ad=0 pd=0 as=550 ps=144
M1116 xcla_xp2_bb b2r vdd vdd CMOSP w=50 l=2
+  ad=1650 pd=344 as=0 ps=0
M1117 vdd xcla_p2 xcla_xt32_nint vdd CMOSP w=25 l=2
+  ad=0 pd=0 as=1100 ps=288
M1118 cout xrc4_xs_xb vdd vdd CMOSP w=100 l=2
+  ad=0 pd=0 as=0 ps=0
M1119 xra2_qm clkb xra2_xm_x vdd CMOSP w=50 l=2
+  ad=0 pd=0 as=1100 ps=244
M1120 xrb3_qm clk xrb3_xs_x Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=440 ps=124
M1121 a1_in clkb xra1_xm_x Gnd CMOSN w=20 l=2
+  ad=220 pd=62 as=440 ps=124
M1122 vdd xrs1_xs_x xrs1_xs_xb vdd CMOSP w=100 l=2
+  ad=0 pd=0 as=1100 ps=222
M1123 cout xrc4_xs_xb gnd Gnd CMOSN w=40 l=2
+  ad=660 pd=164 as=0 ps=0
M1124 clkb clk gnd Gnd CMOSN w=40 l=2
+  ad=0 pd=0 as=0 ps=0
M1125 cir xcla_xs0_ab s0 Gnd CMOSN w=20 l=2
+  ad=880 pd=226 as=0 ps=0
M1126 s2 clk xrs2_xm_x vdd CMOSP w=50 l=2
+  ad=0 pd=0 as=0 ps=0
M1127 xcla_xc1_nint xcla_g0 gnd Gnd CMOSN w=10 l=2
+  ad=220 pd=84 as=0 ps=0
M1128 xra2_xm_xb xra2_xm_x gnd Gnd CMOSN w=40 l=2
+  ad=440 pd=102 as=0 ps=0
M1129 a_601_1149# xcla_p2 a_591_1149# Gnd CMOSN w=30 l=2
+  ad=240 pd=76 as=240 ps=76
M1130 b1r xrb1_xs_xb vdd vdd CMOSP w=100 l=2
+  ad=0 pd=0 as=0 ps=0
M1131 xcla_xp2_ab a2r gnd Gnd CMOSN w=20 l=2
+  ad=220 pd=62 as=0 ps=0
M1132 b2r xrb2_xs_xb vdd vdd CMOSP w=100 l=2
+  ad=0 pd=0 as=0 ps=0
M1133 vdd xcla_xt20_nint xcla_t20 vdd CMOSP w=100 l=2
+  ad=0 pd=0 as=1100 ps=222
M1134 xrs2_qm xrs2_xm_xb gnd Gnd CMOSN w=40 l=2
+  ad=0 pd=0 as=0 ps=0
M1135 vdd clk clkb vdd CMOSP w=100 l=2
+  ad=0 pd=0 as=0 ps=0
M1136 xra3_qm clkb xra3_xm_x vdd CMOSP w=50 l=2
+  ad=0 pd=0 as=1100 ps=244
M1137 xrci_qm clk xrci_xs_x Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=440 ps=124
M1138 xrc4_qm clkb xrc4_xm_x vdd CMOSP w=50 l=2
+  ad=0 pd=0 as=1100 ps=244
M1139 xrs1_xs_xb xrs1_xs_x gnd Gnd CMOSN w=40 l=2
+  ad=440 pd=102 as=0 ps=0
M1140 vdd xcla_xt32_nint xcla_t32 vdd CMOSP w=100 l=2
+  ad=0 pd=0 as=1100 ps=222
M1141 sum0 clkb xrs0_xs_x Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1142 xcla_xc2_nint xcla_g1 gnd Gnd CMOSN w=10 l=2
+  ad=330 pd=126 as=0 ps=0
M1143 b3r xrb3_xs_xb vdd vdd CMOSP w=100 l=2
+  ad=0 pd=0 as=0 ps=0
M1144 a_751_1149# xcla_p3 xcla_xt32_nint Gnd CMOSN w=40 l=2
+  ad=0 pd=0 as=440 ps=102
M1145 xra3_qm xra3_xm_xb gnd Gnd CMOSN w=40 l=2
+  ad=0 pd=0 as=0 ps=0
M1146 xcla_xs3_ab xcla_p3 gnd Gnd CMOSN w=10 l=2
+  ad=110 pd=42 as=0 ps=0
M1147 vdd xra0_xm_x xra0_xm_xb vdd CMOSP w=100 l=2
+  ad=0 pd=0 as=1100 ps=222
M1148 vdd xra1_xm_x xra1_xm_xb vdd CMOSP w=100 l=2
+  ad=0 pd=0 as=1100 ps=222
M1149 xcla_t21 xcla_xt21_nint gnd Gnd CMOSN w=40 l=2
+  ad=440 pd=102 as=0 ps=0
M1150 xcla_xp1_bb b1r gnd Gnd CMOSN w=20 l=2
+  ad=660 pd=164 as=0 ps=0
M1151 xcla_c2 xcla_xc2_nint vdd vdd CMOSP w=50 l=2
+  ad=0 pd=0 as=0 ps=0
M1152 vdd b3r xcla_xg3_nint vdd CMOSP w=25 l=2
+  ad=0 pd=0 as=0 ps=0
M1153 gnd xcla_t33 xcla_xc4_nint Gnd CMOSN w=10 l=2
+  ad=0 pd=0 as=0 ps=0
M1154 cir xrci_xs_xb vdd vdd CMOSP w=100 l=2
+  ad=2200 pd=466 as=0 ps=0
M1155 vdd xcla_p1 xcla_xs1_ab vdd CMOSP w=25 l=2
+  ad=0 pd=0 as=275 ps=72
M1156 a1r clkb xra1_xs_x Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=440 ps=124
M1157 xcla_xs3_bb xcla_c3 gnd Gnd CMOSN w=10 l=2
+  ad=0 pd=0 as=0 ps=0
M1158 a_91_1149# xcla_p1 a_81_1149# Gnd CMOSN w=40 l=2
+  ad=0 pd=0 as=320 ps=96
M1159 vdd xra2_xm_x xra2_xm_xb vdd CMOSP w=100 l=2
+  ad=0 pd=0 as=1100 ps=222
M1160 xrb0_xm_xb xrb0_xm_x gnd Gnd CMOSN w=40 l=2
+  ad=440 pd=102 as=0 ps=0
M1161 xcla_t11 xcla_xt11_nint gnd Gnd CMOSN w=40 l=2
+  ad=440 pd=102 as=0 ps=0
M1162 gnd b2r a_1031_724# Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=160 ps=56
M1163 xcla_xp3_bb b3r gnd Gnd CMOSN w=20 l=2
+  ad=660 pd=164 as=0 ps=0
M1164 xcla_c1 xcla_p1 s1 vdd CMOSP w=50 l=2
+  ad=1100 pd=244 as=1650 ps=366
M1165 vdd xrs3_xs_x xrs3_xs_xb vdd CMOSP w=100 l=2
+  ad=0 pd=0 as=1100 ps=222
M1166 c4 clk xrc4_xm_x vdd CMOSP w=50 l=2
+  ad=1100 pd=244 as=0 ps=0
M1167 xrs2_qm xrs2_xm_xb vdd vdd CMOSP w=100 l=2
+  ad=0 pd=0 as=0 ps=0
M1168 b0_in clkb xrb0_xm_x Gnd CMOSN w=20 l=2
+  ad=220 pd=62 as=0 ps=0
M1169 gnd xcla_g0 a_2061_724# Gnd CMOSN w=30 l=2
+  ad=0 pd=0 as=240 ps=76
M1170 vdd xcla_p0 xcla_xt11_nint vdd CMOSP w=25 l=2
+  ad=0 pd=0 as=0 ps=0
M1171 a_1181_1404# xcla_t33 vdd vdd CMOSP w=125 l=2
+  ad=0 pd=0 as=0 ps=0
M1172 vdd xra3_xm_x xra3_xm_xb vdd CMOSP w=100 l=2
+  ad=0 pd=0 as=1100 ps=222
M1173 a0_in clkb xra0_xm_x Gnd CMOSN w=20 l=2
+  ad=220 pd=62 as=0 ps=0
M1174 xrb1_xm_xb xrb1_xm_x gnd Gnd CMOSN w=40 l=2
+  ad=440 pd=102 as=0 ps=0
M1175 xcla_xp1_bb a1r xcla_p1 Gnd CMOSN w=40 l=2
+  ad=0 pd=0 as=880 ps=204
M1176 xrc4_qm clk xrc4_xs_x Gnd CMOSN w=20 l=2
+  ad=880 pd=226 as=440 ps=124
M1177 gnd xcla_t00 xcla_xc1_nint Gnd CMOSN w=10 l=2
+  ad=0 pd=0 as=0 ps=0
M1178 gnd xcla_g1 a_601_1149# Gnd CMOSN w=30 l=2
+  ad=0 pd=0 as=0 ps=0
M1179 xrs3_xs_xb xrs3_xs_x gnd Gnd CMOSN w=40 l=2
+  ad=440 pd=102 as=0 ps=0
M1180 sum2 clkb xrs2_xs_x Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1181 sum1 clk xrs1_xs_x vdd CMOSP w=50 l=2
+  ad=1650 pd=344 as=1100 ps=244
M1182 a_981_1149# xcla_p0 a_971_1149# Gnd CMOSN w=50 l=2
+  ad=0 pd=0 as=400 ps=116
M1183 xrb3_xm_xb xrb3_xm_x gnd Gnd CMOSN w=40 l=2
+  ad=440 pd=102 as=0 ps=0
M1184 xrb2_xm_xb xrb2_xm_x gnd Gnd CMOSN w=40 l=2
+  ad=440 pd=102 as=0 ps=0
M1185 gnd xcla_t10 xcla_xc2_nint Gnd CMOSN w=10 l=2
+  ad=0 pd=0 as=0 ps=0
M1186 xcla_xp3_bb a3r xcla_p3 Gnd CMOSN w=40 l=2
+  ad=0 pd=0 as=880 ps=204
M1187 xcla_xg1_nint a1r vdd vdd CMOSP w=25 l=2
+  ad=550 pd=144 as=0 ps=0
M1188 xcla_xc3_nint xcla_g2 gnd Gnd CMOSN w=10 l=2
+  ad=440 pd=168 as=0 ps=0
M1189 b0r xrb0_xs_xb gnd Gnd CMOSN w=40 l=2
+  ad=1100 pd=266 as=0 ps=0
M1190 gnd clk clkb Gnd CMOSN w=40 l=2
+  ad=0 pd=0 as=0 ps=0
M1191 b1r xcla_xp1_ab xcla_p1 Gnd CMOSN w=40 l=2
+  ad=1100 pd=266 as=0 ps=0
M1192 xcla_c1 xcla_xc1_nint vdd vdd CMOSP w=50 l=2
+  ad=0 pd=0 as=0 ps=0
M1193 xcla_xs2_bb xcla_c2 vdd vdd CMOSP w=25 l=2
+  ad=825 pd=194 as=0 ps=0
M1194 xrci_xm_xb xrci_xm_x gnd Gnd CMOSN w=40 l=2
+  ad=440 pd=102 as=0 ps=0
M1195 vdd xcla_p0 xcla_xt22_nint vdd CMOSP w=25 l=2
+  ad=0 pd=0 as=0 ps=0
M1196 xcla_xp1_bb b1r vdd vdd CMOSP w=50 l=2
+  ad=1650 pd=344 as=0 ps=0
M1197 xcla_xt31_nint xcla_p3 vdd vdd CMOSP w=25 l=2
+  ad=825 pd=216 as=0 ps=0
M1198 xrc4_qm xrc4_xm_xb vdd vdd CMOSP w=100 l=2
+  ad=0 pd=0 as=0 ps=0
M1199 b1r xrb1_xs_xb gnd Gnd CMOSN w=40 l=2
+  ad=0 pd=0 as=0 ps=0
M1200 b2r xrb2_xs_xb gnd Gnd CMOSN w=40 l=2
+  ad=1100 pd=266 as=0 ps=0
M1201 b3r xcla_xp3_ab xcla_p3 Gnd CMOSN w=40 l=2
+  ad=1100 pd=266 as=0 ps=0
M1202 vdd xrs1_xm_x xrs1_xm_xb vdd CMOSP w=100 l=2
+  ad=0 pd=0 as=1100 ps=222
M1203 a0r clkb xra0_xs_x Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=440 ps=124
M1204 xrs1_qm clkb xrs1_xs_x vdd CMOSP w=50 l=2
+  ad=2200 pd=466 as=0 ps=0
M1205 gnd xcla_t31 xcla_xc4_nint Gnd CMOSN w=10 l=2
+  ad=0 pd=0 as=0 ps=0
M1206 gnd clk clkb Gnd CMOSN w=40 l=2
+  ad=0 pd=0 as=0 ps=0
M1207 a_1931_724# xcla_p2 xcla_xt20_nint Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=220 ps=62
M1208 vdd a3r xcla_xp3_ab vdd CMOSP w=50 l=2
+  ad=0 pd=0 as=550 ps=122
M1209 a3r xra3_xs_xb gnd Gnd CMOSN w=40 l=2
+  ad=0 pd=0 as=0 ps=0
M1210 xra2_qm clk xra2_xs_x Gnd CMOSN w=20 l=2
+  ad=880 pd=226 as=0 ps=0
M1211 gnd b0r xcla_xp0_bb Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=660 ps=164
M1212 b3r xrb3_xs_xb gnd Gnd CMOSN w=40 l=2
+  ad=0 pd=0 as=0 ps=0
M1213 a_271_1429# xcla_t22 vdd vdd CMOSP w=100 l=2
+  ad=0 pd=0 as=0 ps=0
M1214 s2 clkb xrs2_xm_x Gnd CMOSN w=20 l=2
+  ad=660 pd=186 as=440 ps=124
M1215 xra1_xm_xb xra1_xm_x gnd Gnd CMOSN w=40 l=2
+  ad=440 pd=102 as=0 ps=0
M1216 sum3 clk xrs3_xs_x vdd CMOSP w=50 l=2
+  ad=1650 pd=344 as=1100 ps=244
M1217 xrs1_xm_xb xrs1_xm_x gnd Gnd CMOSN w=40 l=2
+  ad=440 pd=102 as=0 ps=0
M1218 vdd xcla_xt31_nint xcla_t31 vdd CMOSP w=100 l=2
+  ad=0 pd=0 as=1100 ps=222
M1219 xrs0_qm clk xrs0_xm_x Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=440 ps=124
M1220 xcla_c1 xcla_xc1_nint gnd Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1221 xcla_xs3_bb xcla_xs3_ab s3 vdd CMOSP w=50 l=2
+  ad=0 pd=0 as=1650 ps=366
M1222 xcla_xt00_nint xcla_p0 vdd vdd CMOSP w=25 l=2
+  ad=0 pd=0 as=0 ps=0
M1223 a_1621_724# xcla_p1 xcla_xt11_nint Gnd CMOSN w=30 l=2
+  ad=0 pd=0 as=330 ps=82
M1224 xcla_xp0_bb b0r vdd vdd CMOSP w=50 l=2
+  ad=0 pd=0 as=0 ps=0
M1225 vdd xcla_p1 xcla_xt21_nint vdd CMOSP w=25 l=2
+  ad=0 pd=0 as=825 ps=216
M1226 gnd clk clkb Gnd CMOSN w=40 l=2
+  ad=0 pd=0 as=0 ps=0
M1227 gnd xcla_t11 xcla_xc2_nint Gnd CMOSN w=10 l=2
+  ad=0 pd=0 as=0 ps=0
M1228 gnd b3r a_1151_724# Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=160 ps=56
M1229 xra2_qm xra2_xm_xb gnd Gnd CMOSN w=40 l=2
+  ad=0 pd=0 as=0 ps=0
M1230 b0r clkb xrb0_xs_x Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1231 a_911_724# a1r xcla_xg1_nint Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=220 ps=62
M1232 xcla_t33 xcla_xt33_nint gnd Gnd CMOSN w=40 l=2
+  ad=440 pd=102 as=0 ps=0
M1233 a_591_1149# xcla_p3 xcla_xt31_nint Gnd CMOSN w=30 l=2
+  ad=0 pd=0 as=330 ps=82
M1234 vdd xcla_p1 xcla_xt32_nint vdd CMOSP w=25 l=2
+  ad=0 pd=0 as=0 ps=0
M1235 cir xcla_p0 s0 vdd CMOSP w=50 l=2
+  ad=0 pd=0 as=0 ps=0
M1236 vdd xcla_g2 xcla_xt30_nint vdd CMOSP w=25 l=2
+  ad=0 pd=0 as=550 ps=144
M1237 vdd xrs3_xm_x xrs3_xm_xb vdd CMOSP w=100 l=2
+  ad=0 pd=0 as=1100 ps=222
M1238 xrs3_qm clkb xrs3_xs_x vdd CMOSP w=50 l=2
+  ad=2200 pd=466 as=0 ps=0
M1239 cout clkb xrc4_xs_x Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1240 sum1 xrs1_xs_xb vdd vdd CMOSP w=100 l=2
+  ad=0 pd=0 as=0 ps=0
M1241 cir clk xrci_xs_x vdd CMOSP w=50 l=2
+  ad=0 pd=0 as=1100 ps=244
M1242 b2r clkb xrb2_xs_x Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1243 b1r clkb xrb1_xs_x Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1244 xra3_qm clk xra3_xm_x Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=440 ps=124
M1245 xcla_xc1_nint xcla_g0 a_1381_1054# vdd CMOSP w=50 l=2
+  ad=550 pd=122 as=400 ps=116
M1246 xcla_xp3_bb xcla_xp3_ab xcla_p3 vdd CMOSP w=100 l=2
+  ad=0 pd=0 as=2200 ps=444
M1247 xrb0_qm clkb xrb0_xs_x vdd CMOSP w=50 l=2
+  ad=2200 pd=466 as=0 ps=0
M1248 c4 clkb xrc4_xm_x Gnd CMOSN w=20 l=2
+  ad=440 pd=124 as=440 ps=124
M1249 gnd xcla_t22 xcla_xc3_nint Gnd CMOSN w=10 l=2
+  ad=0 pd=0 as=0 ps=0
M1250 xrs3_xm_xb xrs3_xm_x gnd Gnd CMOSN w=40 l=2
+  ad=440 pd=102 as=0 ps=0
M1251 xrs2_qm clk xrs2_xm_x Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1252 xrc4_qm xrc4_xm_xb gnd Gnd CMOSN w=40 l=2
+  ad=0 pd=0 as=0 ps=0
M1253 s0 clkb xrs0_xm_x Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1254 b3r clkb xrb3_xs_x Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1255 b0r xcla_xp0_ab xcla_p0 Gnd CMOSN w=40 l=2
+  ad=0 pd=0 as=880 ps=204
M1256 xrs1_qm clkb xrs1_xm_x vdd CMOSP w=50 l=2
+  ad=0 pd=0 as=1100 ps=244
M1257 xcla_xc2_nint xcla_g1 a_1781_1029# vdd CMOSP w=75 l=2
+  ad=825 pd=172 as=600 ps=166
M1258 xra3_qm clkb xra3_xs_x vdd CMOSP w=50 l=2
+  ad=0 pd=0 as=1100 ps=244
M1259 a_1501_724# xcla_p1 xcla_xt10_nint Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=220 ps=62
M1260 xra0_xm_xb xra0_xm_x gnd Gnd CMOSN w=40 l=2
+  ad=440 pd=102 as=0 ps=0
M1261 xrb1_qm clkb xrb1_xs_x vdd CMOSP w=50 l=2
+  ad=2200 pd=466 as=0 ps=0
M1262 b0r a0r xcla_p0 vdd CMOSP w=100 l=2
+  ad=0 pd=0 as=0 ps=0
M1263 gnd xcla_g0 a_771_1149# Gnd CMOSN w=40 l=2
+  ad=0 pd=0 as=320 ps=96
M1264 xrb2_qm clkb xrb2_xs_x vdd CMOSP w=50 l=2
+  ad=2200 pd=466 as=0 ps=0
M1265 a_81_1149# xcla_p2 xcla_xt22_nint Gnd CMOSN w=40 l=2
+  ad=0 pd=0 as=440 ps=102
M1266 xcla_xp0_ab a0r gnd Gnd CMOSN w=20 l=2
+  ad=220 pd=62 as=0 ps=0
M1267 xrb0_qm clkb xrb0_xm_x vdd CMOSP w=50 l=2
+  ad=0 pd=0 as=0 ps=0
M1268 c4 xcla_xc4_nint gnd Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1269 xcla_c2 xcla_xc2_nint gnd Gnd CMOSN w=20 l=2
+  ad=440 pd=124 as=0 ps=0
M1270 xcla_xg0_nint a0r a_781_724# Gnd CMOSN w=20 l=2
+  ad=220 pd=62 as=160 ps=56
M1271 xcla_xs2_ab xcla_p2 gnd Gnd CMOSN w=10 l=2
+  ad=110 pd=42 as=0 ps=0
M1272 xcla_xs1_bb xcla_c1 vdd vdd CMOSP w=25 l=2
+  ad=825 pd=194 as=0 ps=0
M1273 xrb3_qm clkb xrb3_xs_x vdd CMOSP w=50 l=2
+  ad=2200 pd=466 as=0 ps=0
M1274 xcla_c3 xcla_xs3_ab s3 Gnd CMOSN w=20 l=2
+  ad=440 pd=124 as=0 ps=0
M1275 sum3 xrs3_xs_xb vdd vdd CMOSP w=100 l=2
+  ad=0 pd=0 as=0 ps=0
M1276 xrb2_qm clkb xrb2_xm_x vdd CMOSP w=50 l=2
+  ad=0 pd=0 as=0 ps=0
M1277 xrb1_qm clkb xrb1_xm_x vdd CMOSP w=50 l=2
+  ad=0 pd=0 as=0 ps=0
M1278 vdd xrs0_xs_x xrs0_xs_xb vdd CMOSP w=100 l=2
+  ad=0 pd=0 as=1100 ps=222
M1279 vdd clk clkb vdd CMOSP w=100 l=2
+  ad=0 pd=0 as=0 ps=0
M1280 s1 clk xrs1_xm_x vdd CMOSP w=50 l=2
+  ad=0 pd=0 as=0 ps=0
M1281 vdd xrb0_xm_x xrb0_xm_xb vdd CMOSP w=100 l=2
+  ad=0 pd=0 as=1100 ps=222
M1282 xcla_t10 xcla_xt10_nint gnd Gnd CMOSN w=40 l=2
+  ad=440 pd=102 as=0 ps=0
M1283 xcla_xs2_bb xcla_c2 gnd Gnd CMOSN w=10 l=2
+  ad=330 pd=104 as=0 ps=0
M1284 vdd xcla_xg3_nint xcla_g3 vdd CMOSP w=100 l=2
+  ad=0 pd=0 as=1100 ps=222
M1285 xrci_qm clkb xrci_xs_x vdd CMOSP w=50 l=2
+  ad=2200 pd=466 as=0 ps=0
M1286 xcla_xg2_nint a2r vdd vdd CMOSP w=25 l=2
+  ad=550 pd=144 as=0 ps=0
M1287 vdd a0r xcla_xp0_ab vdd CMOSP w=50 l=2
+  ad=0 pd=0 as=550 ps=122
M1288 vdd xcla_xg1_nint xcla_g1 vdd CMOSP w=100 l=2
+  ad=0 pd=0 as=1100 ps=222
M1289 vdd xcla_p2 xcla_xt33_nint vdd CMOSP w=25 l=2
+  ad=0 pd=0 as=0 ps=0
M1290 vdd a2r xcla_xp2_ab vdd CMOSP w=50 l=2
+  ad=0 pd=0 as=550 ps=122
M1291 a_971_1149# xcla_p1 a_961_1149# Gnd CMOSN w=50 l=2
+  ad=0 pd=0 as=400 ps=116
M1292 xcla_xt32_nint xcla_p3 vdd vdd CMOSP w=25 l=2
+  ad=0 pd=0 as=0 ps=0
M1293 a_1031_724# a2r xcla_xg2_nint Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=220 ps=62
M1294 gnd clk clkb Gnd CMOSN w=40 l=2
+  ad=0 pd=0 as=0 ps=0
M1295 xrs1_qm clk xrs1_xs_x Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=440 ps=124
M1296 xrs3_qm clkb xrs3_xm_x vdd CMOSP w=50 l=2
+  ad=0 pd=0 as=1100 ps=244
M1297 xrs0_xs_xb xrs0_xs_x gnd Gnd CMOSN w=40 l=2
+  ad=440 pd=102 as=0 ps=0
M1298 a_2061_724# xcla_p1 a_2051_724# Gnd CMOSN w=30 l=2
+  ad=0 pd=0 as=240 ps=76
M1299 sum1 xrs1_xs_xb gnd Gnd CMOSN w=40 l=2
+  ad=660 pd=164 as=0 ps=0
M1300 xrb3_qm clkb xrb3_xm_x vdd CMOSP w=50 l=2
+  ad=0 pd=0 as=0 ps=0
M1301 xra1_qm clk xra1_xs_x Gnd CMOSN w=20 l=2
+  ad=880 pd=226 as=0 ps=0
M1302 xcla_g0 xcla_xg0_nint gnd Gnd CMOSN w=40 l=2
+  ad=440 pd=102 as=0 ps=0
M1303 vdd xrb1_xm_x xrb1_xm_xb vdd CMOSP w=100 l=2
+  ad=0 pd=0 as=1100 ps=222
M1304 gnd cir a_1271_724# Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=160 ps=56
M1305 a0_in clk xra0_xm_x vdd CMOSP w=50 l=2
+  ad=550 pd=122 as=0 ps=0
M1306 a1_in clk xra1_xm_x vdd CMOSP w=50 l=2
+  ad=550 pd=122 as=0 ps=0
M1307 b3r a3r xcla_p3 vdd CMOSP w=100 l=2
+  ad=0 pd=0 as=0 ps=0
M1308 xra2_xs_xb xra2_xs_x gnd Gnd CMOSN w=40 l=2
+  ad=440 pd=102 as=0 ps=0
M1309 vdd b1r xcla_xg1_nint vdd CMOSP w=25 l=2
+  ad=0 pd=0 as=0 ps=0
M1310 gnd xcla_t20 xcla_xc3_nint Gnd CMOSN w=10 l=2
+  ad=0 pd=0 as=0 ps=0
M1311 a0r xra0_xs_xb vdd vdd CMOSP w=100 l=2
+  ad=1650 pd=344 as=0 ps=0
M1312 a1r xra1_xs_xb vdd vdd CMOSP w=100 l=2
+  ad=1650 pd=344 as=0 ps=0
M1313 vdd xcla_xt30_nint xcla_t30 vdd CMOSP w=100 l=2
+  ad=0 pd=0 as=1100 ps=222
M1314 xrci_qm clkb xrci_xm_x vdd CMOSP w=50 l=2
+  ad=0 pd=0 as=0 ps=0
M1315 gnd clk clkb Gnd CMOSN w=40 l=2
+  ad=0 pd=0 as=0 ps=0
M1316 vdd xrb3_xm_x xrb3_xm_xb vdd CMOSP w=100 l=2
+  ad=0 pd=0 as=1100 ps=222
M1317 vdd xrb2_xm_x xrb2_xm_xb vdd CMOSP w=100 l=2
+  ad=0 pd=0 as=1100 ps=222
M1318 a2_in clk xra2_xm_x vdd CMOSP w=50 l=2
+  ad=550 pd=122 as=0 ps=0
M1319 xcla_g2 xcla_xg2_nint gnd Gnd CMOSN w=40 l=2
+  ad=440 pd=102 as=0 ps=0
M1320 xra1_qm xra1_xm_xb gnd Gnd CMOSN w=40 l=2
+  ad=0 pd=0 as=0 ps=0
M1321 xcla_xs2_bb xcla_xs2_ab s2 vdd CMOSP w=50 l=2
+  ad=0 pd=0 as=0 ps=0
M1322 vdd xcla_p2 xcla_xt31_nint vdd CMOSP w=25 l=2
+  ad=0 pd=0 as=0 ps=0
M1323 a2r xra2_xs_xb vdd vdd CMOSP w=100 l=2
+  ad=1650 pd=344 as=0 ps=0
M1324 vdd xrs2_xs_x xrs2_xs_xb vdd CMOSP w=100 l=2
+  ad=0 pd=0 as=1100 ps=222
M1325 xrs1_qm xrs1_xm_xb vdd vdd CMOSP w=100 l=2
+  ad=0 pd=0 as=0 ps=0
M1326 s3 clk xrs3_xm_x vdd CMOSP w=50 l=2
+  ad=0 pd=0 as=0 ps=0
M1327 b1_in clkb xrb1_xm_x Gnd CMOSN w=20 l=2
+  ad=220 pd=62 as=0 ps=0
M1328 vdd xrci_xm_x xrci_xm_xb vdd CMOSP w=100 l=2
+  ad=0 pd=0 as=1100 ps=222
M1329 a3_in clk xra3_xm_x vdd CMOSP w=50 l=2
+  ad=550 pd=122 as=0 ps=0
M1330 xcla_xp2_bb xcla_xp2_ab xcla_p2 vdd CMOSP w=100 l=2
+  ad=0 pd=0 as=2200 ps=444
M1331 vdd clk clkb vdd CMOSP w=100 l=2
+  ad=0 pd=0 as=0 ps=0
M1332 gnd clk clkb Gnd CMOSN w=40 l=2
+  ad=0 pd=0 as=0 ps=0
M1333 c4 xcla_xc4_nint vdd vdd CMOSP w=50 l=2
+  ad=0 pd=0 as=0 ps=0
M1334 xcla_xc4_nint xcla_g3 a_1211_1404# vdd CMOSP w=125 l=2
+  ad=1375 pd=272 as=1000 ps=266
M1335 xrs3_qm clk xrs3_xs_x Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1336 xrs2_xs_xb xrs2_xs_x gnd Gnd CMOSN w=40 l=2
+  ad=440 pd=102 as=0 ps=0
M1337 xrb0_qm xrb0_xm_xb vdd vdd CMOSP w=100 l=2
+  ad=0 pd=0 as=0 ps=0
M1338 xcla_xc3_nint xcla_g2 a_291_1429# vdd CMOSP w=100 l=2
+  ad=1100 pd=222 as=0 ps=0
M1339 xra2_qm clk xra2_xm_x Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1340 sum3 xrs3_xs_xb gnd Gnd CMOSN w=40 l=2
+  ad=0 pd=0 as=0 ps=0
M1341 a0r clk xra0_xs_x vdd CMOSP w=50 l=2
+  ad=0 pd=0 as=0 ps=0
M1342 a1r clk xra1_xs_x vdd CMOSP w=50 l=2
+  ad=0 pd=0 as=0 ps=0
M1343 b2_in clkb xrb2_xm_x Gnd CMOSN w=20 l=2
+  ad=220 pd=62 as=0 ps=0
M1344 vdd xcla_xt21_nint xcla_t21 vdd CMOSP w=100 l=2
+  ad=0 pd=0 as=1100 ps=222
M1345 b3_in clkb xrb3_xm_x Gnd CMOSN w=20 l=2
+  ad=220 pd=62 as=0 ps=0
M1346 a3r clk xra3_xs_x vdd CMOSP w=50 l=2
+  ad=0 pd=0 as=0 ps=0
M1347 sum0 clk xrs0_xs_x vdd CMOSP w=50 l=2
+  ad=1650 pd=344 as=1100 ps=244
M1348 xcla_xs0_ab xcla_p0 vdd vdd CMOSP w=25 l=2
+  ad=275 pd=72 as=0 ps=0
M1349 xrb1_qm xrb1_xm_xb vdd vdd CMOSP w=100 l=2
+  ad=0 pd=0 as=0 ps=0
M1350 xcla_xp1_ab a1r gnd Gnd CMOSN w=20 l=2
+  ad=220 pd=62 as=0 ps=0
M1351 xcla_t22 xcla_xt22_nint gnd Gnd CMOSN w=40 l=2
+  ad=440 pd=102 as=0 ps=0
M1352 vdd xcla_g0 xcla_xt21_nint vdd CMOSP w=25 l=2
+  ad=0 pd=0 as=0 ps=0
M1353 a2r clk xra2_xs_x vdd CMOSP w=50 l=2
+  ad=0 pd=0 as=0 ps=0
M1354 xra0_qm clk xra0_xs_x Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1355 cin_in clkb xrci_xm_x Gnd CMOSN w=20 l=2
+  ad=220 pd=62 as=0 ps=0
M1356 a_1381_1054# xcla_t00 vdd vdd CMOSP w=50 l=2
+  ad=0 pd=0 as=0 ps=0
M1357 xcla_xs2_bb xcla_p2 s2 Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1358 xcla_xs1_ab xcla_p1 gnd Gnd CMOSN w=10 l=2
+  ad=110 pd=42 as=0 ps=0
M1359 xcla_xs0_bb cir vdd vdd CMOSP w=25 l=2
+  ad=0 pd=0 as=0 ps=0
M1360 xrb2_qm xrb2_xm_xb vdd vdd CMOSP w=100 l=2
+  ad=0 pd=0 as=0 ps=0
M1361 xcla_xp3_ab a3r gnd Gnd CMOSN w=20 l=2
+  ad=220 pd=62 as=0 ps=0
M1362 vdd cir xcla_xt33_nint vdd CMOSP w=25 l=2
+  ad=0 pd=0 as=0 ps=0
M1363 xrb3_qm xrb3_xm_xb vdd vdd CMOSP w=100 l=2
+  ad=0 pd=0 as=0 ps=0
M1364 vdd xcla_g0 xcla_xt32_nint vdd CMOSP w=25 l=2
+  ad=0 pd=0 as=0 ps=0
M1365 xrs3_qm xrs3_xm_xb vdd vdd CMOSP w=100 l=2
+  ad=0 pd=0 as=0 ps=0
M1366 a_1151_724# a3r xcla_xg3_nint Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=220 ps=62
M1367 vdd xrs0_xm_x xrs0_xm_xb vdd CMOSP w=100 l=2
+  ad=0 pd=0 as=1100 ps=222
M1368 a_1781_1029# xcla_t10 a_1771_1029# vdd CMOSP w=75 l=2
+  ad=0 pd=0 as=0 ps=0
M1369 xrs0_qm clkb xrs0_xs_x vdd CMOSP w=50 l=2
+  ad=0 pd=0 as=0 ps=0
M1370 xra0_qm xra0_xm_xb gnd Gnd CMOSN w=40 l=2
+  ad=0 pd=0 as=0 ps=0
M1371 xcla_xs1_bb xcla_c1 gnd Gnd CMOSN w=10 l=2
+  ad=330 pd=104 as=0 ps=0
M1372 xcla_xt20_nint xcla_p2 vdd vdd CMOSP w=25 l=2
+  ad=0 pd=0 as=0 ps=0
M1373 xrci_qm xrci_xm_xb vdd vdd CMOSP w=100 l=2
+  ad=0 pd=0 as=0 ps=0
M1374 xcla_g1 xcla_xg1_nint gnd Gnd CMOSN w=40 l=2
+  ad=440 pd=102 as=0 ps=0
M1375 a_771_1149# xcla_p1 a_761_1149# Gnd CMOSN w=40 l=2
+  ad=0 pd=0 as=0 ps=0
M1376 vdd a1r xcla_xp1_ab vdd CMOSP w=50 l=2
+  ad=0 pd=0 as=550 ps=122
M1377 xcla_c3 xcla_xc3_nint gnd Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1378 vdd xra0_xs_x xra0_xs_xb vdd CMOSP w=100 l=2
+  ad=0 pd=0 as=1100 ps=222
M1379 gnd cir a_101_1149# Gnd CMOSN w=40 l=2
+  ad=0 pd=0 as=0 ps=0
M1380 vdd xra1_xs_x xra1_xs_xb vdd CMOSP w=100 l=2
+  ad=0 pd=0 as=1100 ps=222
M1381 xrc4_qm clk xrc4_xm_x Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1382 xcla_xp2_bb b2r gnd Gnd CMOSN w=20 l=2
+  ad=660 pd=164 as=0 ps=0
M1383 sum2 clk xrs2_xs_x vdd CMOSP w=50 l=2
+  ad=0 pd=0 as=1100 ps=244
M1384 s1 clkb xrs1_xm_x Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1385 cir xrci_xs_xb gnd Gnd CMOSN w=40 l=2
+  ad=0 pd=0 as=0 ps=0
M1386 xrs0_xm_xb xrs0_xm_x gnd Gnd CMOSN w=40 l=2
+  ad=440 pd=102 as=0 ps=0
M1387 vdd clk clkb vdd CMOSP w=100 l=2
+  ad=0 pd=0 as=0 ps=0
M1388 xrs1_qm xrs1_xm_xb gnd Gnd CMOSN w=40 l=2
+  ad=0 pd=0 as=0 ps=0
M1389 b2r a2r xcla_p2 vdd CMOSP w=100 l=2
+  ad=0 pd=0 as=0 ps=0
M1390 xcla_t20 xcla_xt20_nint gnd Gnd CMOSN w=40 l=2
+  ad=440 pd=102 as=0 ps=0
M1391 gnd xcla_g2 a_471_1149# Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1392 vdd xra2_xs_x xra2_xs_xb vdd CMOSP w=100 l=2
+  ad=0 pd=0 as=1100 ps=222
M1393 xcla_t32 xcla_xt32_nint gnd Gnd CMOSN w=40 l=2
+  ad=440 pd=102 as=0 ps=0
M1394 xrb0_xs_xb xrb0_xs_x gnd Gnd CMOSN w=40 l=2
+  ad=440 pd=102 as=0 ps=0
M1395 xcla_xp0_bb a0r xcla_p0 Gnd CMOSN w=40 l=2
+  ad=0 pd=0 as=0 ps=0
M1396 xcla_g3 xcla_xg3_nint gnd Gnd CMOSN w=40 l=2
+  ad=440 pd=102 as=0 ps=0
M1397 vdd xcla_p3 xcla_xs3_ab vdd CMOSP w=25 l=2
+  ad=0 pd=0 as=275 ps=72
M1398 a3_in clkb xra3_xm_x Gnd CMOSN w=20 l=2
+  ad=220 pd=62 as=0 ps=0
M1399 xcla_c3 xcla_p3 s3 vdd CMOSP w=50 l=2
+  ad=1100 pd=244 as=0 ps=0
M1400 xra1_xs_xb xra1_xs_x gnd Gnd CMOSN w=40 l=2
+  ad=440 pd=102 as=0 ps=0
M1401 gnd clk clkb Gnd CMOSN w=40 l=2
+  ad=0 pd=0 as=0 ps=0
M1402 a_1201_1404# xcla_t31 a_1191_1404# vdd CMOSP w=125 l=2
+  ad=1000 pd=266 as=0 ps=0
M1403 xrb1_xs_xb xrb1_xs_x gnd Gnd CMOSN w=40 l=2
+  ad=440 pd=102 as=0 ps=0
M1404 xcla_xt21_nint xcla_p2 vdd vdd CMOSP w=25 l=2
+  ad=0 pd=0 as=0 ps=0
M1405 a_961_1149# xcla_p2 a_951_1149# Gnd CMOSN w=50 l=2
+  ad=0 pd=0 as=0 ps=0
M1406 xcla_xs1_bb xcla_xs1_ab s1 vdd CMOSP w=50 l=2
+  ad=0 pd=0 as=0 ps=0
M1407 xrb2_xs_xb xrb2_xs_x gnd Gnd CMOSN w=40 l=2
+  ad=440 pd=102 as=0 ps=0
M1408 gnd cir a_1631_724# Gnd CMOSN w=30 l=2
+  ad=0 pd=0 as=0 ps=0
M1409 xcla_xp2_bb a2r xcla_p2 Gnd CMOSN w=40 l=2
+  ad=0 pd=0 as=880 ps=204
M1410 xcla_xt22_nint xcla_p2 vdd vdd CMOSP w=25 l=2
+  ad=0 pd=0 as=0 ps=0
M1411 xrb0_qm xrb0_xm_xb gnd Gnd CMOSN w=40 l=2
+  ad=0 pd=0 as=0 ps=0
M1412 sum0 xrs0_xs_xb vdd vdd CMOSP w=100 l=2
+  ad=0 pd=0 as=0 ps=0
M1413 xrs2_qm clkb xrs2_xs_x vdd CMOSP w=50 l=2
+  ad=0 pd=0 as=0 ps=0
M1414 a_781_724# b0r gnd Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1415 xcla_c2 xcla_xs2_ab s2 Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1416 a2r xra2_xs_xb gnd Gnd CMOSN w=40 l=2
+  ad=0 pd=0 as=0 ps=0
M1417 vdd b2r xcla_xg2_nint vdd CMOSP w=25 l=2
+  ad=0 pd=0 as=0 ps=0
M1418 xcla_xc4_nint xcla_g3 gnd Gnd CMOSN w=10 l=2
+  ad=0 pd=0 as=0 ps=0
M1419 xcla_xt10_nint xcla_p1 vdd vdd CMOSP w=25 l=2
+  ad=0 pd=0 as=0 ps=0
M1420 vdd xcla_p1 xcla_xt33_nint vdd CMOSP w=25 l=2
+  ad=0 pd=0 as=0 ps=0
M1421 xrb3_xs_xb xrb3_xs_x gnd Gnd CMOSN w=40 l=2
+  ad=440 pd=102 as=0 ps=0
M1422 xcla_xp1_bb xcla_xp1_ab xcla_p1 vdd CMOSP w=100 l=2
+  ad=0 pd=0 as=0 ps=0
M1423 xcla_xt30_nint xcla_p3 vdd vdd CMOSP w=25 l=2
+  ad=0 pd=0 as=0 ps=0
M1424 s3 clkb xrs3_xm_x Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1425 gnd clk clkb Gnd CMOSN w=40 l=2
+  ad=0 pd=0 as=0 ps=0
M1426 xrs3_qm xrs3_xm_xb gnd Gnd CMOSN w=40 l=2
+  ad=0 pd=0 as=0 ps=0
M1427 xrb2_qm xrb2_xm_xb gnd Gnd CMOSN w=40 l=2
+  ad=0 pd=0 as=0 ps=0
M1428 xrb1_qm xrb1_xm_xb gnd Gnd CMOSN w=40 l=2
+  ad=0 pd=0 as=0 ps=0
M1429 sum1 clkb xrs1_xs_x Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1430 b2r xcla_xp2_ab xcla_p2 Gnd CMOSN w=40 l=2
+  ad=0 pd=0 as=0 ps=0
M1431 xrs0_qm clkb xrs0_xm_x vdd CMOSP w=50 l=2
+  ad=0 pd=0 as=0 ps=0
M1432 cir clkb xrci_xs_x Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1433 xra1_qm clk xra1_xm_x Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1434 vdd xcla_xt11_nint xcla_t11 vdd CMOSP w=100 l=2
+  ad=0 pd=0 as=1100 ps=222
M1435 xrci_xs_xb xrci_xs_x gnd Gnd CMOSN w=40 l=2
+  ad=440 pd=102 as=0 ps=0
M1436 gnd xcla_t21 xcla_xc3_nint Gnd CMOSN w=10 l=2
+  ad=0 pd=0 as=0 ps=0
M1437 vdd xcla_xt33_nint xcla_t33 vdd CMOSP w=100 l=2
+  ad=0 pd=0 as=1100 ps=222
M1438 xrb3_qm xrb3_xm_xb gnd Gnd CMOSN w=40 l=2
+  ad=0 pd=0 as=0 ps=0
M1439 a_2051_724# xcla_p2 xcla_xt21_nint Gnd CMOSN w=30 l=2
+  ad=0 pd=0 as=330 ps=82
M1440 xcla_c3 xcla_xc3_nint vdd vdd CMOSP w=50 l=2
+  ad=0 pd=0 as=0 ps=0
M1441 a_1271_724# xcla_p0 xcla_xt00_nint Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=220 ps=62
M1442 xcla_xs1_bb xcla_p1 s1 Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1443 xcla_xs0_ab xcla_p0 gnd Gnd CMOSN w=10 l=2
+  ad=110 pd=42 as=0 ps=0
M1444 vdd cir xcla_xt11_nint vdd CMOSP w=25 l=2
+  ad=0 pd=0 as=0 ps=0
M1445 vdd xcla_g1 xcla_xt31_nint vdd CMOSP w=25 l=2
+  ad=0 pd=0 as=0 ps=0
M1446 xcla_xg0_nint a0r vdd vdd CMOSP w=25 l=2
+  ad=0 pd=0 as=0 ps=0
M1447 a_1211_1404# xcla_t30 a_1201_1404# vdd CMOSP w=125 l=2
+  ad=0 pd=0 as=0 ps=0
C0 b1r vdd 2.05fF
C1 xcla_p2 xcla_p1 5.11fF
C2 xcla_p2 xcla_t20 3.37fF
C3 b0r xcla_xp0_bb 3.73fF
C4 clkb s0 3.37fF
C5 a3r vdd 2.17fF
C6 xcla_xt21_nint xcla_t20 3.45fF
C7 cir vdd 4.37fF
C8 clk s1 2.92fF
C9 xcla_g0 vdd 3.02fF
C10 b2r vdd 2.05fF
C11 a3r clkb 2.51fF
C12 a0r xcla_xp0_bb 2.32fF
C13 xcla_p3 xcla_g1 2.41fF
C14 xcla_p1 vdd 5.69fF
C15 clk s0 3.23fF
C16 xcla_xt21_nint xcla_c3 2.87fF
C17 xcla_xs3_ab xcla_xs3_bb 3.81fF
C18 b0r vdd 2.01fF
C19 vdd clkb 23.19fF
C20 gnd clkb 2.24fF
C21 xcla_p3 s3 2.04fF
C22 a1r vdd 2.17fF
C23 a0r xcla_xp0_ab 2.50fF
C24 a3r clk 2.42fF
C25 b3r vdd 2.05fF
C26 xcla_xt33_nint vdd 2.62fF
C27 xcla_p3 vdd 4.42fF
C28 xcla_xt22_nint vdd 2.07fF
C29 xcla_p0 xcla_xp0_ab 3.60fF
C30 xra3_xs_x clkb 4.66fF
C31 vdd clk 17.11fF
C32 a0r vdd 2.15fF
C33 xcla_xt32_nint vdd 2.07fF
C34 xcla_p0 cir 4.84fF
C35 xcla_p0 vdd 4.37fF
C36 xcla_p0 xcla_g0 2.09fF
C37 clkb s2 2.25fF
C38 a2r vdd 2.13fF
C39 xcla_p1 xcla_p0 4.18fF
C40 clk clkb 13.27fF
C41 xcla_p2 vdd 5.69fF
C42 xcla_g1 vdd 2.16fF
C43 xcla_g1 xcla_g0 2.23fF
C44 cout Gnd 3.78fF
C45 sum3 Gnd 3.78fF
C46 sum2 Gnd 3.78fF
C47 sum1 Gnd 3.77fF
C48 sum0 Gnd 3.78fF
C49 clk Gnd 73.83fF
C50 vdd Gnd 1696.95fF
C51 xra3_qm Gnd 4.70fF
C52 xra2_qm Gnd 4.70fF
C53 xra1_qm Gnd 4.70fF
C54 xra0_qm Gnd 4.70fF
C55 xra3_xs_xb Gnd 3.13fF
C56 xra3_xm_xb Gnd 3.13fF
C57 xra3_xm_x Gnd 4.80fF
C58 xra2_xs_xb Gnd 3.13fF
C59 xra2_xs_x Gnd 4.80fF
C60 xra2_xm_xb Gnd 3.13fF
C61 xra2_xm_x Gnd 4.80fF
C62 xra1_xs_xb Gnd 3.13fF
C63 xra1_xs_x Gnd 4.80fF
C64 xra1_xm_xb Gnd 3.13fF
C65 xra1_xm_x Gnd 4.80fF
C66 xra0_xs_xb Gnd 3.13fF
C67 xra0_xs_x Gnd 4.80fF
C68 xra0_xm_xb Gnd 3.13fF
C69 xra0_xm_x Gnd 4.80fF
C70 xrci_qm Gnd 5.36fF
C71 xrb3_qm Gnd 5.36fF
C72 xrb2_qm Gnd 5.36fF
C73 xrb1_qm Gnd 5.36fF
C74 xrb0_qm Gnd 5.36fF
C75 xra3_xs_x Gnd 6.49fF
C76 xrci_xs_xb Gnd 3.57fF
C77 xrci_xs_x Gnd 5.46fF
C78 xrci_xm_xb Gnd 3.58fF
C79 xrci_xm_x Gnd 5.47fF
C80 xrb3_xs_xb Gnd 3.58fF
C81 xrb3_xs_x Gnd 5.46fF
C82 xrb3_xm_xb Gnd 3.58fF
C83 xrb3_xm_x Gnd 5.47fF
C84 xrb2_xs_xb Gnd 3.57fF
C85 xrb2_xs_x Gnd 5.46fF
C86 xrb2_xm_xb Gnd 3.58fF
C87 xrb2_xm_x Gnd 5.47fF
C88 xrb1_xs_xb Gnd 3.58fF
C89 xrb1_xs_x Gnd 5.47fF
C90 xrb1_xm_xb Gnd 3.58fF
C91 xrb1_xm_x Gnd 5.47fF
C92 xrb0_xs_xb Gnd 3.58fF
C93 xrb0_xs_x Gnd 5.47fF
C94 xrb0_xm_xb Gnd 3.58fF
C95 xrb0_xm_x Gnd 5.47fF
C96 xcla_xp3_bb Gnd 4.92fF
C97 xcla_xp2_bb Gnd 4.92fF
C98 xcla_xp1_bb Gnd 4.92fF
C99 xcla_xp0_bb Gnd 5.15fF
C100 xcla_xt20_nint Gnd 6.50fF
C101 xcla_xc2_nint Gnd 6.97fF
C102 xcla_t10 Gnd 5.22fF
C103 xcla_t11 Gnd 5.13fF
C104 xcla_xt11_nint Gnd 8.03fF
C105 xcla_xt10_nint Gnd 6.50fF
C106 xcla_xc1_nint Gnd 6.02fF
C107 xcla_t00 Gnd 5.11fF
C108 xcla_xt00_nint Gnd 6.50fF
C109 xcla_xg3_nint Gnd 6.50fF
C110 xcla_xg2_nint Gnd 6.50fF
C111 xcla_xg1_nint Gnd 6.39fF
C112 xcla_xg0_nint Gnd 6.37fF
C113 b0r Gnd 11.61fF
C114 xcla_xp3_ab Gnd 5.03fF
C115 b3r Gnd 12.03fF
C116 a3r Gnd 13.12fF
C117 xcla_xp2_ab Gnd 5.03fF
C118 b2r Gnd 11.88fF
C119 a2r Gnd 11.99fF
C120 xcla_xp1_ab Gnd 5.03fF
C121 b1r Gnd 11.81fF
C122 a1r Gnd 11.84fF
C123 xcla_xp0_ab Gnd 5.92fF
C124 a0r Gnd 11.83fF
C125 xcla_xs2_bb Gnd 4.99fF
C126 xcla_xs1_bb Gnd 4.99fF
C127 xcla_xs0_bb Gnd 4.99fF
C128 xcla_c3 Gnd 8.75fF
C129 xcla_xs2_ab Gnd 5.17fF
C130 xcla_c2 Gnd 7.85fF
C131 xcla_xs1_ab Gnd 5.17fF
C132 xcla_c1 Gnd 7.90fF
C133 xcla_xs0_ab Gnd 5.16fF
C134 xcla_xc4_nint Gnd 13.74fF
C135 xcla_g3 Gnd 5.28fF
C136 xcla_t30 Gnd 5.55fF
C137 xcla_t31 Gnd 5.46fF
C138 xcla_t32 Gnd 5.34fF
C139 xcla_t33 Gnd 5.19fF
C140 xcla_xt33_nint Gnd 9.78fF
C141 xcla_xt32_nint Gnd 8.58fF
C142 xcla_g0 Gnd 14.26fF
C143 xcla_xt31_nint Gnd 7.37fF
C144 xcla_g1 Gnd 11.99fF
C145 xcla_xt30_nint Gnd 6.17fF
C146 xcla_xc3_nint Gnd 9.58fF
C147 xcla_g2 Gnd 8.41fF
C148 xcla_t20 Gnd 6.53fF
C149 xcla_t21 Gnd 5.29fF
C150 xcla_t22 Gnd 5.16fF
C151 xcla_xt22_nint Gnd 10.23fF
C152 cir Gnd 20.64fF
C153 xcla_p0 Gnd 22.45fF
C154 xcla_p1 Gnd 27.67fF
C155 xcla_p2 Gnd 27.60fF
C156 xcla_xt21_nint Gnd 10.58fF
C157 xcla_p3 Gnd 21.12fF
C158 xrc4_qm Gnd 5.69fF
C159 c4 Gnd 4.74fF
C160 xrs3_qm Gnd 5.69fF
C161 xrs2_qm Gnd 5.70fF
C162 s2 Gnd 7.72fF
C163 xrs1_qm Gnd 5.70fF
C164 s1 Gnd 7.86fF
C165 xrs0_qm Gnd 5.70fF
C166 s0 Gnd 7.97fF
C167 xcla_xs3_bb Gnd 6.04fF
C168 s3 Gnd 7.84fF
C169 xrc4_xs_xb Gnd 3.80fF
C170 xrc4_xs_x Gnd 5.79fF
C171 xrc4_xm_xb Gnd 3.80fF
C172 xrc4_xm_x Gnd 5.79fF
C173 xrs3_xs_xb Gnd 3.80fF
C174 xrs3_xs_x Gnd 5.79fF
C175 xrs3_xm_xb Gnd 3.79fF
C176 xrs3_xm_x Gnd 5.80fF
C177 xrs2_xs_xb Gnd 3.80fF
C178 xrs2_xs_x Gnd 5.79fF
C179 xrs2_xm_xb Gnd 3.80fF
C180 xrs2_xm_x Gnd 5.79fF
C181 xrs1_xs_xb Gnd 3.79fF
C182 xrs1_xs_x Gnd 5.80fF
C183 xrs1_xm_xb Gnd 3.80fF
C184 xrs1_xm_x Gnd 5.79fF
C185 xrs0_xs_xb Gnd 3.80fF
C186 xrs0_xs_x Gnd 5.79fF
C187 clkb Gnd 73.15fF
C188 xrs0_xm_xb Gnd 3.80fF
C189 xrs0_xm_x Gnd 5.79fF
C190 xcla_xs3_ab Gnd 6.13fF
.ends

* --- Instantiate DUT ---
Xcla4 a0_in a1_in a2_in a3_in b0_in b1_in b2_in b3_in cin_in clk
+     sum0 sum1 sum2 sum3 cout vdd 0 cla4_reg

* --- Required Output Load Inverters (Wp/Wn = 20L/10L, L = 2L at scale=0.09u) ---
Mld_p0 l_s0 sum0 vdd vdd CMOSP w=20 l=2
Mld_n0 l_s0 sum0 0   0   CMOSN w=10 l=2
Mld_p1 l_s1 sum1 vdd vdd CMOSP w=20 l=2
Mld_n1 l_s1 sum1 0   0   CMOSN w=10 l=2
Mld_p2 l_s2 sum2 vdd vdd CMOSP w=20 l=2
Mld_n2 l_s2 sum2 0   0   CMOSN w=10 l=2
Mld_p3 l_s3 sum3 vdd vdd CMOSP w=20 l=2
Mld_n3 l_s3 sum3 0   0   CMOSN w=10 l=2
Mld_pc l_co cout vdd vdd CMOSP w=20 l=2
Mld_nc l_co cout 0   0   CMOSN w=10 l=2

* --- Power Supply & Stimulus ---
* Rising-edge master-slave DFFs, CLK period = 5ns (rising edges at 2ns, 7ns, 12ns, 17ns)
* Cycle 1 (CLK=2ns):  Latches A=1111, B=0000, Cin=0 -> internal s=1111, c4=0
* Cycle 2 (CLK=7ns):  Latches Cin=1 (worst-case propagate) -> internal s: 1111->0000, c4: 0->1
* Cycle 3 (CLK=12ns): Latches s=0000, c4=1 to sum0..sum3, cout; also latches Cin=0 -> s: 0000->1111, c4: 1->0
* Cycle 4 (CLK=17ns): Latches s=1111, c4=0 to sum0..sum3, cout
Vdd  vdd 0 1.8
Vclk clk 0 PULSE(0 1.8 2n 50p 50p 2.5n 5n)

Va0 a0_in 0 1.8
Va1 a1_in 0 1.8
Va2 a2_in 0 1.8
Va3 a3_in 0 1.8

Vb0 b0_in 0 0
Vb1 b1_in 0 0
Vb2 b2_in 0 0
Vb3 b3_in 0 0

* Cin is 0 at CLK=2ns, rises to 1 at 5ns (sampled at CLK=7ns), falls to 0 at 10ns (sampled at CLK=12ns)
Vcin cin_in 0 PULSE(0 1.8 5n 50p 50p 5n 15n)

* --- Transient Analysis ---
.tran 2p 22n

* --- Part I Q9: Critical Path Delay (from registered cir to combinational s0..s3, c4) ---
.meas tran tpHL_s0 TRIG v(xcla4.cir) VAL=0.9 TD=6.5n  RISE=1 TARG v(xcla4.s0) VAL=0.9 TD=6.5n  FALL=1
.meas tran tpHL_s1 TRIG v(xcla4.cir) VAL=0.9 TD=6.5n  RISE=1 TARG v(xcla4.s1) VAL=0.9 TD=6.5n  FALL=1
.meas tran tpHL_s2 TRIG v(xcla4.cir) VAL=0.9 TD=6.5n  RISE=1 TARG v(xcla4.s2) VAL=0.9 TD=6.5n  FALL=1
.meas tran tpHL_s3 TRIG v(xcla4.cir) VAL=0.9 TD=6.5n  RISE=1 TARG v(xcla4.s3) VAL=0.9 TD=6.5n  FALL=1
.meas tran tpLH_c4 TRIG v(xcla4.cir) VAL=0.9 TD=6.5n  RISE=1 TARG v(xcla4.c4) VAL=0.9 TD=6.5n  RISE=1

.meas tran tpLH_s0 TRIG v(xcla4.cir) VAL=0.9 TD=11.5n FALL=1 TARG v(xcla4.s0) VAL=0.9 TD=11.5n RISE=1
.meas tran tpLH_s1 TRIG v(xcla4.cir) VAL=0.9 TD=11.5n FALL=1 TARG v(xcla4.s1) VAL=0.9 TD=11.5n RISE=1
.meas tran tpLH_s2 TRIG v(xcla4.cir) VAL=0.9 TD=11.5n FALL=1 TARG v(xcla4.s2) VAL=0.9 TD=11.5n RISE=1
.meas tran tpLH_s3 TRIG v(xcla4.cir) VAL=0.9 TD=11.5n FALL=1 TARG v(xcla4.s3) VAL=0.9 TD=11.5n RISE=1
.meas tran tpHL_c4 TRIG v(xcla4.cir) VAL=0.9 TD=11.5n FALL=1 TARG v(xcla4.c4) VAL=0.9 TD=11.5n FALL=1

.meas tran tpd_max_HL PARAM='max(tpHL_s3, tpHL_c4)'
.meas tran tpd_max_LH PARAM='max(tpLH_s3, tpLH_c4)'
.meas tran tpd_max    PARAM='max(tpd_max_HL, tpd_max_LH)'

* --- Rise & Fall Times on Registered Outputs (sum3, cout) ---
.meas tran tfall_sum3 TRIG v(sum3) VAL=1.62 TD=11.5n FALL=1 TARG v(sum3) VAL=0.18 TD=11.5n FALL=1
.meas tran trise_sum3 TRIG v(sum3) VAL=0.18 TD=16.5n RISE=1 TARG v(sum3) VAL=1.62 TD=16.5n RISE=1
.meas tran trise_cout TRIG v(cout) VAL=0.18 TD=11.5n RISE=1 TARG v(cout) VAL=1.62 TD=11.5n RISE=1
.meas tran tfall_cout TRIG v(cout) VAL=1.62 TD=16.5n FALL=1 TARG v(cout) VAL=0.18 TD=16.5n FALL=1

* --- Output Register Clock-to-Q (at CLK rising edge at 12ns) ---
.meas tran tcq_sum3 TRIG v(clk) VAL=0.9 TD=11.5n RISE=1 TARG v(sum3) VAL=0.9 TD=11.5n FALL=1
.meas tran tcq_cout TRIG v(clk) VAL=0.9 TD=11.5n RISE=1 TARG v(cout) VAL=0.9 TD=11.5n RISE=1

* --- Part I Q11: Average Dynamic Power & PDP (over 2 active cycles: 7ns-17ns) ---
.meas tran Iavg AVG i(Vdd) FROM=7n TO=17n
.meas tran Pavg PARAM='-1.8 * Iavg'
.meas tran PDP  PARAM='Pavg * tpd_max'

.control
  run
  * Uncomment to plot interactively:
  * set curplottitle = "Post-Layout 4-bit Registered CLA (180nm)"
  * plot v(clk)+10 v(cin_in)+8 v(xcla4.s3)+6 v(xcla4.c4)+4 v(sum3)+2 v(cout)
.endc

.end
