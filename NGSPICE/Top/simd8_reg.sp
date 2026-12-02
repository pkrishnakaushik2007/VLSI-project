* Post-Layout NGSPICE Simulation: 8-bit SIMD-Reconfigurable Registered CLA (from simd8_reg_raw.txt)
* Part II Q3 & Q4: Tests BOTH modes in a single run:
*   - Phase 1 (MODE = 0, 8-bit Mode):    A=0xFF, B=0x00, Cin: 0->1->0 (full 8-bit carry chain to hsum3/cout)
*   - Phase 2 (MODE = 1, Dual 4-bit Mode): A=0xFF, B=0x00, Cin: 0->1 (carry gated off: clow=1, cin_hi=0, hsum3 stays 1)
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

* --- Extracted Magic Subcircuit (simd8_reg_raw.txt) ---
.subckt simd8_reg a0_in a1_in a2_in a3_in a4_in a5_in a6_in a7_in b0_in b1_in b2_in
+ b3_in b4_in b5_in b6_in b7_in cin_in mode_in clk sum0 sum1 sum2 sum3 sum4 sum5 sum6
+ sum7 cout cout_lo vdd gnd
M1000 xra0_xs_xb xra0_xs_x gnd Gnd CMOSN w=40 l=2
+  ad=440 pd=102 as=85250 ps=20978
M1001 vdd xrb4_xs_x xrb4_xs_xb vdd CMOSP w=100 l=2
+  ad=213125 pd=44866 as=1100 ps=222
M1002 xcla_hi_c3 xcla_hi_xs3_ab hsum3 Gnd CMOSN w=20 l=2
+  ad=440 pd=124 as=660 ps=186
M1003 xcla_hi_c3 xcla_hi_xc3_nint vdd vdd CMOSP w=50 l=2
+  ad=1100 pd=244 as=0 ps=0
M1004 a_391_2079# xcla_hi_p2 a_381_2079# Gnd CMOSN w=40 l=2
+  ad=320 pd=96 as=320 ps=96
M1005 xrb2_qm clkb xrb2_xs_x vdd CMOSP w=50 l=2
+  ad=2200 pd=466 as=1100 ps=244
M1006 a_1801_1149# xcla_lo_p3 xcla_lo_xt32_nint Gnd CMOSN w=40 l=2
+  ad=320 pd=96 as=440 ps=102
M1007 xrci_qm xrci_xm_xb vdd vdd CMOSP w=100 l=2
+  ad=2200 pd=466 as=0 ps=0
M1008 a_1141_1149# xcla_lo_p1 a_1131_1149# Gnd CMOSN w=40 l=2
+  ad=320 pd=96 as=320 ps=96
M1009 xcla_lo_xp3_bb a3r xcla_lo_p3 Gnd CMOSN w=40 l=2
+  ad=660 pd=164 as=880 ps=204
M1010 vdd xra1_xm_x xra1_xm_xb vdd CMOSP w=100 l=2
+  ad=0 pd=0 as=1100 ps=222
M1011 vdd xra0_xm_x xra0_xm_xb vdd CMOSP w=100 l=2
+  ad=0 pd=0 as=1100 ps=222
M1012 xcla_lo_xp3_bb xcla_lo_xp3_ab xcla_lo_p3 vdd CMOSP w=100 l=2
+  ad=1650 pd=344 as=2200 ps=444
M1013 xcla_lo_c2 xcla_lo_xs2_ab lsum2 Gnd CMOSN w=20 l=2
+  ad=440 pd=124 as=660 ps=186
M1014 xcla_hi_c1 xcla_hi_p1 hsum1 vdd CMOSP w=50 l=2
+  ad=1100 pd=244 as=1650 ps=366
M1015 gnd cin_hi a_2701_1594# Gnd CMOSN w=40 l=2
+  ad=0 pd=0 as=320 ps=96
M1016 vdd xrc8_xm_x xrc8_xm_xb vdd CMOSP w=100 l=2
+  ad=0 pd=0 as=1100 ps=222
M1017 xra3_qm clk xra3_xs_x Gnd CMOSN w=20 l=2
+  ad=880 pd=226 as=440 ps=124
M1018 vdd xra7_xm_x xra7_xm_xb vdd CMOSP w=100 l=2
+  ad=0 pd=0 as=1100 ps=222
M1019 b1r xcla_lo_xp1_ab xcla_lo_p1 Gnd CMOSN w=40 l=2
+  ad=1100 pd=266 as=880 ps=204
M1020 xcla_hi_xc4_nint xcla_hi_g3 gnd Gnd CMOSN w=10 l=2
+  ad=550 pd=210 as=0 ps=0
M1021 vdd xcla_lo_p1 xcla_lo_xt21_nint vdd CMOSP w=25 l=2
+  ad=0 pd=0 as=825 ps=216
M1022 xrs2_xs_xb xrs2_xs_x gnd Gnd CMOSN w=40 l=2
+  ad=440 pd=102 as=0 ps=0
M1023 a_831_2344# xcla_hi_t31 a_821_2344# vdd CMOSP w=125 l=2
+  ad=1000 pd=266 as=1000 ps=266
M1024 xcla_lo_xg3_nint a3r vdd vdd CMOSP w=25 l=2
+  ad=550 pd=144 as=0 ps=0
M1025 xcla_lo_c3 xcla_lo_xc3_nint vdd vdd CMOSP w=50 l=2
+  ad=1100 pd=244 as=0 ps=0
M1026 xra4_xs_xb xra4_xs_x gnd Gnd CMOSN w=40 l=2
+  ad=440 pd=102 as=0 ps=0
M1027 xrm_qm clkb xrm_xs_x vdd CMOSP w=50 l=2
+  ad=2200 pd=466 as=1100 ps=244
M1028 xcla_hi_g3 xcla_hi_xg3_nint gnd Gnd CMOSN w=40 l=2
+  ad=440 pd=102 as=0 ps=0
M1029 b7r clk xrb7_xs_x vdd CMOSP w=50 l=2
+  ad=2750 pd=566 as=1100 ps=244
M1030 vdd xra2_xm_x xra2_xm_xb vdd CMOSP w=100 l=2
+  ad=0 pd=0 as=1100 ps=222
M1031 xcla_lo_t00 xcla_lo_xt00_nint gnd Gnd CMOSN w=40 l=2
+  ad=440 pd=102 as=0 ps=0
M1032 xrb6_qm clk xrb6_xm_x Gnd CMOSN w=20 l=2
+  ad=880 pd=226 as=440 ps=124
M1033 vdd xrs5_xs_x xrs5_xs_xb vdd CMOSP w=100 l=2
+  ad=0 pd=0 as=1100 ps=222
M1034 xrb5_qm clkb xrb5_xs_x vdd CMOSP w=50 l=2
+  ad=2200 pd=466 as=1100 ps=244
M1035 xcla_hi_xs2_bb xcla_hi_c2 vdd vdd CMOSP w=25 l=2
+  ad=825 pd=194 as=0 ps=0
M1036 xrs4_qm xrs4_xm_xb vdd vdd CMOSP w=100 l=2
+  ad=2200 pd=466 as=0 ps=0
M1037 xrs2_qm clkb xrs2_xs_x vdd CMOSP w=50 l=2
+  ad=2200 pd=466 as=1100 ps=244
M1038 xrs0_xm_xb xrs0_xm_x gnd Gnd CMOSN w=40 l=2
+  ad=440 pd=102 as=0 ps=0
M1039 xcla_hi_xt22_nint xcla_hi_p2 vdd vdd CMOSP w=25 l=2
+  ad=1100 pd=288 as=0 ps=0
M1040 vdd xrb1_xm_x xrb1_xm_xb vdd CMOSP w=100 l=2
+  ad=0 pd=0 as=1100 ps=222
M1041 vdd xrb0_xm_x xrb0_xm_xb vdd CMOSP w=100 l=2
+  ad=0 pd=0 as=1100 ps=222
M1042 xra0_qm clk xra0_xm_x Gnd CMOSN w=20 l=2
+  ad=880 pd=226 as=440 ps=124
M1043 xrs4_xs_xb xrs4_xs_x gnd Gnd CMOSN w=40 l=2
+  ad=440 pd=102 as=0 ps=0
M1044 xcla_hi_xt31_nint xcla_hi_p3 vdd vdd CMOSP w=25 l=2
+  ad=825 pd=216 as=0 ps=0
M1045 sum0 clk xrs0_xs_x vdd CMOSP w=50 l=2
+  ad=1650 pd=344 as=1100 ps=244
M1046 b3r xcla_lo_xp3_ab xcla_lo_p3 Gnd CMOSN w=40 l=2
+  ad=1100 pd=266 as=0 ps=0
M1047 sum3 clkb xrs3_xs_x Gnd CMOSN w=20 l=2
+  ad=660 pd=164 as=440 ps=124
M1048 a_581_2079# xcla_hi_p3 xcla_hi_xt33_nint Gnd CMOSN w=50 l=2
+  ad=400 pd=116 as=550 ps=122
M1049 sum0 clkb xrs0_xs_x Gnd CMOSN w=20 l=2
+  ad=660 pd=164 as=440 ps=124
M1050 sum2 xrs2_xs_xb gnd Gnd CMOSN w=40 l=2
+  ad=660 pd=164 as=0 ps=0
M1051 xcla_lo_xt32_nint xcla_lo_p3 vdd vdd CMOSP w=25 l=2
+  ad=1100 pd=288 as=0 ps=0
M1052 vdd xcla_hi_xg0_nint xcla_hi_g0 vdd CMOSP w=100 l=2
+  ad=0 pd=0 as=1100 ps=222
M1053 a6_in clk xra6_xm_x vdd CMOSP w=50 l=2
+  ad=550 pd=122 as=1100 ps=244
M1054 gnd cin_hi a_1741_1594# Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=160 ps=56
M1055 gnd xcla_lo_g1 a_1651_1149# Gnd CMOSN w=30 l=2
+  ad=0 pd=0 as=240 ps=76
M1056 b5r a5r xcla_hi_p1 vdd CMOSP w=100 l=2
+  ad=2750 pd=566 as=2200 ps=444
M1057 vdd xra3_xm_x xra3_xm_xb vdd CMOSP w=100 l=2
+  ad=0 pd=0 as=1100 ps=222
M1058 vdd xcla_hi_xt10_nint xcla_hi_t10 vdd CMOSP w=100 l=2
+  ad=0 pd=0 as=1100 ps=222
M1059 a2_in clkb xra2_xm_x Gnd CMOSN w=20 l=2
+  ad=220 pd=62 as=440 ps=124
M1060 xcla_hi_xg0_nint a4r vdd vdd CMOSP w=25 l=2
+  ad=550 pd=144 as=0 ps=0
M1061 xcla_lo_xp0_bb b0r gnd Gnd CMOSN w=20 l=2
+  ad=660 pd=164 as=0 ps=0
M1062 xrci_qm clk xrci_xm_x Gnd CMOSN w=20 l=2
+  ad=880 pd=226 as=440 ps=124
M1063 xrb7_qm clk xrb7_xm_x Gnd CMOSN w=20 l=2
+  ad=880 pd=226 as=440 ps=124
M1064 lsum0 clk xrs0_xm_x vdd CMOSP w=50 l=2
+  ad=1650 pd=366 as=1100 ps=244
M1065 gnd xcla_lo_t10 xcla_lo_xc2_nint Gnd CMOSN w=10 l=2
+  ad=0 pd=0 as=330 ps=126
M1066 a5r xra5_xs_xb gnd Gnd CMOSN w=40 l=2
+  ad=660 pd=164 as=0 ps=0
M1067 gnd b1r a_2791_714# Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=160 ps=56
M1068 gnd xcla_lo_g0 a_421_1149# Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=160 ps=56
M1069 xcla_lo_xs1_bb xcla_lo_p1 lsum1 Gnd CMOSN w=20 l=2
+  ad=330 pd=104 as=660 ps=186
M1070 gnd cir a_2031_1149# Gnd CMOSN w=50 l=2
+  ad=0 pd=0 as=400 ps=116
M1071 xcla_hi_xs0_bb xcla_hi_xs0_ab hsum0 vdd CMOSP w=50 l=2
+  ad=825 pd=194 as=1650 ps=366
M1072 xcla_hi_xs0_bb xcla_hi_p0 hsum0 Gnd CMOSN w=20 l=2
+  ad=330 pd=104 as=660 ps=186
M1073 vdd xrb2_xm_x xrb2_xm_xb vdd CMOSP w=100 l=2
+  ad=0 pd=0 as=1100 ps=222
M1074 xrs0_qm xrs0_xm_xb gnd Gnd CMOSN w=40 l=2
+  ad=880 pd=226 as=0 ps=0
M1075 xra3_xm_xb xra3_xm_x gnd Gnd CMOSN w=40 l=2
+  ad=440 pd=102 as=0 ps=0
M1076 sum4 xrs4_xs_xb gnd Gnd CMOSN w=40 l=2
+  ad=660 pd=164 as=0 ps=0
M1077 sum3 clk xrs3_xs_x vdd CMOSP w=50 l=2
+  ad=1650 pd=344 as=1100 ps=244
M1078 vdd xcla_hi_xt31_nint xcla_hi_t31 vdd CMOSP w=100 l=2
+  ad=0 pd=0 as=1100 ps=222
M1079 vdd xcla_hi_xt00_nint xcla_hi_t00 vdd CMOSP w=100 l=2
+  ad=0 pd=0 as=1100 ps=222
M1080 xrb3_qm xrb3_xm_xb gnd Gnd CMOSN w=40 l=2
+  ad=880 pd=226 as=0 ps=0
M1081 xcla_lo_xc3_nint xcla_lo_g2 gnd Gnd CMOSN w=10 l=2
+  ad=440 pd=168 as=0 ps=0
M1082 vdd xcla_lo_xt33_nint xcla_lo_t33 vdd CMOSP w=100 l=2
+  ad=0 pd=0 as=1100 ps=222
M1083 xrm_qm clk xrm_xm_x Gnd CMOSN w=20 l=2
+  ad=880 pd=226 as=440 ps=124
M1084 a_1811_1149# xcla_lo_p2 a_1801_1149# Gnd CMOSN w=40 l=2
+  ad=320 pd=96 as=0 ps=0
M1085 vdd xcla_lo_xg1_nint xcla_lo_g1 vdd CMOSP w=100 l=2
+  ad=0 pd=0 as=1100 ps=222
M1086 xcla_hi_xt00_nint xcla_hi_p0 vdd vdd CMOSP w=25 l=2
+  ad=550 pd=144 as=0 ps=0
M1087 xra4_qm clk xra4_xm_x Gnd CMOSN w=20 l=2
+  ad=880 pd=226 as=440 ps=124
M1088 xcla_lo_xg0_nint a0r vdd vdd CMOSP w=25 l=2
+  ad=550 pd=144 as=0 ps=0
M1089 vdd xrb7_xs_x xrb7_xs_xb vdd CMOSP w=100 l=2
+  ad=0 pd=0 as=1100 ps=222
M1090 b5r xrb5_xs_xb vdd vdd CMOSP w=100 l=2
+  ad=0 pd=0 as=0 ps=0
M1091 vdd b5r xcla_hi_xg1_nint vdd CMOSP w=25 l=2
+  ad=0 pd=0 as=550 ps=144
M1092 vdd a2r xcla_lo_xp2_ab vdd CMOSP w=50 l=2
+  ad=0 pd=0 as=550 ps=122
M1093 xcla_lo_xs0_bb cir gnd Gnd CMOSN w=10 l=2
+  ad=330 pd=104 as=0 ps=0
M1094 cout xrc8_xs_xb vdd vdd CMOSP w=100 l=2
+  ad=1650 pd=344 as=0 ps=0
M1095 a1r xra1_xs_xb gnd Gnd CMOSN w=40 l=2
+  ad=660 pd=164 as=0 ps=0
M1096 xrc4l_xm_xb xrc4l_xm_x gnd Gnd CMOSN w=40 l=2
+  ad=440 pd=102 as=0 ps=0
M1097 vdd cir xcla_lo_xt22_nint vdd CMOSP w=25 l=2
+  ad=0 pd=0 as=1100 ps=288
M1098 xrc8_qm clk xrc8_xm_x Gnd CMOSN w=20 l=2
+  ad=880 pd=226 as=440 ps=124
M1099 xrs0_qm clk xrs0_xs_x Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1100 xrb4_qm xrb4_xm_xb gnd Gnd CMOSN w=40 l=2
+  ad=880 pd=226 as=0 ps=0
M1101 xcla_hi_c3 xcla_hi_xc3_nint gnd Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1102 gnd xcla_hi_g2 a_101_2079# Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=160 ps=56
M1103 a_1501_1594# a6r xcla_hi_xg2_nint Gnd CMOSN w=20 l=2
+  ad=160 pd=56 as=220 ps=62
M1104 xcla_hi_xc3_nint xcla_hi_g2 a_2891_1934# vdd CMOSP w=100 l=2
+  ad=1100 pd=222 as=800 ps=216
M1105 xcla_hi_c1 xcla_hi_xc1_nint gnd Gnd CMOSN w=20 l=2
+  ad=440 pd=124 as=0 ps=0
M1106 a_1521_1149# xcla_lo_p3 xcla_lo_xt30_nint Gnd CMOSN w=20 l=2
+  ad=160 pd=56 as=220 ps=62
M1107 xcla_hi_xp0_bb xcla_hi_xp0_ab xcla_hi_p0 vdd CMOSP w=100 l=2
+  ad=1650 pd=344 as=2200 ps=444
M1108 xcla_hi_xp1_bb b5r vdd vdd CMOSP w=50 l=2
+  ad=1650 pd=344 as=0 ps=0
M1109 xcla_lo_c2 xcla_lo_xc2_nint vdd vdd CMOSP w=50 l=2
+  ad=1100 pd=244 as=0 ps=0
M1110 a_2261_1424# xcla_lo_t30 a_2251_1424# vdd CMOSP w=125 l=2
+  ad=1000 pd=266 as=1000 ps=266
M1111 xcla_hi_xp0_bb a4r xcla_hi_p0 Gnd CMOSN w=40 l=2
+  ad=660 pd=164 as=880 ps=204
M1112 b3r a3r xcla_lo_p3 vdd CMOSP w=100 l=2
+  ad=2750 pd=566 as=0 ps=0
M1113 b7_in clk xrb7_xm_x vdd CMOSP w=50 l=2
+  ad=550 pd=122 as=1100 ps=244
M1114 xrs6_qm xrs6_xm_xb vdd vdd CMOSP w=100 l=2
+  ad=2200 pd=466 as=0 ps=0
M1115 gnd xcla_hi_t21 xcla_hi_xc3_nint Gnd CMOSN w=10 l=2
+  ad=0 pd=0 as=440 ps=168
M1116 xrs7_qm clk xrs7_xs_x Gnd CMOSN w=20 l=2
+  ad=880 pd=226 as=440 ps=124
M1117 xcla_hi_t21 xcla_hi_xt21_nint gnd Gnd CMOSN w=40 l=2
+  ad=440 pd=102 as=0 ps=0
M1118 vdd b1r xcla_lo_xg1_nint vdd CMOSP w=25 l=2
+  ad=0 pd=0 as=550 ps=144
M1119 xrs6_xs_xb xrs6_xs_x gnd Gnd CMOSN w=40 l=2
+  ad=440 pd=102 as=0 ps=0
M1120 xcla_hi_xp1_bb b5r gnd Gnd CMOSN w=20 l=2
+  ad=660 pd=164 as=0 ps=0
M1121 sum5 clkb xrs5_xs_x Gnd CMOSN w=20 l=2
+  ad=660 pd=164 as=440 ps=124
M1122 vdd cin_hi xcla_hi_xt11_nint vdd CMOSP w=25 l=2
+  ad=0 pd=0 as=825 ps=216
M1123 vdd xrs3_xm_x xrs3_xm_xb vdd CMOSP w=100 l=2
+  ad=0 pd=0 as=1100 ps=222
M1124 xrc4l_qm xrc4l_xm_xb gnd Gnd CMOSN w=40 l=2
+  ad=880 pd=226 as=0 ps=0
M1125 xrc8_qm clkb xrc8_xm_x vdd CMOSP w=50 l=2
+  ad=2200 pd=466 as=1100 ps=244
M1126 vdd xcla_hi_p1 xcla_hi_xt32_nint vdd CMOSP w=25 l=2
+  ad=0 pd=0 as=1100 ps=288
M1127 vdd xcla_hi_g2 xcla_hi_xt30_nint vdd CMOSP w=25 l=2
+  ad=0 pd=0 as=550 ps=144
M1128 a2r clkb xra2_xs_x Gnd CMOSN w=20 l=2
+  ad=660 pd=164 as=440 ps=124
M1129 xrb5_qm xrb5_xm_xb gnd Gnd CMOSN w=40 l=2
+  ad=880 pd=226 as=0 ps=0
M1130 xrb3_qm clk xrb3_xs_x Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=440 ps=124
M1131 sum0 xrs0_xs_xb vdd vdd CMOSP w=100 l=2
+  ad=0 pd=0 as=0 ps=0
M1132 vdd xrs2_xs_x xrs2_xs_xb vdd CMOSP w=100 l=2
+  ad=0 pd=0 as=1100 ps=222
M1133 xcla_lo_xc3_nint xcla_lo_g2 a_1341_1449# vdd CMOSP w=100 l=2
+  ad=1100 pd=222 as=800 ps=216
M1134 a6r xra6_xs_xb gnd Gnd CMOSN w=40 l=2
+  ad=660 pd=164 as=0 ps=0
M1135 gnd xcla_hi_g0 a_1971_1594# Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=160 ps=56
M1136 gnd xcla_lo_g0 a_981_1149# Gnd CMOSN w=30 l=2
+  ad=0 pd=0 as=240 ps=76
M1137 xrb3_qm clkb xrb3_xm_x vdd CMOSP w=50 l=2
+  ad=2200 pd=466 as=1100 ps=244
M1138 xrs7_qm clkb xrs7_xs_x vdd CMOSP w=50 l=2
+  ad=2200 pd=466 as=1100 ps=244
M1139 a_2691_1594# xcla_hi_p1 a_2681_1594# Gnd CMOSN w=40 l=2
+  ad=320 pd=96 as=320 ps=96
M1140 xcla_lo_xc1_nint xcla_lo_g0 gnd Gnd CMOSN w=10 l=2
+  ad=220 pd=84 as=0 ps=0
M1141 sum5 clk xrs5_xs_x vdd CMOSP w=50 l=2
+  ad=1650 pd=344 as=1100 ps=244
M1142 sum6 xrs6_xs_xb gnd Gnd CMOSN w=40 l=2
+  ad=660 pd=164 as=0 ps=0
M1143 xcla_hi_c2 xcla_hi_xs2_ab hsum2 Gnd CMOSN w=20 l=2
+  ad=440 pd=124 as=660 ps=186
M1144 b0r xcla_lo_xp0_ab xcla_lo_p0 Gnd CMOSN w=40 l=2
+  ad=1100 pd=266 as=880 ps=204
M1145 vdd xrs0_xm_x xrs0_xm_xb vdd CMOSP w=100 l=2
+  ad=0 pd=0 as=1100 ps=222
M1146 xrb4_qm clk xrb4_xs_x Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=440 ps=124
M1147 xcla_hi_xt33_nint xcla_hi_p3 vdd vdd CMOSP w=25 l=2
+  ad=1375 pd=360 as=0 ps=0
M1148 xcla_hi_t30 xcla_hi_xt30_nint gnd Gnd CMOSN w=40 l=2
+  ad=440 pd=102 as=0 ps=0
M1149 gnd xcla_hi_t32 xcla_hi_xc4_nint Gnd CMOSN w=10 l=2
+  ad=0 pd=0 as=0 ps=0
M1150 b0r xrb0_xs_xb gnd Gnd CMOSN w=40 l=2
+  ad=0 pd=0 as=0 ps=0
M1151 a7r xra7_xs_xb gnd Gnd CMOSN w=40 l=2
+  ad=660 pd=164 as=0 ps=0
M1152 vdd xrm_xs_x xrm_xs_xb vdd CMOSP w=100 l=2
+  ad=0 pd=0 as=1100 ps=222
M1153 xrb4_qm clkb xrb4_xm_x vdd CMOSP w=50 l=2
+  ad=2200 pd=466 as=1100 ps=244
M1154 xcla_hi_xt10_nint xcla_hi_p1 vdd vdd CMOSP w=25 l=2
+  ad=550 pd=144 as=0 ps=0
M1155 xrb6_qm xrb6_xm_xb gnd Gnd CMOSN w=40 l=2
+  ad=0 pd=0 as=0 ps=0
M1156 a_2401_1594# xcla_hi_p2 xcla_hi_xt20_nint Gnd CMOSN w=20 l=2
+  ad=160 pd=56 as=220 ps=62
M1157 vdd xcla_lo_xt20_nint xcla_lo_t20 vdd CMOSP w=100 l=2
+  ad=0 pd=0 as=1100 ps=222
M1158 xcla_lo_xp3_bb b3r vdd vdd CMOSP w=50 l=2
+  ad=0 pd=0 as=0 ps=0
M1159 xrb3_qm clk xrb3_xm_x Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=440 ps=124
M1160 xcla_lo_xp2_bb xcla_lo_xp2_ab xcla_lo_p2 vdd CMOSP w=100 l=2
+  ad=1650 pd=344 as=2200 ps=444
M1161 xcla_lo_c1 xcla_lo_xs1_ab lsum1 Gnd CMOSN w=20 l=2
+  ad=440 pd=124 as=0 ps=0
M1162 cin_hi xcla_hi_p0 hsum0 vdd CMOSP w=50 l=2
+  ad=1650 pd=344 as=0 ps=0
M1163 vdd cin_hi xcla_hi_xt22_nint vdd CMOSP w=25 l=2
+  ad=0 pd=0 as=0 ps=0
M1164 vdd xcla_lo_g0 xcla_lo_xt32_nint vdd CMOSP w=25 l=2
+  ad=0 pd=0 as=0 ps=0
M1165 a7_in clkb xra7_xm_x Gnd CMOSN w=20 l=2
+  ad=220 pd=62 as=440 ps=124
M1166 xrs2_xm_xb xrs2_xm_x gnd Gnd CMOSN w=40 l=2
+  ad=440 pd=102 as=0 ps=0
M1167 b1r xrb1_xs_xb gnd Gnd CMOSN w=40 l=2
+  ad=0 pd=0 as=0 ps=0
M1168 xcla_lo_xg0_nint a0r a_2661_714# Gnd CMOSN w=20 l=2
+  ad=220 pd=62 as=160 ps=56
M1169 mode_in clk xrm_xm_x vdd CMOSP w=50 l=2
+  ad=550 pd=122 as=1100 ps=244
M1170 xcla_hi_xp3_ab a7r gnd Gnd CMOSN w=20 l=2
+  ad=220 pd=62 as=0 ps=0
M1171 gnd b6r a_1501_1594# Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1172 xrci_qm xrci_xm_xb gnd Gnd CMOSN w=40 l=2
+  ad=0 pd=0 as=0 ps=0
M1173 xrb7_qm xrb7_xm_xb gnd Gnd CMOSN w=40 l=2
+  ad=0 pd=0 as=0 ps=0
M1174 xrb4_qm clk xrb4_xm_x Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=440 ps=124
M1175 xcla_lo_c1 xcla_lo_xc1_nint vdd vdd CMOSP w=50 l=2
+  ad=1100 pd=244 as=0 ps=0
M1176 a0r xra0_xs_xb gnd Gnd CMOSN w=40 l=2
+  ad=660 pd=164 as=0 ps=0
M1177 a6r clk xra6_xs_x vdd CMOSP w=50 l=2
+  ad=1650 pd=344 as=1100 ps=244
M1178 b6r xcla_hi_xp2_ab xcla_hi_p2 Gnd CMOSN w=40 l=2
+  ad=1100 pd=266 as=880 ps=204
M1179 clow xcla_lo_xc4_nint vdd vdd CMOSP w=50 l=2
+  ad=1100 pd=244 as=0 ps=0
M1180 a_851_1149# xcla_lo_p2 xcla_lo_xt20_nint Gnd CMOSN w=20 l=2
+  ad=160 pd=56 as=220 ps=62
M1181 xcla_hi_xs1_bb xcla_hi_c1 vdd vdd CMOSP w=25 l=2
+  ad=825 pd=194 as=0 ps=0
M1182 xcla_hi_t11 xcla_hi_xt11_nint gnd Gnd CMOSN w=40 l=2
+  ad=440 pd=102 as=0 ps=0
M1183 a5_in clkb xra5_xm_x Gnd CMOSN w=20 l=2
+  ad=220 pd=62 as=440 ps=124
M1184 sum3 xrs3_xs_xb vdd vdd CMOSP w=100 l=2
+  ad=0 pd=0 as=0 ps=0
M1185 vdd xcla_lo_p3 xcla_lo_xs3_ab vdd CMOSP w=25 l=2
+  ad=0 pd=0 as=275 ps=72
M1186 gnd clk clkb Gnd CMOSN w=40 l=2
+  ad=0 pd=0 as=4400 ps=1020
M1187 xra3_xs_xb xra3_xs_x gnd Gnd CMOSN w=40 l=2
+  ad=440 pd=102 as=0 ps=0
M1188 lsum2 clk xrs2_xm_x vdd CMOSP w=50 l=2
+  ad=1650 pd=366 as=1100 ps=244
M1189 hsum1 clkb xrs5_xm_x Gnd CMOSN w=20 l=2
+  ad=660 pd=186 as=440 ps=124
M1190 vdd xcla_lo_p1 xcla_lo_xt22_nint vdd CMOSP w=25 l=2
+  ad=0 pd=0 as=0 ps=0
M1191 xrs4_xm_xb xrs4_xm_x gnd Gnd CMOSN w=40 l=2
+  ad=440 pd=102 as=0 ps=0
M1192 xrs0_qm clkb xrs0_xm_x vdd CMOSP w=50 l=2
+  ad=2200 pd=466 as=0 ps=0
M1193 xrs3_qm clk xrs3_xm_x Gnd CMOSN w=20 l=2
+  ad=880 pd=226 as=440 ps=124
M1194 a_381_2079# xcla_hi_p3 xcla_hi_xt32_nint Gnd CMOSN w=40 l=2
+  ad=0 pd=0 as=440 ps=102
M1195 b2r xrb2_xs_xb gnd Gnd CMOSN w=40 l=2
+  ad=1100 pd=266 as=0 ps=0
M1196 b1_in clkb xrb1_xm_x Gnd CMOSN w=20 l=2
+  ad=220 pd=62 as=440 ps=124
M1197 b0_in clkb xrb0_xm_x Gnd CMOSN w=20 l=2
+  ad=220 pd=62 as=440 ps=124
M1198 xrs2_qm xrs2_xm_xb gnd Gnd CMOSN w=40 l=2
+  ad=880 pd=226 as=0 ps=0
M1199 xcla_hi_xc1_nint xcla_hi_g0 gnd Gnd CMOSN w=10 l=2
+  ad=220 pd=84 as=0 ps=0
M1200 gnd xcla_lo_t22 xcla_lo_xc3_nint Gnd CMOSN w=10 l=2
+  ad=0 pd=0 as=0 ps=0
M1201 xrb6_qm clk xrb6_xs_x Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=440 ps=124
M1202 b4r a4r xcla_hi_p0 vdd CMOSP w=100 l=2
+  ad=2750 pd=566 as=0 ps=0
M1203 a_1131_1149# xcla_lo_p2 xcla_lo_xt22_nint Gnd CMOSN w=40 l=2
+  ad=0 pd=0 as=440 ps=102
M1204 xrm_qm xrm_xm_xb gnd Gnd CMOSN w=40 l=2
+  ad=0 pd=0 as=0 ps=0
M1205 xrb5_qm clk xrb5_xm_x Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=440 ps=124
M1206 a7r clk xra7_xs_x vdd CMOSP w=50 l=2
+  ad=1650 pd=344 as=1100 ps=244
M1207 xcla_hi_c2 xcla_hi_xc2_nint vdd vdd CMOSP w=50 l=2
+  ad=1100 pd=244 as=0 ps=0
M1208 b0r clk xrb0_xs_x vdd CMOSP w=50 l=2
+  ad=2750 pd=566 as=1100 ps=244
M1209 xcla_hi_xg2_nint a6r vdd vdd CMOSP w=25 l=2
+  ad=550 pd=144 as=0 ps=0
M1210 gnd cir a_551_1149# Gnd CMOSN w=30 l=2
+  ad=0 pd=0 as=240 ps=76
M1211 a6r clkb xra6_xs_x Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=440 ps=124
M1212 xcla_lo_xs0_bb xcla_lo_p0 lsum0 Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=660 ps=186
M1213 hsum1 clk xrs5_xm_x vdd CMOSP w=50 l=2
+  ad=0 pd=0 as=1100 ps=244
M1214 xrs4_qm xrs4_xm_xb gnd Gnd CMOSN w=40 l=2
+  ad=880 pd=226 as=0 ps=0
M1215 xrs3_qm clkb xrs3_xm_x vdd CMOSP w=50 l=2
+  ad=2200 pd=466 as=1100 ps=244
M1216 a1_in clkb xra1_xm_x Gnd CMOSN w=20 l=2
+  ad=220 pd=62 as=440 ps=124
M1217 b2_in clkb xrb2_xm_x Gnd CMOSN w=20 l=2
+  ad=220 pd=62 as=440 ps=124
M1218 a4r xra4_xs_xb gnd Gnd CMOSN w=40 l=2
+  ad=660 pd=164 as=0 ps=0
M1219 xcla_lo_g0 xcla_lo_xg0_nint gnd Gnd CMOSN w=40 l=2
+  ad=440 pd=102 as=0 ps=0
M1220 vdd xcla_lo_xt22_nint xcla_lo_t22 vdd CMOSP w=100 l=2
+  ad=0 pd=0 as=1100 ps=222
M1221 a_821_2344# xcla_hi_t32 a_811_2344# vdd CMOSP w=125 l=2
+  ad=0 pd=0 as=1000 ps=266
M1222 clkb clk gnd Gnd CMOSN w=40 l=2
+  ad=0 pd=0 as=0 ps=0
M1223 xcla_hi_g2 xcla_hi_xg2_nint gnd Gnd CMOSN w=40 l=2
+  ad=440 pd=102 as=0 ps=0
M1224 xra3_qm clkb xra3_xs_x vdd CMOSP w=50 l=2
+  ad=2200 pd=466 as=1100 ps=244
M1225 xrci_qm clk xrci_xs_x Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=440 ps=124
M1226 xrb7_qm clk xrb7_xs_x Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=440 ps=124
M1227 xcla_hi_xg0_nint a4r a_1251_1594# Gnd CMOSN w=20 l=2
+  ad=220 pd=62 as=160 ps=56
M1228 vdd b3r xcla_lo_xg3_nint vdd CMOSP w=25 l=2
+  ad=0 pd=0 as=0 ps=0
M1229 xra2_xm_xb xra2_xm_x gnd Gnd CMOSN w=40 l=2
+  ad=440 pd=102 as=0 ps=0
M1230 xcla_lo_t30 xcla_lo_xt30_nint gnd Gnd CMOSN w=40 l=2
+  ad=440 pd=102 as=0 ps=0
M1231 b1r clk xrb1_xs_x vdd CMOSP w=50 l=2
+  ad=2750 pd=566 as=1100 ps=244
M1232 a_2911_714# a2r xcla_lo_xg2_nint Gnd CMOSN w=20 l=2
+  ad=160 pd=56 as=220 ps=62
M1233 xcla_hi_xp0_ab a4r vdd vdd CMOSP w=50 l=2
+  ad=550 pd=122 as=0 ps=0
M1234 a7r clkb xra7_xs_x Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=440 ps=124
M1235 vdd xrb7_xm_x xrb7_xm_xb vdd CMOSP w=100 l=2
+  ad=0 pd=0 as=1100 ps=222
M1236 xra4_qm xra4_xm_xb vdd vdd CMOSP w=100 l=2
+  ad=2200 pd=466 as=0 ps=0
M1237 b0r clkb xrb0_xs_x Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=440 ps=124
M1238 vdd a1r xcla_lo_xp1_ab vdd CMOSP w=50 l=2
+  ad=0 pd=0 as=550 ps=122
M1239 gnd xcla_hi_g1 a_2401_1594# Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1240 xrb3_xm_xb xrb3_xm_x gnd Gnd CMOSN w=40 l=2
+  ad=440 pd=102 as=0 ps=0
M1241 xcla_lo_xg2_nint a2r vdd vdd CMOSP w=25 l=2
+  ad=550 pd=144 as=0 ps=0
M1242 gnd xcla_lo_t30 xcla_lo_xc4_nint Gnd CMOSN w=10 l=2
+  ad=0 pd=0 as=550 ps=210
M1243 xrc8_qm xrc8_xm_xb vdd vdd CMOSP w=100 l=2
+  ad=0 pd=0 as=0 ps=0
M1244 xrc4l_qm clk xrc4l_xs_x Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=440 ps=124
M1245 xrc8_xs_xb xrc8_xs_x gnd Gnd CMOSN w=40 l=2
+  ad=440 pd=102 as=0 ps=0
M1246 gnd xcla_hi_t30 xcla_hi_xc4_nint Gnd CMOSN w=10 l=2
+  ad=0 pd=0 as=0 ps=0
M1247 xrb3_qm xrb3_xm_xb vdd vdd CMOSP w=100 l=2
+  ad=0 pd=0 as=0 ps=0
M1248 sum7 clkb xrs7_xs_x Gnd CMOSN w=20 l=2
+  ad=660 pd=164 as=0 ps=0
M1249 vdd xcla_lo_g0 xcla_lo_xt21_nint vdd CMOSP w=25 l=2
+  ad=0 pd=0 as=0 ps=0
M1250 vdd xcla_hi_xt30_nint xcla_hi_t30 vdd CMOSP w=100 l=2
+  ad=0 pd=0 as=1100 ps=222
M1251 gnd xcla_hi_g1 a_231_2079# Gnd CMOSN w=30 l=2
+  ad=0 pd=0 as=240 ps=76
M1252 xra4_qm clkb xra4_xs_x vdd CMOSP w=50 l=2
+  ad=0 pd=0 as=1100 ps=244
M1253 xrm_qm clk xrm_xs_x Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=440 ps=124
M1254 vdd a7r xcla_hi_xp3_ab vdd CMOSP w=50 l=2
+  ad=0 pd=0 as=550 ps=122
M1255 vdd xcla_lo_p2 xcla_lo_xs2_ab vdd CMOSP w=25 l=2
+  ad=0 pd=0 as=275 ps=72
M1256 a5r clkb xra5_xs_x Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=440 ps=124
M1257 a_1651_1149# xcla_lo_p2 a_1641_1149# Gnd CMOSN w=30 l=2
+  ad=0 pd=0 as=240 ps=76
M1258 a_1741_1594# xcla_hi_p0 xcla_hi_xt00_nint Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=220 ps=62
M1259 moder clk xrm_xs_x vdd CMOSP w=50 l=2
+  ad=1650 pd=344 as=0 ps=0
M1260 xcla_hi_xp0_bb b4r vdd vdd CMOSP w=50 l=2
+  ad=0 pd=0 as=0 ps=0
M1261 xcla_lo_c2 xcla_lo_p2 lsum2 vdd CMOSP w=50 l=2
+  ad=0 pd=0 as=0 ps=0
M1262 xra5_qm xra5_xm_xb vdd vdd CMOSP w=100 l=2
+  ad=2200 pd=466 as=0 ps=0
M1263 b1r clkb xrb1_xs_x Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=440 ps=124
M1264 b2r a2r xcla_lo_p2 vdd CMOSP w=100 l=2
+  ad=2750 pd=566 as=0 ps=0
M1265 xrb6_qm clkb xrb6_xs_x vdd CMOSP w=50 l=2
+  ad=2200 pd=466 as=1100 ps=244
M1266 sum5 xrs5_xs_xb vdd vdd CMOSP w=100 l=2
+  ad=0 pd=0 as=0 ps=0
M1267 vdd xrs7_xs_x xrs7_xs_xb vdd CMOSP w=100 l=2
+  ad=0 pd=0 as=1100 ps=222
M1268 hsum3 clkb xrs7_xm_x Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=440 ps=124
M1269 a_421_1149# xcla_lo_p1 xcla_lo_xt10_nint Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=220 ps=62
M1270 xra3_qm xra3_xm_xb gnd Gnd CMOSN w=40 l=2
+  ad=0 pd=0 as=0 ps=0
M1271 xrb4_xm_xb xrb4_xm_x gnd Gnd CMOSN w=40 l=2
+  ad=440 pd=102 as=0 ps=0
M1272 a_2031_1149# xcla_lo_p0 a_2021_1149# Gnd CMOSN w=50 l=2
+  ad=0 pd=0 as=400 ps=116
M1273 xrs6_xm_xb xrs6_xm_x gnd Gnd CMOSN w=40 l=2
+  ad=440 pd=102 as=0 ps=0
M1274 xcla_hi_xp0_bb b4r gnd Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1275 xrs5_qm clk xrs5_xm_x Gnd CMOSN w=20 l=2
+  ad=880 pd=226 as=0 ps=0
M1276 vdd xcla_hi_p1 xcla_hi_xt22_nint vdd CMOSP w=25 l=2
+  ad=0 pd=0 as=0 ps=0
M1277 xrc4l_qm clkb xrc4l_xs_x vdd CMOSP w=50 l=2
+  ad=2200 pd=466 as=1100 ps=244
M1278 xcla_hi_xt20_nint xcla_hi_p2 vdd vdd CMOSP w=25 l=2
+  ad=550 pd=144 as=0 ps=0
M1279 cout xrc8_xs_xb gnd Gnd CMOSN w=40 l=2
+  ad=660 pd=164 as=0 ps=0
M1280 sum7 clk xrs7_xs_x vdd CMOSP w=50 l=2
+  ad=1650 pd=344 as=0 ps=0
M1281 vdd xcla_hi_p2 xcla_hi_xt31_nint vdd CMOSP w=25 l=2
+  ad=0 pd=0 as=0 ps=0
M1282 xrb4_qm xrb4_xm_xb vdd vdd CMOSP w=100 l=2
+  ad=0 pd=0 as=0 ps=0
M1283 lsum3 clkb xrs3_xm_x Gnd CMOSN w=20 l=2
+  ad=660 pd=186 as=0 ps=0
M1284 vdd xcla_hi_p0 xcla_hi_xt33_nint vdd CMOSP w=25 l=2
+  ad=0 pd=0 as=0 ps=0
M1285 sum2 clkb xrs2_xs_x Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=440 ps=124
M1286 vdd xcla_lo_p2 xcla_lo_xt32_nint vdd CMOSP w=25 l=2
+  ad=0 pd=0 as=0 ps=0
M1287 vdd clk clkb vdd CMOSP w=100 l=2
+  ad=0 pd=0 as=11000 ps=2220
M1288 vdd xcla_hi_xg3_nint xcla_hi_g3 vdd CMOSP w=100 l=2
+  ad=0 pd=0 as=1100 ps=222
M1289 xcla_lo_xt30_nint xcla_lo_p3 vdd vdd CMOSP w=25 l=2
+  ad=550 pd=144 as=0 ps=0
M1290 xra5_qm clkb xra5_xs_x vdd CMOSP w=50 l=2
+  ad=0 pd=0 as=1100 ps=244
M1291 vdd xrs2_xm_x xrs2_xm_xb vdd CMOSP w=100 l=2
+  ad=0 pd=0 as=1100 ps=222
M1292 b2r clkb xrb2_xs_x Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=440 ps=124
M1293 xcla_hi_t20 xcla_hi_xt20_nint gnd Gnd CMOSN w=40 l=2
+  ad=440 pd=102 as=0 ps=0
M1294 gnd xcla_lo_t11 xcla_lo_xc2_nint Gnd CMOSN w=10 l=2
+  ad=0 pd=0 as=0 ps=0
M1295 a1r clkb xra1_xs_x Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=440 ps=124
M1296 xrb5_xm_xb xrb5_xm_x gnd Gnd CMOSN w=40 l=2
+  ad=440 pd=102 as=0 ps=0
M1297 hsum3 clk xrs7_xm_x vdd CMOSP w=50 l=2
+  ad=1650 pd=366 as=1100 ps=244
M1298 xrs5_qm clkb xrs5_xm_x vdd CMOSP w=50 l=2
+  ad=2200 pd=466 as=0 ps=0
M1299 xrs6_qm xrs6_xm_xb gnd Gnd CMOSN w=40 l=2
+  ad=880 pd=226 as=0 ps=0
M1300 xra4_qm clkb xra4_xm_x vdd CMOSP w=50 l=2
+  ad=0 pd=0 as=1100 ps=244
M1301 xra6_xs_xb xra6_xs_x gnd Gnd CMOSN w=40 l=2
+  ad=440 pd=102 as=0 ps=0
M1302 xrs0_qm clk xrs0_xm_x Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=440 ps=124
M1303 xcla_hi_xs3_ab xcla_hi_p3 gnd Gnd CMOSN w=10 l=2
+  ad=110 pd=42 as=0 ps=0
M1304 xrb5_qm xrb5_xm_xb vdd vdd CMOSP w=100 l=2
+  ad=0 pd=0 as=0 ps=0
M1305 lsum3 clk xrs3_xm_x vdd CMOSP w=50 l=2
+  ad=1650 pd=366 as=0 ps=0
M1306 xcla_hi_c1 xcla_hi_xs1_ab hsum1 Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1307 a6r xra6_xs_xb vdd vdd CMOSP w=100 l=2
+  ad=0 pd=0 as=0 ps=0
M1308 vdd xcla_lo_xt32_nint xcla_lo_t32 vdd CMOSP w=100 l=2
+  ad=0 pd=0 as=1100 ps=222
M1309 gnd xcla_lo_t20 xcla_lo_xc3_nint Gnd CMOSN w=10 l=2
+  ad=0 pd=0 as=0 ps=0
M1310 a1_in clk xra1_xm_x vdd CMOSP w=50 l=2
+  ad=550 pd=122 as=1100 ps=244
M1311 a0_in clk xra0_xm_x vdd CMOSP w=50 l=2
+  ad=550 pd=122 as=1100 ps=244
M1312 xrb3_qm clkb xrb3_xs_x vdd CMOSP w=50 l=2
+  ad=0 pd=0 as=1100 ps=244
M1313 a_2891_1934# xcla_hi_t20 a_2881_1934# vdd CMOSP w=100 l=2
+  ad=0 pd=0 as=800 ps=216
M1314 vdd xrm_xm_x xrm_xm_xb vdd CMOSP w=100 l=2
+  ad=0 pd=0 as=1100 ps=222
M1315 vdd cin_hi xcla_hi_xt00_nint vdd CMOSP w=25 l=2
+  ad=0 pd=0 as=0 ps=0
M1316 a_701_1474# xcla_lo_t10 a_691_1474# vdd CMOSP w=75 l=2
+  ad=600 pd=166 as=600 ps=166
M1317 a_2791_714# a1r xcla_lo_xg1_nint Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=220 ps=62
M1318 xcla_lo_xp1_ab a1r gnd Gnd CMOSN w=20 l=2
+  ad=220 pd=62 as=0 ps=0
M1319 a_2251_1424# xcla_lo_t31 a_2241_1424# vdd CMOSP w=125 l=2
+  ad=0 pd=0 as=1000 ps=266
M1320 b7r xrb7_xs_xb vdd vdd CMOSP w=100 l=2
+  ad=0 pd=0 as=0 ps=0
M1321 xcla_lo_xs2_ab xcla_lo_p2 gnd Gnd CMOSN w=10 l=2
+  ad=110 pd=42 as=0 ps=0
M1322 xcla_lo_xs1_bb xcla_lo_xs1_ab lsum1 vdd CMOSP w=50 l=2
+  ad=825 pd=194 as=1650 ps=366
M1323 a0r xra0_xs_xb vdd vdd CMOSP w=100 l=2
+  ad=1650 pd=344 as=0 ps=0
M1324 xcla_lo_xp2_bb b2r vdd vdd CMOSP w=50 l=2
+  ad=0 pd=0 as=0 ps=0
M1325 xcla_lo_xp1_bb xcla_lo_xp1_ab xcla_lo_p1 vdd CMOSP w=100 l=2
+  ad=1650 pd=344 as=2200 ps=444
M1326 cir xcla_lo_xs0_ab lsum0 Gnd CMOSN w=20 l=2
+  ad=880 pd=226 as=0 ps=0
M1327 xcla_lo_t20 xcla_lo_xt20_nint gnd Gnd CMOSN w=40 l=2
+  ad=440 pd=102 as=0 ps=0
M1328 a1r xra1_xs_xb vdd vdd CMOSP w=100 l=2
+  ad=1650 pd=344 as=0 ps=0
M1329 xra5_qm clkb xra5_xm_x vdd CMOSP w=50 l=2
+  ad=0 pd=0 as=1100 ps=244
M1330 a0_in clkb xra0_xm_x Gnd CMOSN w=20 l=2
+  ad=220 pd=62 as=0 ps=0
M1331 gnd xcla_hi_t10 xcla_hi_xc2_nint Gnd CMOSN w=10 l=2
+  ad=0 pd=0 as=330 ps=126
M1332 xrb0_xs_xb xrb0_xs_x gnd Gnd CMOSN w=40 l=2
+  ad=440 pd=102 as=0 ps=0
M1333 xra7_xs_xb xra7_xs_x gnd Gnd CMOSN w=40 l=2
+  ad=440 pd=102 as=0 ps=0
M1334 xcla_hi_xs0_ab xcla_hi_p0 vdd vdd CMOSP w=25 l=2
+  ad=275 pd=72 as=0 ps=0
M1335 xcla_hi_xs3_bb xcla_hi_c3 gnd Gnd CMOSN w=10 l=2
+  ad=330 pd=104 as=0 ps=0
M1336 vdd xcla_hi_g0 xcla_hi_xt21_nint vdd CMOSP w=25 l=2
+  ad=0 pd=0 as=825 ps=216
M1337 a7r xra7_xs_xb vdd vdd CMOSP w=100 l=2
+  ad=0 pd=0 as=0 ps=0
M1338 xrb6_xm_xb xrb6_xm_x gnd Gnd CMOSN w=40 l=2
+  ad=440 pd=102 as=0 ps=0
M1339 b0r xrb0_xs_xb vdd vdd CMOSP w=100 l=2
+  ad=0 pd=0 as=0 ps=0
M1340 a_101_2079# xcla_hi_p3 xcla_hi_xt30_nint Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=220 ps=62
M1341 xrs2_qm clk xrs2_xs_x Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1342 vdd xcla_lo_g1 xcla_lo_xt31_nint vdd CMOSP w=25 l=2
+  ad=0 pd=0 as=825 ps=216
M1343 xrs1_xs_xb xrs1_xs_x gnd Gnd CMOSN w=40 l=2
+  ad=440 pd=102 as=0 ps=0
M1344 a2_in clk xra2_xm_x vdd CMOSP w=50 l=2
+  ad=550 pd=122 as=1100 ps=244
M1345 xrb4_qm clkb xrb4_xs_x vdd CMOSP w=50 l=2
+  ad=0 pd=0 as=1100 ps=244
M1346 xcla_hi_xp3_bb xcla_hi_xp3_ab xcla_hi_p3 vdd CMOSP w=100 l=2
+  ad=1650 pd=344 as=2200 ps=444
M1347 xcla_hi_xp3_bb a7r xcla_hi_p3 Gnd CMOSN w=40 l=2
+  ad=660 pd=164 as=880 ps=204
M1348 a_1341_1449# xcla_lo_t20 a_1331_1449# vdd CMOSP w=100 l=2
+  ad=0 pd=0 as=800 ps=216
M1349 xrci_qm clkb xrci_xs_x vdd CMOSP w=50 l=2
+  ad=0 pd=0 as=1100 ps=244
M1350 a_1971_1594# xcla_hi_p1 xcla_hi_xt10_nint Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=220 ps=62
M1351 xcla_lo_xp3_ab a3r gnd Gnd CMOSN w=20 l=2
+  ad=220 pd=62 as=0 ps=0
M1352 vdd xcla_lo_p1 xcla_lo_xt33_nint vdd CMOSP w=25 l=2
+  ad=0 pd=0 as=1375 ps=360
M1353 a_2681_1594# xcla_hi_p2 xcla_hi_xt22_nint Gnd CMOSN w=40 l=2
+  ad=0 pd=0 as=440 ps=102
M1354 a_981_1149# xcla_lo_p1 a_971_1149# Gnd CMOSN w=30 l=2
+  ad=0 pd=0 as=240 ps=76
M1355 a2r xra2_xs_xb vdd vdd CMOSP w=100 l=2
+  ad=1650 pd=344 as=0 ps=0
M1356 b5r xcla_hi_xp1_ab xcla_hi_p1 Gnd CMOSN w=40 l=2
+  ad=1100 pd=266 as=880 ps=204
M1357 xrb1_xs_xb xrb1_xs_x gnd Gnd CMOSN w=40 l=2
+  ad=440 pd=102 as=0 ps=0
M1358 xcla_hi_xs0_bb cin_hi vdd vdd CMOSP w=25 l=2
+  ad=0 pd=0 as=0 ps=0
M1359 xrb7_qm clkb xrb7_xm_x vdd CMOSP w=50 l=2
+  ad=2200 pd=466 as=0 ps=0
M1360 xcla_lo_xs2_bb xcla_lo_p2 lsum2 Gnd CMOSN w=20 l=2
+  ad=330 pd=104 as=0 ps=0
M1361 xrs3_qm xrs3_xm_xb vdd vdd CMOSP w=100 l=2
+  ad=0 pd=0 as=0 ps=0
M1362 vdd xrs5_xm_x xrs5_xm_xb vdd CMOSP w=100 l=2
+  ad=0 pd=0 as=1100 ps=222
M1363 xrs1_qm clkb xrs1_xs_x vdd CMOSP w=50 l=2
+  ad=2200 pd=466 as=1100 ps=244
M1364 lsum0 clkb xrs0_xm_x Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1365 xrs4_qm clk xrs4_xs_x Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=440 ps=124
M1366 b1r xrb1_xs_xb vdd vdd CMOSP w=100 l=2
+  ad=0 pd=0 as=0 ps=0
M1367 xrci_xm_xb xrci_xm_x gnd Gnd CMOSN w=40 l=2
+  ad=440 pd=102 as=0 ps=0
M1368 xrb7_xm_xb xrb7_xm_x gnd Gnd CMOSN w=40 l=2
+  ad=440 pd=102 as=0 ps=0
M1369 xrs3_xs_xb xrs3_xs_x gnd Gnd CMOSN w=40 l=2
+  ad=440 pd=102 as=0 ps=0
M1370 gnd clk clkb Gnd CMOSN w=40 l=2
+  ad=0 pd=0 as=0 ps=0
M1371 sum1 xrs1_xs_xb gnd Gnd CMOSN w=40 l=2
+  ad=660 pd=164 as=0 ps=0
M1372 a3_in clk xra3_xm_x vdd CMOSP w=50 l=2
+  ad=550 pd=122 as=1100 ps=244
M1373 sum2 xrs2_xs_xb vdd vdd CMOSP w=100 l=2
+  ad=1650 pd=344 as=0 ps=0
M1374 gnd cin_hi a_611_2079# Gnd CMOSN w=50 l=2
+  ad=0 pd=0 as=400 ps=116
M1375 a4_in clkb xra4_xm_x Gnd CMOSN w=20 l=2
+  ad=220 pd=62 as=0 ps=0
M1376 xcla_lo_xt20_nint xcla_lo_p2 vdd vdd CMOSP w=25 l=2
+  ad=550 pd=144 as=0 ps=0
M1377 a7_in clk xra7_xm_x vdd CMOSP w=50 l=2
+  ad=550 pd=122 as=1100 ps=244
M1378 xcla_lo_g1 xcla_lo_xg1_nint gnd Gnd CMOSN w=40 l=2
+  ad=440 pd=102 as=0 ps=0
M1379 xcla_hi_g0 xcla_hi_xg0_nint gnd Gnd CMOSN w=40 l=2
+  ad=440 pd=102 as=0 ps=0
M1380 xcla_lo_xt00_nint xcla_lo_p0 vdd vdd CMOSP w=25 l=2
+  ad=550 pd=144 as=0 ps=0
M1381 vdd clk clkb vdd CMOSP w=100 l=2
+  ad=0 pd=0 as=0 ps=0
M1382 vdd xcla_lo_xg3_nint xcla_lo_g3 vdd CMOSP w=100 l=2
+  ad=0 pd=0 as=1100 ps=222
M1383 vdd xra4_xm_x xra4_xm_xb vdd CMOSP w=100 l=2
+  ad=0 pd=0 as=1100 ps=222
M1384 xcla_lo_c3 xcla_lo_p3 lsum3 vdd CMOSP w=50 l=2
+  ad=0 pd=0 as=0 ps=0
M1385 gnd xcla_lo_t00 xcla_lo_xc1_nint Gnd CMOSN w=10 l=2
+  ad=0 pd=0 as=0 ps=0
M1386 xra5_xm_xb xra5_xm_x gnd Gnd CMOSN w=40 l=2
+  ad=440 pd=102 as=0 ps=0
M1387 xrb2_xs_xb xrb2_xs_x gnd Gnd CMOSN w=40 l=2
+  ad=440 pd=102 as=0 ps=0
M1388 xcla_hi_t10 xcla_hi_xt10_nint gnd Gnd CMOSN w=40 l=2
+  ad=440 pd=102 as=0 ps=0
M1389 xcla_lo_xp2_bb b2r gnd Gnd CMOSN w=20 l=2
+  ad=660 pd=164 as=0 ps=0
M1390 a1r clk xra1_xs_x vdd CMOSP w=50 l=2
+  ad=0 pd=0 as=1100 ps=244
M1391 a0r clk xra0_xs_x vdd CMOSP w=50 l=2
+  ad=0 pd=0 as=1100 ps=244
M1392 gnd xcla_lo_t33 xcla_lo_xc4_nint Gnd CMOSN w=10 l=2
+  ad=0 pd=0 as=0 ps=0
M1393 xrs4_qm clkb xrs4_xs_x vdd CMOSP w=50 l=2
+  ad=0 pd=0 as=1100 ps=244
M1394 xrm_xm_xb xrm_xm_x gnd Gnd CMOSN w=40 l=2
+  ad=440 pd=102 as=0 ps=0
M1395 sum3 xrs3_xs_xb gnd Gnd CMOSN w=40 l=2
+  ad=0 pd=0 as=0 ps=0
M1396 vdd xrb3_xm_x xrb3_xm_xb vdd CMOSP w=100 l=2
+  ad=0 pd=0 as=1100 ps=222
M1397 b2r xrb2_xs_xb vdd vdd CMOSP w=100 l=2
+  ad=0 pd=0 as=0 ps=0
M1398 vdd xcla_hi_p2 xcla_hi_xt33_nint vdd CMOSP w=25 l=2
+  ad=0 pd=0 as=0 ps=0
M1399 xrs0_qm xrs0_xm_xb vdd vdd CMOSP w=100 l=2
+  ad=0 pd=0 as=0 ps=0
M1400 gnd xcla_hi_t33 xcla_hi_xc4_nint Gnd CMOSN w=10 l=2
+  ad=0 pd=0 as=0 ps=0
M1401 vdd xcla_lo_xt21_nint xcla_lo_t21 vdd CMOSP w=100 l=2
+  ad=0 pd=0 as=1100 ps=222
M1402 a0r clkb xra0_xs_x Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=440 ps=124
M1403 b1_in clk xrb1_xm_x vdd CMOSP w=50 l=2
+  ad=550 pd=122 as=1100 ps=244
M1404 b0_in clk xrb0_xm_x vdd CMOSP w=50 l=2
+  ad=550 pd=122 as=1100 ps=244
M1405 xcla_hi_c1 xcla_hi_xc1_nint vdd vdd CMOSP w=50 l=2
+  ad=0 pd=0 as=0 ps=0
M1406 gnd b5r a_1381_1594# Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=160 ps=56
M1407 xcla_lo_t22 xcla_lo_xt22_nint gnd Gnd CMOSN w=40 l=2
+  ad=440 pd=102 as=0 ps=0
M1408 moder xrm_xs_xb vdd vdd CMOSP w=100 l=2
+  ad=0 pd=0 as=0 ps=0
M1409 xcla_hi_t00 xcla_hi_xt00_nint gnd Gnd CMOSN w=40 l=2
+  ad=440 pd=102 as=0 ps=0
M1410 vdd xra5_xm_x xra5_xm_xb vdd CMOSP w=100 l=2
+  ad=0 pd=0 as=1100 ps=222
M1411 gnd clk clkb Gnd CMOSN w=40 l=2
+  ad=0 pd=0 as=0 ps=0
M1412 a_2101_1594# xcla_hi_p0 a_2091_1594# Gnd CMOSN w=30 l=2
+  ad=240 pd=76 as=240 ps=76
M1413 xcla_lo_xp0_bb a0r xcla_lo_p0 Gnd CMOSN w=40 l=2
+  ad=0 pd=0 as=0 ps=0
M1414 a2r clk xra2_xs_x vdd CMOSP w=50 l=2
+  ad=0 pd=0 as=1100 ps=244
M1415 a3r xra3_xs_xb gnd Gnd CMOSN w=40 l=2
+  ad=660 pd=164 as=0 ps=0
M1416 vdd xrb6_xs_x xrb6_xs_xb vdd CMOSP w=100 l=2
+  ad=0 pd=0 as=1100 ps=222
M1417 gnd xcla_hi_g0 a_2531_1594# Gnd CMOSN w=30 l=2
+  ad=0 pd=0 as=240 ps=76
M1418 xcla_lo_xc2_nint xcla_lo_g1 a_701_1474# vdd CMOSP w=75 l=2
+  ad=825 pd=172 as=0 ps=0
M1419 xcla_lo_t10 xcla_lo_xt10_nint gnd Gnd CMOSN w=40 l=2
+  ad=440 pd=102 as=0 ps=0
M1420 xra2_qm clk xra2_xs_x Gnd CMOSN w=20 l=2
+  ad=880 pd=226 as=0 ps=0
M1421 vdd xrc4l_xs_x xrc4l_xs_xb vdd CMOSP w=100 l=2
+  ad=0 pd=0 as=1100 ps=222
M1422 xcla_lo_xs3_bb xcla_lo_c3 vdd vdd CMOSP w=25 l=2
+  ad=825 pd=194 as=0 ps=0
M1423 xra1_xm_xb xra1_xm_x gnd Gnd CMOSN w=40 l=2
+  ad=440 pd=102 as=0 ps=0
M1424 vdd xrb4_xm_x xrb4_xm_xb vdd CMOSP w=100 l=2
+  ad=0 pd=0 as=1100 ps=222
M1425 clow clkb xrc4l_xm_x Gnd CMOSN w=20 l=2
+  ad=440 pd=124 as=440 ps=124
M1426 xrc8_xm_xb xrc8_xm_x gnd Gnd CMOSN w=40 l=2
+  ad=440 pd=102 as=0 ps=0
M1427 vdd xcla_hi_xg1_nint xcla_hi_g1 vdd CMOSP w=100 l=2
+  ad=0 pd=0 as=1100 ps=222
M1428 b2_in clk xrb2_xm_x vdd CMOSP w=50 l=2
+  ad=550 pd=122 as=1100 ps=244
M1429 vdd xcla_lo_p1 xcla_lo_xs1_ab vdd CMOSP w=25 l=2
+  ad=0 pd=0 as=275 ps=72
M1430 xrm_qm clkb xrm_xm_x vdd CMOSP w=50 l=2
+  ad=0 pd=0 as=0 ps=0
M1431 xcla_hi_xg1_nint a5r vdd vdd CMOSP w=25 l=2
+  ad=0 pd=0 as=0 ps=0
M1432 xcla_hi_xc2_nint xcla_hi_g1 a_2251_1959# vdd CMOSP w=75 l=2
+  ad=825 pd=172 as=600 ps=166
M1433 xcla_lo_c1 xcla_lo_p1 lsum1 vdd CMOSP w=50 l=2
+  ad=0 pd=0 as=0 ps=0
M1434 xcla_lo_xp2_bb a2r xcla_lo_p2 Gnd CMOSN w=40 l=2
+  ad=0 pd=0 as=880 ps=204
M1435 b1r a1r xcla_lo_p1 vdd CMOSP w=100 l=2
+  ad=0 pd=0 as=0 ps=0
M1436 a_551_1149# xcla_lo_p0 a_541_1149# Gnd CMOSN w=30 l=2
+  ad=0 pd=0 as=240 ps=76
M1437 b6_in clk xrb6_xm_x vdd CMOSP w=50 l=2
+  ad=550 pd=122 as=1100 ps=244
M1438 vdd xrs7_xm_x xrs7_xm_xb vdd CMOSP w=100 l=2
+  ad=0 pd=0 as=1100 ps=222
M1439 xrs6_qm clk xrs6_xs_x Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=440 ps=124
M1440 modeb moder gnd Gnd CMOSN w=10 l=2
+  ad=110 pd=42 as=0 ps=0
M1441 xrs5_xs_xb xrs5_xs_x gnd Gnd CMOSN w=40 l=2
+  ad=440 pd=102 as=0 ps=0
M1442 a4r clkb xra4_xs_x Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=440 ps=124
M1443 vdd xrb5_xm_x xrb5_xm_xb vdd CMOSP w=100 l=2
+  ad=0 pd=0 as=1100 ps=222
M1444 xrb5_qm clkb xrb5_xm_x vdd CMOSP w=50 l=2
+  ad=0 pd=0 as=1100 ps=244
M1445 clow clk xrc4l_xm_x vdd CMOSP w=50 l=2
+  ad=0 pd=0 as=1100 ps=244
M1446 xcla_hi_xt21_nint xcla_hi_p2 vdd vdd CMOSP w=25 l=2
+  ad=0 pd=0 as=0 ps=0
M1447 xrc8_qm xrc8_xm_xb gnd Gnd CMOSN w=40 l=2
+  ad=0 pd=0 as=0 ps=0
M1448 gnd clk clkb Gnd CMOSN w=40 l=2
+  ad=0 pd=0 as=0 ps=0
M1449 xrs2_qm clkb xrs2_xm_x vdd CMOSP w=50 l=2
+  ad=0 pd=0 as=0 ps=0
M1450 vdd xra6_xs_x xra6_xs_xb vdd CMOSP w=100 l=2
+  ad=0 pd=0 as=1100 ps=222
M1451 xrs2_qm clk xrs2_xm_x Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=440 ps=124
M1452 xcla_lo_xt31_nint xcla_lo_p3 vdd vdd CMOSP w=25 l=2
+  ad=0 pd=0 as=0 ps=0
M1453 a_2661_714# b0r gnd Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1454 b7r a7r xcla_hi_p3 vdd CMOSP w=100 l=2
+  ad=0 pd=0 as=0 ps=0
M1455 xra2_qm xra2_xm_xb gnd Gnd CMOSN w=40 l=2
+  ad=0 pd=0 as=0 ps=0
M1456 a_811_2344# xcla_hi_t33 vdd vdd CMOSP w=125 l=2
+  ad=0 pd=0 as=0 ps=0
M1457 vdd xrs1_xs_x xrs1_xs_xb vdd CMOSP w=100 l=2
+  ad=0 pd=0 as=1100 ps=222
M1458 xcla_lo_c3 xcla_lo_xc3_nint gnd Gnd CMOSN w=20 l=2
+  ad=440 pd=124 as=0 ps=0
M1459 xcla_lo_xp0_ab a0r gnd Gnd CMOSN w=20 l=2
+  ad=220 pd=62 as=0 ps=0
M1460 a_1251_1594# b4r gnd Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1461 xcla_lo_xt10_nint xcla_lo_p1 vdd vdd CMOSP w=25 l=2
+  ad=550 pd=144 as=0 ps=0
M1462 xcla_lo_xt33_nint xcla_lo_p3 vdd vdd CMOSP w=25 l=2
+  ad=0 pd=0 as=0 ps=0
M1463 gnd cir a_1151_1149# Gnd CMOSN w=40 l=2
+  ad=0 pd=0 as=320 ps=96
M1464 vdd xra0_xs_x xra0_xs_xb vdd CMOSP w=100 l=2
+  ad=0 pd=0 as=1100 ps=222
M1465 vdd xcla_lo_xg2_nint xcla_lo_g2 vdd CMOSP w=100 l=2
+  ad=0 pd=0 as=1100 ps=222
M1466 xcla_lo_xs2_bb xcla_lo_xs2_ab lsum2 vdd CMOSP w=50 l=2
+  ad=825 pd=194 as=0 ps=0
M1467 vdd b6r xcla_hi_xg2_nint vdd CMOSP w=25 l=2
+  ad=0 pd=0 as=0 ps=0
M1468 vdd xra1_xs_x xra1_xs_xb vdd CMOSP w=100 l=2
+  ad=0 pd=0 as=1100 ps=222
M1469 xrs6_qm clkb xrs6_xs_x vdd CMOSP w=50 l=2
+  ad=0 pd=0 as=1100 ps=244
M1470 gnd modeb a_341_1594# Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=160 ps=56
M1471 b5r clkb xrb5_xs_x Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=440 ps=124
M1472 sum5 xrs5_xs_xb gnd Gnd CMOSN w=40 l=2
+  ad=0 pd=0 as=0 ps=0
M1473 xcla_hi_xs3_bb xcla_hi_xs3_ab hsum3 vdd CMOSP w=50 l=2
+  ad=825 pd=194 as=0 ps=0
M1474 xcla_hi_xs3_bb xcla_hi_p3 hsum3 Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1475 vdd clk clkb vdd CMOSP w=100 l=2
+  ad=0 pd=0 as=0 ps=0
M1476 xcla_hi_xs2_ab xcla_hi_p2 gnd Gnd CMOSN w=10 l=2
+  ad=110 pd=42 as=0 ps=0
M1477 cin_hi xcla_hi_xs0_ab hsum0 Gnd CMOSN w=20 l=2
+  ad=660 pd=164 as=0 ps=0
M1478 vdd xrb0_xs_x xrb0_xs_xb vdd CMOSP w=100 l=2
+  ad=0 pd=0 as=1100 ps=222
M1479 vdd xra7_xs_x xra7_xs_xb vdd CMOSP w=100 l=2
+  ad=0 pd=0 as=1100 ps=222
M1480 b2r xcla_lo_xp2_ab xcla_lo_p2 Gnd CMOSN w=40 l=2
+  ad=0 pd=0 as=0 ps=0
M1481 xcla_hi_xc4_nint xcla_hi_g3 a_841_2344# vdd CMOSP w=125 l=2
+  ad=1375 pd=272 as=1000 ps=266
M1482 a_231_2079# xcla_hi_p2 a_221_2079# Gnd CMOSN w=30 l=2
+  ad=0 pd=0 as=240 ps=76
M1483 vdd xcla_lo_xt31_nint xcla_lo_t31 vdd CMOSP w=100 l=2
+  ad=0 pd=0 as=1100 ps=222
M1484 xra3_qm clk xra3_xm_x Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=440 ps=124
M1485 vdd xrci_xs_x xrci_xs_xb vdd CMOSP w=100 l=2
+  ad=0 pd=0 as=1100 ps=222
M1486 xcla_lo_t32 xcla_lo_xt32_nint gnd Gnd CMOSN w=40 l=2
+  ad=440 pd=102 as=0 ps=0
M1487 a_1641_1149# xcla_lo_p3 xcla_lo_xt31_nint Gnd CMOSN w=30 l=2
+  ad=0 pd=0 as=330 ps=82
M1488 vdd xra2_xs_x xra2_xs_xb vdd CMOSP w=100 l=2
+  ad=0 pd=0 as=1100 ps=222
M1489 vdd xcg_nint cin_hi vdd CMOSP w=100 l=2
+  ad=0 pd=0 as=0 ps=0
M1490 xrb7_qm xrb7_xm_xb vdd vdd CMOSP w=100 l=2
+  ad=0 pd=0 as=0 ps=0
M1491 xcla_lo_xs0_bb xcla_lo_xs0_ab lsum0 vdd CMOSP w=50 l=2
+  ad=825 pd=194 as=0 ps=0
M1492 b7r clkb xrb7_xs_x Gnd CMOSN w=20 l=2
+  ad=1100 pd=266 as=0 ps=0
M1493 b6r clkb xrb6_xs_x Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1494 xcla_lo_xp1_bb b1r vdd vdd CMOSP w=50 l=2
+  ad=0 pd=0 as=0 ps=0
M1495 xcla_lo_xp0_bb xcla_lo_xp0_ab xcla_lo_p0 vdd CMOSP w=100 l=2
+  ad=1650 pd=344 as=2200 ps=444
M1496 xcla_lo_xs1_ab xcla_lo_p1 gnd Gnd CMOSN w=10 l=2
+  ad=110 pd=42 as=0 ps=0
M1497 vdd b2r xcla_lo_xg2_nint vdd CMOSP w=25 l=2
+  ad=0 pd=0 as=0 ps=0
M1498 gnd xcla_lo_t31 xcla_lo_xc4_nint Gnd CMOSN w=10 l=2
+  ad=0 pd=0 as=0 ps=0
M1499 gnd cin_hi a_2101_1594# Gnd CMOSN w=30 l=2
+  ad=0 pd=0 as=0 ps=0
M1500 gnd xcla_lo_xg2_nint xcla_lo_g2 Gnd CMOSN w=40 l=2
+  ad=0 pd=0 as=440 ps=102
M1501 a_2021_1149# xcla_lo_p1 a_2011_1149# Gnd CMOSN w=50 l=2
+  ad=0 pd=0 as=400 ps=116
M1502 xcla_hi_xs2_bb xcla_hi_c2 gnd Gnd CMOSN w=10 l=2
+  ad=330 pd=104 as=0 ps=0
M1503 xcg_nint clow vdd vdd CMOSP w=25 l=2
+  ad=550 pd=144 as=0 ps=0
M1504 vdd xrb1_xs_x xrb1_xs_xb vdd CMOSP w=100 l=2
+  ad=0 pd=0 as=1100 ps=222
M1505 cout_lo clkb xrc4l_xs_x Gnd CMOSN w=20 l=2
+  ad=660 pd=164 as=0 ps=0
M1506 a_601_2079# xcla_hi_p1 a_591_2079# Gnd CMOSN w=50 l=2
+  ad=400 pd=116 as=400 ps=116
M1507 lsum2 clkb xrs2_xm_x Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1508 xrs1_xm_xb xrs1_xm_x gnd Gnd CMOSN w=40 l=2
+  ad=440 pd=102 as=0 ps=0
M1509 xcla_hi_xp2_bb xcla_hi_xp2_ab xcla_hi_p2 vdd CMOSP w=100 l=2
+  ad=1650 pd=344 as=2200 ps=444
M1510 xcla_hi_xp3_bb b7r vdd vdd CMOSP w=50 l=2
+  ad=0 pd=0 as=0 ps=0
M1511 xcla_hi_xc1_nint xcla_hi_g0 a_1851_1984# vdd CMOSP w=50 l=2
+  ad=550 pd=122 as=400 ps=116
M1512 xcla_lo_xs2_bb xcla_lo_c2 vdd vdd CMOSP w=25 l=2
+  ad=0 pd=0 as=0 ps=0
M1513 cin_in clk xrci_xm_x vdd CMOSP w=50 l=2
+  ad=550 pd=122 as=1100 ps=244
M1514 vdd cir xcla_lo_xt11_nint vdd CMOSP w=25 l=2
+  ad=0 pd=0 as=825 ps=216
M1515 vdd a0r xcla_lo_xp0_ab vdd CMOSP w=50 l=2
+  ad=0 pd=0 as=550 ps=122
M1516 vdd xcla_hi_xt22_nint xcla_hi_t22 vdd CMOSP w=100 l=2
+  ad=0 pd=0 as=1100 ps=222
M1517 xcla_hi_xp3_bb b7r gnd Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1518 a_301_1499# xcla_lo_t00 vdd vdd CMOSP w=50 l=2
+  ad=400 pd=116 as=0 ps=0
M1519 cir clkb xrci_xs_x Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1520 sum7 xrs7_xs_xb vdd vdd CMOSP w=100 l=2
+  ad=0 pd=0 as=0 ps=0
M1521 xra0_xm_xb xra0_xm_x gnd Gnd CMOSN w=40 l=2
+  ad=440 pd=102 as=0 ps=0
M1522 xcla_hi_xp2_ab a6r gnd Gnd CMOSN w=20 l=2
+  ad=220 pd=62 as=0 ps=0
M1523 b4r xcla_hi_xp0_ab xcla_hi_p0 Gnd CMOSN w=40 l=2
+  ad=1100 pd=266 as=0 ps=0
M1524 xcla_hi_xc3_nint xcla_hi_g2 gnd Gnd CMOSN w=10 l=2
+  ad=0 pd=0 as=0 ps=0
M1525 gnd b3r a_71_1149# Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=160 ps=56
M1526 b6r clk xrb6_xs_x vdd CMOSP w=50 l=2
+  ad=2750 pd=566 as=0 ps=0
M1527 vdd xcla_hi_p3 xcla_hi_xs3_ab vdd CMOSP w=25 l=2
+  ad=0 pd=0 as=275 ps=72
M1528 vdd xcla_hi_p0 xcla_hi_xt22_nint vdd CMOSP w=25 l=2
+  ad=0 pd=0 as=0 ps=0
M1529 xrs7_qm clk xrs7_xm_x Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1530 cout_comb xcla_hi_xc4_nint vdd vdd CMOSP w=50 l=2
+  ad=1100 pd=244 as=0 ps=0
M1531 vdd xcla_hi_g1 xcla_hi_xt20_nint vdd CMOSP w=25 l=2
+  ad=0 pd=0 as=0 ps=0
M1532 vdd xrb2_xs_x xrb2_xs_xb vdd CMOSP w=100 l=2
+  ad=0 pd=0 as=1100 ps=222
M1533 vdd xrs4_xs_x xrs4_xs_xb vdd CMOSP w=100 l=2
+  ad=0 pd=0 as=1100 ps=222
M1534 lsum1 clk xrs1_xm_x vdd CMOSP w=50 l=2
+  ad=0 pd=0 as=1100 ps=244
M1535 xcla_hi_xt11_nint xcla_hi_p1 vdd vdd CMOSP w=25 l=2
+  ad=0 pd=0 as=0 ps=0
M1536 cout_lo clk xrc4l_xs_x vdd CMOSP w=50 l=2
+  ad=1650 pd=344 as=0 ps=0
M1537 hsum0 clkb xrs4_xm_x Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=440 ps=124
M1538 vdd xcla_lo_p1 xcla_lo_xt32_nint vdd CMOSP w=25 l=2
+  ad=0 pd=0 as=0 ps=0
M1539 xrs3_xm_xb xrs3_xm_x gnd Gnd CMOSN w=40 l=2
+  ad=440 pd=102 as=0 ps=0
M1540 vdd cin_hi xcla_hi_xt33_nint vdd CMOSP w=25 l=2
+  ad=0 pd=0 as=0 ps=0
M1541 vdd xcla_lo_g2 xcla_lo_xt30_nint vdd CMOSP w=25 l=2
+  ad=0 pd=0 as=0 ps=0
M1542 xcla_hi_xt32_nint xcla_hi_p3 vdd vdd CMOSP w=25 l=2
+  ad=0 pd=0 as=0 ps=0
M1543 xrs1_qm xrs1_xm_xb gnd Gnd CMOSN w=40 l=2
+  ad=880 pd=226 as=0 ps=0
M1544 xrs2_qm xrs2_xm_xb vdd vdd CMOSP w=100 l=2
+  ad=0 pd=0 as=0 ps=0
M1545 xcla_lo_xt21_nint xcla_lo_p2 vdd vdd CMOSP w=25 l=2
+  ad=0 pd=0 as=0 ps=0
M1546 b3r xrb3_xs_xb gnd Gnd CMOSN w=40 l=2
+  ad=0 pd=0 as=0 ps=0
M1547 a_2881_1934# xcla_hi_t21 a_2871_1934# vdd CMOSP w=100 l=2
+  ad=0 pd=0 as=800 ps=216
M1548 gnd xcla_lo_g0 a_1821_1149# Gnd CMOSN w=40 l=2
+  ad=0 pd=0 as=320 ps=96
M1549 moder clkb xrm_xs_x Gnd CMOSN w=20 l=2
+  ad=660 pd=164 as=0 ps=0
M1550 a_691_1474# xcla_lo_t11 vdd vdd CMOSP w=75 l=2
+  ad=0 pd=0 as=0 ps=0
M1551 a_2241_1424# xcla_lo_t32 a_2231_1424# vdd CMOSP w=125 l=2
+  ad=0 pd=0 as=1000 ps=266
M1552 xcla_lo_g3 xcla_lo_xg3_nint gnd Gnd CMOSN w=40 l=2
+  ad=440 pd=102 as=0 ps=0
M1553 xrs7_qm clkb xrs7_xm_x vdd CMOSP w=50 l=2
+  ad=0 pd=0 as=0 ps=0
M1554 xcla_lo_t33 xcla_lo_xt33_nint gnd Gnd CMOSN w=40 l=2
+  ad=440 pd=102 as=0 ps=0
M1555 hsum0 clk xrs4_xm_x vdd CMOSP w=50 l=2
+  ad=0 pd=0 as=1100 ps=244
M1556 xrs3_qm xrs3_xm_xb gnd Gnd CMOSN w=40 l=2
+  ad=0 pd=0 as=0 ps=0
M1557 xra5_qm clk xra5_xs_x Gnd CMOSN w=20 l=2
+  ad=880 pd=226 as=0 ps=0
M1558 xcla_hi_t33 xcla_hi_xt33_nint gnd Gnd CMOSN w=40 l=2
+  ad=440 pd=102 as=0 ps=0
M1559 xra4_xm_xb xra4_xm_x gnd Gnd CMOSN w=40 l=2
+  ad=440 pd=102 as=0 ps=0
M1560 b4r xrb4_xs_xb gnd Gnd CMOSN w=40 l=2
+  ad=0 pd=0 as=0 ps=0
M1561 b3_in clkb xrb3_xm_x Gnd CMOSN w=20 l=2
+  ad=220 pd=62 as=0 ps=0
M1562 a_1331_1449# xcla_lo_t21 a_1321_1449# vdd CMOSP w=100 l=2
+  ad=0 pd=0 as=800 ps=216
M1563 xcla_lo_t21 xcla_lo_xt21_nint gnd Gnd CMOSN w=40 l=2
+  ad=440 pd=102 as=0 ps=0
M1564 xra6_qm xra6_xm_xb gnd Gnd CMOSN w=40 l=2
+  ad=880 pd=226 as=0 ps=0
M1565 xrm_qm xrm_xm_xb vdd vdd CMOSP w=100 l=2
+  ad=0 pd=0 as=0 ps=0
M1566 gnd b7r a_1621_1594# Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=160 ps=56
M1567 gnd cir a_191_1149# Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=160 ps=56
M1568 a_971_1149# xcla_lo_p2 xcla_lo_xt21_nint Gnd CMOSN w=30 l=2
+  ad=0 pd=0 as=330 ps=82
M1569 b2r clk xrb2_xs_x vdd CMOSP w=50 l=2
+  ad=0 pd=0 as=0 ps=0
M1570 vdd xrb6_xm_x xrb6_xm_xb vdd CMOSP w=100 l=2
+  ad=0 pd=0 as=1100 ps=222
M1571 xcla_hi_c3 xcla_hi_p3 hsum3 vdd CMOSP w=50 l=2
+  ad=0 pd=0 as=0 ps=0
M1572 gnd xcla_hi_t11 xcla_hi_xc2_nint Gnd CMOSN w=10 l=2
+  ad=0 pd=0 as=0 ps=0
M1573 gnd clk clkb Gnd CMOSN w=40 l=2
+  ad=0 pd=0 as=0 ps=0
M1574 vdd xrc4l_xm_x xrc4l_xm_xb vdd CMOSP w=100 l=2
+  ad=0 pd=0 as=1100 ps=222
M1575 xrc8_qm clk xrc8_xs_x Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=440 ps=124
M1576 vdd xra6_xm_x xra6_xm_xb vdd CMOSP w=100 l=2
+  ad=0 pd=0 as=1100 ps=222
M1577 b4_in clkb xrb4_xm_x Gnd CMOSN w=20 l=2
+  ad=220 pd=62 as=0 ps=0
M1578 a_611_2079# xcla_hi_p0 a_601_2079# Gnd CMOSN w=50 l=2
+  ad=0 pd=0 as=0 ps=0
M1579 xra1_qm clk xra1_xs_x Gnd CMOSN w=20 l=2
+  ad=880 pd=226 as=0 ps=0
M1580 xra7_qm xra7_xm_xb gnd Gnd CMOSN w=40 l=2
+  ad=880 pd=226 as=0 ps=0
M1581 vdd xcla_lo_p0 xcla_lo_xt33_nint vdd CMOSP w=25 l=2
+  ad=0 pd=0 as=0 ps=0
M1582 xra5_qm xra5_xm_xb gnd Gnd CMOSN w=40 l=2
+  ad=0 pd=0 as=0 ps=0
M1583 cir clk xrci_xs_x vdd CMOSP w=50 l=2
+  ad=2200 pd=466 as=0 ps=0
M1584 b3r clk xrb3_xs_x vdd CMOSP w=50 l=2
+  ad=0 pd=0 as=0 ps=0
M1585 vdd a6r xcla_hi_xp2_ab vdd CMOSP w=50 l=2
+  ad=0 pd=0 as=550 ps=122
M1586 cir xcla_lo_p0 lsum0 vdd CMOSP w=50 l=2
+  ad=0 pd=0 as=0 ps=0
M1587 b5r xrb5_xs_xb gnd Gnd CMOSN w=40 l=2
+  ad=0 pd=0 as=0 ps=0
M1588 xcla_hi_xg3_nint a7r vdd vdd CMOSP w=25 l=2
+  ad=550 pd=144 as=0 ps=0
M1589 xra2_xs_xb xra2_xs_x gnd Gnd CMOSN w=40 l=2
+  ad=440 pd=102 as=0 ps=0
M1590 vdd xcla_lo_xg0_nint xcla_lo_g0 vdd CMOSP w=100 l=2
+  ad=0 pd=0 as=1100 ps=222
M1591 xcla_lo_xc4_nint xcla_lo_g3 gnd Gnd CMOSN w=10 l=2
+  ad=0 pd=0 as=0 ps=0
M1592 vdd xrs6_xs_x xrs6_xs_xb vdd CMOSP w=100 l=2
+  ad=0 pd=0 as=1100 ps=222
M1593 vdd b4r xcla_hi_xg0_nint vdd CMOSP w=25 l=2
+  ad=0 pd=0 as=0 ps=0
M1594 xcla_lo_xc1_nint xcla_lo_g0 a_301_1499# vdd CMOSP w=50 l=2
+  ad=550 pd=122 as=0 ps=0
M1595 hsum2 clkb xrs6_xm_x Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=440 ps=124
M1596 vdd moder modeb vdd CMOSP w=25 l=2
+  ad=0 pd=0 as=275 ps=72
M1597 xcla_lo_xs3_ab xcla_lo_p3 gnd Gnd CMOSN w=10 l=2
+  ad=110 pd=42 as=0 ps=0
M1598 xrs5_qm xrs5_xm_xb vdd vdd CMOSP w=100 l=2
+  ad=0 pd=0 as=0 ps=0
M1599 xrc8_qm clkb xrc8_xs_x vdd CMOSP w=50 l=2
+  ad=0 pd=0 as=1100 ps=244
M1600 vdd xcla_hi_g0 xcla_hi_xt10_nint vdd CMOSP w=25 l=2
+  ad=0 pd=0 as=0 ps=0
M1601 sum1 clk xrs1_xs_x vdd CMOSP w=50 l=2
+  ad=1650 pd=344 as=0 ps=0
M1602 b5_in clkb xrb5_xm_x Gnd CMOSN w=20 l=2
+  ad=220 pd=62 as=0 ps=0
M1603 sum4 clkb xrs4_xs_x Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1604 sum1 clkb xrs1_xs_x Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=440 ps=124
M1605 gnd clk clkb Gnd CMOSN w=40 l=2
+  ad=0 pd=0 as=0 ps=0
M1606 xrb1_qm xrb1_xm_xb gnd Gnd CMOSN w=40 l=2
+  ad=880 pd=226 as=0 ps=0
M1607 xrb0_qm xrb0_xm_xb gnd Gnd CMOSN w=40 l=2
+  ad=880 pd=226 as=0 ps=0
M1608 xra6_qm clk xra6_xs_x Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1609 vdd xcla_lo_g1 xcla_lo_xt20_nint vdd CMOSP w=25 l=2
+  ad=0 pd=0 as=0 ps=0
M1610 vdd xrs1_xm_x xrs1_xm_xb vdd CMOSP w=100 l=2
+  ad=0 pd=0 as=1100 ps=222
M1611 xcla_lo_xt11_nint xcla_lo_p1 vdd vdd CMOSP w=25 l=2
+  ad=0 pd=0 as=0 ps=0
M1612 a3r clkb xra3_xs_x Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1613 a_1381_1594# a5r xcla_hi_xg1_nint Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=220 ps=62
M1614 vdd cir xcla_lo_xt00_nint vdd CMOSP w=25 l=2
+  ad=0 pd=0 as=0 ps=0
M1615 b4r clk xrb4_xs_x vdd CMOSP w=50 l=2
+  ad=0 pd=0 as=0 ps=0
M1616 b6r xrb6_xs_xb gnd Gnd CMOSN w=40 l=2
+  ad=0 pd=0 as=0 ps=0
M1617 a_2091_1594# xcla_hi_p1 xcla_hi_xt11_nint Gnd CMOSN w=30 l=2
+  ad=0 pd=0 as=330 ps=82
M1618 xcla_lo_c1 xcla_lo_xc1_nint gnd Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1619 b3r clkb xrb3_xs_x Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1620 hsum2 clk xrs6_xm_x vdd CMOSP w=50 l=2
+  ad=1650 pd=366 as=1100 ps=244
M1621 xcla_lo_xs3_bb xcla_lo_c3 gnd Gnd CMOSN w=10 l=2
+  ad=330 pd=104 as=0 ps=0
M1622 xra1_qm xra1_xm_xb gnd Gnd CMOSN w=40 l=2
+  ad=0 pd=0 as=0 ps=0
M1623 xra6_qm clkb xra6_xm_x vdd CMOSP w=50 l=2
+  ad=2200 pd=466 as=0 ps=0
M1624 clow xcla_lo_xc4_nint gnd Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1625 a_2531_1594# xcla_hi_p1 a_2521_1594# Gnd CMOSN w=30 l=2
+  ad=0 pd=0 as=240 ps=76
M1626 xcla_hi_xs2_bb xcla_hi_xs2_ab hsum2 vdd CMOSP w=50 l=2
+  ad=0 pd=0 as=0 ps=0
M1627 vdd b0r xcla_lo_xg0_nint vdd CMOSP w=25 l=2
+  ad=0 pd=0 as=0 ps=0
M1628 xcla_hi_xs2_bb xcla_hi_p2 hsum2 Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1629 xcla_hi_xs1_ab xcla_hi_p1 gnd Gnd CMOSN w=10 l=2
+  ad=110 pd=42 as=0 ps=0
M1630 sum4 clk xrs4_xs_x vdd CMOSP w=50 l=2
+  ad=1650 pd=344 as=0 ps=0
M1631 vdd xcla_hi_p1 xcla_hi_xt33_nint vdd CMOSP w=25 l=2
+  ad=0 pd=0 as=0 ps=0
M1632 vdd clk clkb vdd CMOSP w=100 l=2
+  ad=0 pd=0 as=0 ps=0
M1633 xra7_qm clk xra7_xs_x Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1634 xrb2_qm xrb2_xm_xb gnd Gnd CMOSN w=40 l=2
+  ad=880 pd=226 as=0 ps=0
M1635 xrb0_qm clk xrb0_xs_x Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1636 xcla_lo_t31 xcla_lo_xt31_nint gnd Gnd CMOSN w=40 l=2
+  ad=440 pd=102 as=0 ps=0
M1637 vdd xrci_xm_x xrci_xm_xb vdd CMOSP w=100 l=2
+  ad=0 pd=0 as=1100 ps=222
M1638 cir xrci_xs_xb gnd Gnd CMOSN w=40 l=2
+  ad=0 pd=0 as=0 ps=0
M1639 b7r xrb7_xs_xb gnd Gnd CMOSN w=40 l=2
+  ad=0 pd=0 as=0 ps=0
M1640 b6_in clkb xrb6_xm_x Gnd CMOSN w=20 l=2
+  ad=220 pd=62 as=0 ps=0
M1641 a_2251_1959# xcla_hi_t10 a_2241_1959# vdd CMOSP w=75 l=2
+  ad=0 pd=0 as=600 ps=166
M1642 vdd xcla_lo_xt11_nint xcla_lo_t11 vdd CMOSP w=100 l=2
+  ad=0 pd=0 as=1100 ps=222
M1643 b4r clkb xrb4_xs_x Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1644 xrb0_qm clkb xrb0_xm_x vdd CMOSP w=50 l=2
+  ad=2200 pd=466 as=0 ps=0
M1645 xra7_qm clkb xra7_xm_x vdd CMOSP w=50 l=2
+  ad=2200 pd=466 as=0 ps=0
M1646 b6r xrb6_xs_xb vdd vdd CMOSP w=100 l=2
+  ad=0 pd=0 as=0 ps=0
M1647 gnd clk clkb Gnd CMOSN w=40 l=2
+  ad=0 pd=0 as=0 ps=0
M1648 xcla_lo_xs0_ab xcla_lo_p0 gnd Gnd CMOSN w=10 l=2
+  ad=110 pd=42 as=0 ps=0
M1649 a_541_1149# xcla_lo_p1 xcla_lo_xt11_nint Gnd CMOSN w=30 l=2
+  ad=0 pd=0 as=330 ps=82
M1650 xcla_lo_xs2_bb xcla_lo_c2 gnd Gnd CMOSN w=10 l=2
+  ad=0 pd=0 as=0 ps=0
M1651 xra6_qm clk xra6_xm_x Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=440 ps=124
M1652 xcla_hi_xs1_bb xcla_hi_c1 gnd Gnd CMOSN w=10 l=2
+  ad=330 pd=104 as=0 ps=0
M1653 cout_lo xrc4l_xs_xb vdd vdd CMOSP w=100 l=2
+  ad=0 pd=0 as=0 ps=0
M1654 xra2_qm clk xra2_xm_x Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1655 xrc4l_qm clk xrc4l_xm_x Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1656 a_401_2079# xcla_hi_p1 a_391_2079# Gnd CMOSN w=40 l=2
+  ad=320 pd=96 as=0 ps=0
M1657 xrb1_qm clk xrb1_xs_x Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1658 vdd xcla_hi_g0 xcla_hi_xt32_nint vdd CMOSP w=25 l=2
+  ad=0 pd=0 as=0 ps=0
M1659 vdd xcla_hi_xt33_nint xcla_hi_t33 vdd CMOSP w=100 l=2
+  ad=0 pd=0 as=1100 ps=222
M1660 xrs1_qm clk xrs1_xs_x Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1661 vdd xcla_lo_xt30_nint xcla_lo_t30 vdd CMOSP w=100 l=2
+  ad=0 pd=0 as=1100 ps=222
M1662 xrs0_xs_xb xrs0_xs_x gnd Gnd CMOSN w=40 l=2
+  ad=440 pd=102 as=0 ps=0
M1663 xcla_lo_xs1_bb xcla_lo_c1 vdd vdd CMOSP w=25 l=2
+  ad=0 pd=0 as=0 ps=0
M1664 b7_in clkb xrb7_xm_x Gnd CMOSN w=20 l=2
+  ad=220 pd=62 as=0 ps=0
M1665 a_1151_1149# xcla_lo_p0 a_1141_1149# Gnd CMOSN w=40 l=2
+  ad=0 pd=0 as=0 ps=0
M1666 moder xrm_xs_xb gnd Gnd CMOSN w=40 l=2
+  ad=0 pd=0 as=0 ps=0
M1667 cin_in clkb xrci_xm_x Gnd CMOSN w=20 l=2
+  ad=220 pd=62 as=0 ps=0
M1668 vdd xcla_hi_xt21_nint xcla_hi_t21 vdd CMOSP w=100 l=2
+  ad=0 pd=0 as=1100 ps=222
M1669 xrb1_qm clkb xrb1_xm_x vdd CMOSP w=50 l=2
+  ad=2200 pd=466 as=0 ps=0
M1670 xcla_hi_xp2_bb a6r xcla_hi_p2 Gnd CMOSN w=40 l=2
+  ad=660 pd=164 as=0 ps=0
M1671 xrs7_qm xrs7_xm_xb vdd vdd CMOSP w=100 l=2
+  ad=0 pd=0 as=0 ps=0
M1672 xcla_hi_xp1_ab a5r gnd Gnd CMOSN w=20 l=2
+  ad=220 pd=62 as=0 ps=0
M1673 xcla_hi_xc2_nint xcla_hi_g1 gnd Gnd CMOSN w=10 l=2
+  ad=0 pd=0 as=0 ps=0
M1674 xra7_qm clk xra7_xm_x Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1675 a_341_1594# clow xcg_nint Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=220 ps=62
M1676 a3r xra3_xs_xb vdd vdd CMOSP w=100 l=2
+  ad=1650 pd=344 as=0 ps=0
M1677 xrb6_qm clkb xrb6_xm_x vdd CMOSP w=50 l=2
+  ad=0 pd=0 as=0 ps=0
M1678 xrs7_xs_xb xrs7_xs_x gnd Gnd CMOSN w=40 l=2
+  ad=440 pd=102 as=0 ps=0
M1679 vdd xcla_hi_p2 xcla_hi_xs2_ab vdd CMOSP w=25 l=2
+  ad=0 pd=0 as=275 ps=72
M1680 vdd xcla_hi_p1 xcla_hi_xt21_nint vdd CMOSP w=25 l=2
+  ad=0 pd=0 as=0 ps=0
M1681 sum6 clkb xrs6_xs_x Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1682 vdd xrs4_xm_x xrs4_xm_xb vdd CMOSP w=100 l=2
+  ad=0 pd=0 as=1100 ps=222
M1683 xrs0_qm clkb xrs0_xs_x vdd CMOSP w=50 l=2
+  ad=0 pd=0 as=0 ps=0
M1684 xra0_qm clk xra0_xs_x Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1685 vdd clk clkb vdd CMOSP w=100 l=2
+  ad=0 pd=0 as=0 ps=0
M1686 xrs3_qm clk xrs3_xs_x Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1687 xrc4l_qm clkb xrc4l_xm_x vdd CMOSP w=50 l=2
+  ad=0 pd=0 as=0 ps=0
M1688 vdd xcla_lo_p2 xcla_lo_xt31_nint vdd CMOSP w=25 l=2
+  ad=0 pd=0 as=0 ps=0
M1689 xrb2_qm clk xrb2_xs_x Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1690 xcla_hi_t32 xcla_hi_xt32_nint gnd Gnd CMOSN w=40 l=2
+  ad=440 pd=102 as=0 ps=0
M1691 sum0 xrs0_xs_xb gnd Gnd CMOSN w=40 l=2
+  ad=0 pd=0 as=0 ps=0
M1692 a_841_2344# xcla_hi_t30 a_831_2344# vdd CMOSP w=125 l=2
+  ad=0 pd=0 as=0 ps=0
M1693 sum1 xrs1_xs_xb vdd vdd CMOSP w=100 l=2
+  ad=0 pd=0 as=0 ps=0
M1694 a_221_2079# xcla_hi_p3 xcla_hi_xt31_nint Gnd CMOSN w=30 l=2
+  ad=0 pd=0 as=330 ps=82
M1695 vdd xcla_lo_g0 xcla_lo_xt10_nint vdd CMOSP w=25 l=2
+  ad=0 pd=0 as=0 ps=0
M1696 vdd xcla_lo_p2 xcla_lo_xt33_nint vdd CMOSP w=25 l=2
+  ad=0 pd=0 as=0 ps=0
M1697 a4_in clk xra4_xm_x vdd CMOSP w=50 l=2
+  ad=550 pd=122 as=0 ps=0
M1698 mode_in clkb xrm_xm_x Gnd CMOSN w=20 l=2
+  ad=220 pd=62 as=0 ps=0
M1699 b0r a0r xcla_lo_p0 vdd CMOSP w=100 l=2
+  ad=0 pd=0 as=0 ps=0
M1700 xrb2_qm clkb xrb2_xm_x vdd CMOSP w=50 l=2
+  ad=0 pd=0 as=0 ps=0
M1701 xrb0_qm clk xrb0_xm_x Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1702 a4r xra4_xs_xb vdd vdd CMOSP w=100 l=2
+  ad=1650 pd=344 as=0 ps=0
M1703 xrb1_qm clk xrb1_xm_x Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1704 sum7 xrs7_xs_xb gnd Gnd CMOSN w=40 l=2
+  ad=0 pd=0 as=0 ps=0
M1705 xcla_lo_xc2_nint xcla_lo_g1 gnd Gnd CMOSN w=10 l=2
+  ad=0 pd=0 as=0 ps=0
M1706 sum6 clk xrs6_xs_x vdd CMOSP w=50 l=2
+  ad=1650 pd=344 as=0 ps=0
M1707 xrb3_xs_xb xrb3_xs_x gnd Gnd CMOSN w=40 l=2
+  ad=440 pd=102 as=0 ps=0
M1708 a_2011_1149# xcla_lo_p2 a_2001_1149# Gnd CMOSN w=50 l=2
+  ad=0 pd=0 as=400 ps=116
M1709 xrs3_qm clkb xrs3_xs_x vdd CMOSP w=50 l=2
+  ad=0 pd=0 as=0 ps=0
M1710 b3r xrb3_xs_xb vdd vdd CMOSP w=100 l=2
+  ad=0 pd=0 as=0 ps=0
M1711 sum2 clk xrs2_xs_x vdd CMOSP w=50 l=2
+  ad=0 pd=0 as=0 ps=0
M1712 a_591_2079# xcla_hi_p2 a_581_2079# Gnd CMOSN w=50 l=2
+  ad=0 pd=0 as=0 ps=0
M1713 a5_in clk xra5_xm_x vdd CMOSP w=50 l=2
+  ad=550 pd=122 as=0 ps=0
M1714 a_1851_1984# xcla_hi_t00 vdd vdd CMOSP w=50 l=2
+  ad=0 pd=0 as=0 ps=0
M1715 xra0_qm xra0_xm_xb gnd Gnd CMOSN w=40 l=2
+  ad=0 pd=0 as=0 ps=0
M1716 cir xrci_xs_xb vdd vdd CMOSP w=100 l=2
+  ad=0 pd=0 as=0 ps=0
M1717 a_2001_1149# xcla_lo_p3 xcla_lo_xt33_nint Gnd CMOSN w=50 l=2
+  ad=0 pd=0 as=550 ps=122
M1718 vdd clk clkb vdd CMOSP w=100 l=2
+  ad=0 pd=0 as=0 ps=0
M1719 xra4_qm clk xra4_xs_x Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1720 a5r xra5_xs_xb vdd vdd CMOSP w=100 l=2
+  ad=1650 pd=344 as=0 ps=0
M1721 xrb2_qm clk xrb2_xm_x Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1722 gnd xcla_lo_t32 xcla_lo_xc4_nint Gnd CMOSN w=10 l=2
+  ad=0 pd=0 as=0 ps=0
M1723 xrb4_xs_xb xrb4_xs_x gnd Gnd CMOSN w=40 l=2
+  ad=440 pd=102 as=0 ps=0
M1724 vdd xrb5_xs_x xrb5_xs_xb vdd CMOSP w=100 l=2
+  ad=0 pd=0 as=1100 ps=222
M1725 xcla_hi_c2 xcla_hi_p2 hsum2 vdd CMOSP w=50 l=2
+  ad=0 pd=0 as=0 ps=0
M1726 a_71_1149# a3r xcla_lo_xg3_nint Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=220 ps=62
M1727 vdd modeb xcg_nint vdd CMOSP w=25 l=2
+  ad=0 pd=0 as=0 ps=0
M1728 a3r clk xra3_xs_x vdd CMOSP w=50 l=2
+  ad=0 pd=0 as=0 ps=0
M1729 vdd clk clkb vdd CMOSP w=100 l=2
+  ad=0 pd=0 as=0 ps=0
M1730 xra6_xm_xb xra6_xm_x gnd Gnd CMOSN w=40 l=2
+  ad=440 pd=102 as=0 ps=0
M1731 xra5_xs_xb xra5_xs_x gnd Gnd CMOSN w=40 l=2
+  ad=440 pd=102 as=0 ps=0
M1732 vdd xrc8_xs_x xrc8_xs_xb vdd CMOSP w=100 l=2
+  ad=0 pd=0 as=1100 ps=222
M1733 cout_comb clkb xrc8_xm_x Gnd CMOSN w=20 l=2
+  ad=440 pd=124 as=0 ps=0
M1734 b4r xrb4_xs_xb vdd vdd CMOSP w=100 l=2
+  ad=0 pd=0 as=0 ps=0
M1735 vdd xcla_lo_p0 xcla_lo_xt22_nint vdd CMOSP w=25 l=2
+  ad=0 pd=0 as=0 ps=0
M1736 a6_in clkb xra6_xm_x Gnd CMOSN w=20 l=2
+  ad=220 pd=62 as=0 ps=0
M1737 xra6_qm xra6_xm_xb vdd vdd CMOSP w=100 l=2
+  ad=0 pd=0 as=0 ps=0
M1738 gnd xcla_hi_g0 a_401_2079# Gnd CMOSN w=40 l=2
+  ad=0 pd=0 as=0 ps=0
M1739 gnd xcla_hi_t22 xcla_hi_xc3_nint Gnd CMOSN w=10 l=2
+  ad=0 pd=0 as=0 ps=0
M1740 xcla_hi_g1 xcla_hi_xg1_nint gnd Gnd CMOSN w=40 l=2
+  ad=440 pd=102 as=0 ps=0
M1741 b3_in clk xrb3_xm_x vdd CMOSP w=50 l=2
+  ad=550 pd=122 as=0 ps=0
M1742 xcla_lo_xp0_bb b0r vdd vdd CMOSP w=50 l=2
+  ad=0 pd=0 as=0 ps=0
M1743 a_2871_1934# xcla_hi_t22 vdd vdd CMOSP w=100 l=2
+  ad=0 pd=0 as=0 ps=0
M1744 b7r xcla_hi_xp3_ab xcla_hi_p3 Gnd CMOSN w=40 l=2
+  ad=0 pd=0 as=0 ps=0
M1745 xrci_qm clkb xrci_xm_x vdd CMOSP w=50 l=2
+  ad=0 pd=0 as=0 ps=0
M1746 a_1821_1149# xcla_lo_p1 a_1811_1149# Gnd CMOSN w=40 l=2
+  ad=0 pd=0 as=0 ps=0
M1747 gnd xcla_hi_t00 xcla_hi_xc1_nint Gnd CMOSN w=10 l=2
+  ad=0 pd=0 as=0 ps=0
M1748 vdd xcla_lo_xt00_nint xcla_lo_t00 vdd CMOSP w=100 l=2
+  ad=0 pd=0 as=1100 ps=222
M1749 vdd a5r xcla_hi_xp1_ab vdd CMOSP w=50 l=2
+  ad=0 pd=0 as=550 ps=122
M1750 vdd xcla_hi_xt11_nint xcla_hi_t11 vdd CMOSP w=100 l=2
+  ad=0 pd=0 as=1100 ps=222
M1751 a_2231_1424# xcla_lo_t33 vdd vdd CMOSP w=125 l=2
+  ad=0 pd=0 as=0 ps=0
M1752 vdd xrs6_xm_x xrs6_xm_xb vdd CMOSP w=100 l=2
+  ad=0 pd=0 as=1100 ps=222
M1753 xcla_lo_xs3_bb xcla_lo_p3 lsum3 Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1754 gnd xcla_hi_t20 xcla_hi_xc3_nint Gnd CMOSN w=10 l=2
+  ad=0 pd=0 as=0 ps=0
M1755 xra1_qm xra1_xm_xb vdd vdd CMOSP w=100 l=2
+  ad=2200 pd=466 as=0 ps=0
M1756 xra0_qm xra0_xm_xb vdd vdd CMOSP w=100 l=2
+  ad=2200 pd=466 as=0 ps=0
M1757 xrs5_qm clk xrs5_xs_x Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1758 xcla_hi_xs3_bb xcla_hi_c3 vdd vdd CMOSP w=25 l=2
+  ad=0 pd=0 as=0 ps=0
M1759 a4r clk xra4_xs_x vdd CMOSP w=50 l=2
+  ad=0 pd=0 as=0 ps=0
M1760 xra7_xm_xb xra7_xm_x gnd Gnd CMOSN w=40 l=2
+  ad=440 pd=102 as=0 ps=0
M1761 xcla_lo_xg1_nint a1r vdd vdd CMOSP w=25 l=2
+  ad=0 pd=0 as=0 ps=0
M1762 sum4 xrs4_xs_xb vdd vdd CMOSP w=100 l=2
+  ad=0 pd=0 as=0 ps=0
M1763 vdd xcla_hi_p0 xcla_hi_xt11_nint vdd CMOSP w=25 l=2
+  ad=0 pd=0 as=0 ps=0
M1764 cout_comb clk xrc8_xm_x vdd CMOSP w=50 l=2
+  ad=0 pd=0 as=0 ps=0
M1765 xra4_qm xra4_xm_xb gnd Gnd CMOSN w=40 l=2
+  ad=0 pd=0 as=0 ps=0
M1766 xrs5_xm_xb xrs5_xm_x gnd Gnd CMOSN w=40 l=2
+  ad=440 pd=102 as=0 ps=0
M1767 cout_comb xcla_hi_xc4_nint gnd Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1768 a3_in clkb xra3_xm_x Gnd CMOSN w=20 l=2
+  ad=220 pd=62 as=0 ps=0
M1769 xrs4_qm clk xrs4_xm_x Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1770 vdd xcla_hi_p2 xcla_hi_xt32_nint vdd CMOSP w=25 l=2
+  ad=0 pd=0 as=0 ps=0
M1771 xrs1_qm clkb xrs1_xm_x vdd CMOSP w=50 l=2
+  ad=0 pd=0 as=0 ps=0
M1772 xra7_qm xra7_xm_xb vdd vdd CMOSP w=100 l=2
+  ad=0 pd=0 as=0 ps=0
M1773 xrb5_xs_xb xrb5_xs_x gnd Gnd CMOSN w=40 l=2
+  ad=440 pd=102 as=0 ps=0
M1774 xcla_hi_xt30_nint xcla_hi_p3 vdd vdd CMOSP w=25 l=2
+  ad=0 pd=0 as=0 ps=0
M1775 xrs1_qm clk xrs1_xm_x Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=440 ps=124
M1776 xra1_xs_xb xra1_xs_x gnd Gnd CMOSN w=40 l=2
+  ad=440 pd=102 as=0 ps=0
M1777 xra1_qm clkb xra1_xs_x vdd CMOSP w=50 l=2
+  ad=0 pd=0 as=0 ps=0
M1778 xra0_qm clkb xra0_xs_x vdd CMOSP w=50 l=2
+  ad=0 pd=0 as=0 ps=0
M1779 vdd clk clkb vdd CMOSP w=100 l=2
+  ad=0 pd=0 as=0 ps=0
M1780 b4_in clk xrb4_xm_x vdd CMOSP w=50 l=2
+  ad=550 pd=122 as=0 ps=0
M1781 vdd xrs0_xs_x xrs0_xs_xb vdd CMOSP w=100 l=2
+  ad=0 pd=0 as=1100 ps=222
M1782 a_1321_1449# xcla_lo_t22 vdd vdd CMOSP w=100 l=2
+  ad=0 pd=0 as=0 ps=0
M1783 xrb5_qm clk xrb5_xs_x Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1784 b6r a6r xcla_hi_p2 vdd CMOSP w=100 l=2
+  ad=0 pd=0 as=0 ps=0
M1785 a_1621_1594# a7r xcla_hi_xg3_nint Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=220 ps=62
M1786 gnd xcla_lo_g2 a_1521_1149# Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1787 gnd clk clkb Gnd CMOSN w=40 l=2
+  ad=0 pd=0 as=0 ps=0
M1788 xcla_lo_xp2_ab a2r gnd Gnd CMOSN w=20 l=2
+  ad=220 pd=62 as=0 ps=0
M1789 xcla_lo_xc4_nint xcla_lo_g3 a_2261_1424# vdd CMOSP w=125 l=2
+  ad=1375 pd=272 as=0 ps=0
M1790 a_191_1149# xcla_lo_p0 xcla_lo_xt00_nint Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=220 ps=62
M1791 xrs5_qm clkb xrs5_xs_x vdd CMOSP w=50 l=2
+  ad=0 pd=0 as=0 ps=0
M1792 xra2_qm xra2_xm_xb vdd vdd CMOSP w=100 l=2
+  ad=2200 pd=466 as=0 ps=0
M1793 a5r clk xra5_xs_x vdd CMOSP w=50 l=2
+  ad=0 pd=0 as=0 ps=0
M1794 xrb1_xm_xb xrb1_xm_x gnd Gnd CMOSN w=40 l=2
+  ad=440 pd=102 as=0 ps=0
M1795 xrb0_xm_xb xrb0_xm_x gnd Gnd CMOSN w=40 l=2
+  ad=440 pd=102 as=0 ps=0
M1796 xcla_hi_xs1_bb xcla_hi_xs1_ab hsum1 vdd CMOSP w=50 l=2
+  ad=0 pd=0 as=0 ps=0
M1797 xcla_hi_xs1_bb xcla_hi_p1 hsum1 Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1798 xcla_hi_xs0_ab xcla_hi_p0 gnd Gnd CMOSN w=10 l=2
+  ad=110 pd=42 as=0 ps=0
M1799 xrs5_qm xrs5_xm_xb gnd Gnd CMOSN w=40 l=2
+  ad=0 pd=0 as=0 ps=0
M1800 xrb6_xs_xb xrb6_xs_x gnd Gnd CMOSN w=40 l=2
+  ad=440 pd=102 as=0 ps=0
M1801 xrs4_qm clkb xrs4_xm_x vdd CMOSP w=50 l=2
+  ad=0 pd=0 as=0 ps=0
M1802 xrb1_qm xrb1_xm_xb vdd vdd CMOSP w=100 l=2
+  ad=0 pd=0 as=0 ps=0
M1803 xrb0_qm xrb0_xm_xb vdd vdd CMOSP w=100 l=2
+  ad=0 pd=0 as=0 ps=0
M1804 xra5_qm clk xra5_xm_x Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1805 vdd xcla_hi_xg2_nint xcla_hi_g2 vdd CMOSP w=100 l=2
+  ad=0 pd=0 as=1100 ps=222
M1806 b5_in clk xrb5_xm_x vdd CMOSP w=50 l=2
+  ad=550 pd=122 as=0 ps=0
M1807 vdd xcla_hi_xt32_nint xcla_hi_t32 vdd CMOSP w=100 l=2
+  ad=0 pd=0 as=1100 ps=222
M1808 gnd xcla_hi_t31 xcla_hi_xc4_nint Gnd CMOSN w=10 l=2
+  ad=0 pd=0 as=0 ps=0
M1809 xra2_qm clkb xra2_xs_x vdd CMOSP w=50 l=2
+  ad=0 pd=0 as=0 ps=0
M1810 xcla_lo_xs0_ab xcla_lo_p0 vdd vdd CMOSP w=25 l=2
+  ad=275 pd=72 as=0 ps=0
M1811 xra6_qm clkb xra6_xs_x vdd CMOSP w=50 l=2
+  ad=0 pd=0 as=0 ps=0
M1812 a2r xra2_xs_xb gnd Gnd CMOSN w=40 l=2
+  ad=0 pd=0 as=0 ps=0
M1813 xra3_qm xra3_xm_xb vdd vdd CMOSP w=100 l=2
+  ad=0 pd=0 as=0 ps=0
M1814 xcla_hi_c2 xcla_hi_xc2_nint gnd Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1815 a_2701_1594# xcla_hi_p0 a_2691_1594# Gnd CMOSN w=40 l=2
+  ad=0 pd=0 as=0 ps=0
M1816 xcla_lo_t11 xcla_lo_xt11_nint gnd Gnd CMOSN w=40 l=2
+  ad=440 pd=102 as=0 ps=0
M1817 vdd xra3_xs_x xra3_xs_xb vdd CMOSP w=100 l=2
+  ad=0 pd=0 as=1100 ps=222
M1818 xrb6_qm xrb6_xm_xb vdd vdd CMOSP w=100 l=2
+  ad=0 pd=0 as=0 ps=0
M1819 xrb2_xm_xb xrb2_xm_x gnd Gnd CMOSN w=40 l=2
+  ad=440 pd=102 as=0 ps=0
M1820 vdd a3r xcla_lo_xp3_ab vdd CMOSP w=50 l=2
+  ad=0 pd=0 as=550 ps=122
M1821 cin_hi xcg_nint gnd Gnd CMOSN w=40 l=2
+  ad=0 pd=0 as=0 ps=0
M1822 xra0_qm clkb xra0_xm_x vdd CMOSP w=50 l=2
+  ad=0 pd=0 as=0 ps=0
M1823 xcla_lo_xp1_bb b1r gnd Gnd CMOSN w=20 l=2
+  ad=660 pd=164 as=0 ps=0
M1824 xcla_lo_xs1_bb xcla_lo_c1 gnd Gnd CMOSN w=10 l=2
+  ad=0 pd=0 as=0 ps=0
M1825 xcla_hi_xs0_bb cin_hi gnd Gnd CMOSN w=10 l=2
+  ad=0 pd=0 as=0 ps=0
M1826 xra1_qm clkb xra1_xm_x vdd CMOSP w=50 l=2
+  ad=0 pd=0 as=0 ps=0
M1827 vdd clk clkb vdd CMOSP w=100 l=2
+  ad=0 pd=0 as=0 ps=0
M1828 xrc4l_qm xrc4l_xm_xb vdd vdd CMOSP w=100 l=2
+  ad=0 pd=0 as=0 ps=0
M1829 gnd clk clkb Gnd CMOSN w=40 l=2
+  ad=0 pd=0 as=0 ps=0
M1830 xrb2_qm xrb2_xm_xb vdd vdd CMOSP w=100 l=2
+  ad=0 pd=0 as=0 ps=0
M1831 xrci_xs_xb xrci_xs_x gnd Gnd CMOSN w=40 l=2
+  ad=440 pd=102 as=0 ps=0
M1832 xrb7_xs_xb xrb7_xs_x gnd Gnd CMOSN w=40 l=2
+  ad=440 pd=102 as=0 ps=0
M1833 xrc4l_xs_xb xrc4l_xs_x gnd Gnd CMOSN w=40 l=2
+  ad=440 pd=102 as=0 ps=0
M1834 cout clkb xrc8_xs_x Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1835 vdd xcla_hi_g1 xcla_hi_xt31_nint vdd CMOSP w=25 l=2
+  ad=0 pd=0 as=0 ps=0
M1836 lsum1 clkb xrs1_xm_x Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1837 xcla_lo_xs0_bb cir vdd vdd CMOSP w=25 l=2
+  ad=0 pd=0 as=0 ps=0
M1838 vdd cir xcla_lo_xt33_nint vdd CMOSP w=25 l=2
+  ad=0 pd=0 as=0 ps=0
M1839 xra1_qm clk xra1_xm_x Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1840 xrb0_qm clkb xrb0_xs_x vdd CMOSP w=50 l=2
+  ad=0 pd=0 as=0 ps=0
M1841 xra7_qm clkb xra7_xs_x vdd CMOSP w=50 l=2
+  ad=0 pd=0 as=0 ps=0
M1842 vdd xcla_lo_xt10_nint xcla_lo_t10 vdd CMOSP w=100 l=2
+  ad=0 pd=0 as=1100 ps=222
M1843 xcla_hi_xp1_bb xcla_hi_xp1_ab xcla_hi_p1 vdd CMOSP w=100 l=2
+  ad=0 pd=0 as=0 ps=0
M1844 xcla_hi_xp2_bb b6r vdd vdd CMOSP w=50 l=2
+  ad=0 pd=0 as=0 ps=0
M1845 vdd xra4_xs_x xra4_xs_xb vdd CMOSP w=100 l=2
+  ad=0 pd=0 as=1100 ps=222
M1846 vdd b7r xcla_hi_xg3_nint vdd CMOSP w=25 l=2
+  ad=0 pd=0 as=0 ps=0
M1847 xcla_hi_xp1_bb a5r xcla_hi_p1 Gnd CMOSN w=40 l=2
+  ad=0 pd=0 as=0 ps=0
M1848 xrb7_qm clkb xrb7_xs_x vdd CMOSP w=50 l=2
+  ad=0 pd=0 as=0 ps=0
M1849 sum6 xrs6_xs_xb vdd vdd CMOSP w=100 l=2
+  ad=0 pd=0 as=0 ps=0
M1850 xcla_hi_xp0_ab a4r gnd Gnd CMOSN w=20 l=2
+  ad=220 pd=62 as=0 ps=0
M1851 xcla_hi_t22 xcla_hi_xt22_nint gnd Gnd CMOSN w=40 l=2
+  ad=440 pd=102 as=0 ps=0
M1852 xcla_lo_xp3_bb b3r gnd Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1853 xcla_hi_xp2_bb b6r gnd Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1854 a_2521_1594# xcla_hi_p2 xcla_hi_xt21_nint Gnd CMOSN w=30 l=2
+  ad=0 pd=0 as=330 ps=82
M1855 xcla_lo_c2 xcla_lo_xc2_nint gnd Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1856 xra2_qm clkb xra2_xm_x vdd CMOSP w=50 l=2
+  ad=0 pd=0 as=0 ps=0
M1857 b5r clk xrb5_xs_x vdd CMOSP w=50 l=2
+  ad=0 pd=0 as=0 ps=0
M1858 xrs7_xm_xb xrs7_xm_x gnd Gnd CMOSN w=40 l=2
+  ad=440 pd=102 as=0 ps=0
M1859 xrs6_qm clk xrs6_xm_x Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1860 vdd xcla_hi_p1 xcla_hi_xs1_ab vdd CMOSP w=25 l=2
+  ad=0 pd=0 as=275 ps=72
M1861 xrm_xs_xb xrm_xs_x gnd Gnd CMOSN w=40 l=2
+  ad=440 pd=102 as=0 ps=0
M1862 vdd xrs3_xs_x xrs3_xs_xb vdd CMOSP w=100 l=2
+  ad=0 pd=0 as=1100 ps=222
M1863 cout_lo xrc4l_xs_xb gnd Gnd CMOSN w=40 l=2
+  ad=0 pd=0 as=0 ps=0
M1864 vdd xrb3_xs_x xrb3_xs_xb vdd CMOSP w=100 l=2
+  ad=0 pd=0 as=1100 ps=222
M1865 cout clk xrc8_xs_x vdd CMOSP w=50 l=2
+  ad=0 pd=0 as=0 ps=0
M1866 xcla_lo_xt22_nint xcla_lo_p2 vdd vdd CMOSP w=25 l=2
+  ad=0 pd=0 as=0 ps=0
M1867 xcla_hi_t31 xcla_hi_xt31_nint gnd Gnd CMOSN w=40 l=2
+  ad=440 pd=102 as=0 ps=0
M1868 xrs1_qm xrs1_xm_xb vdd vdd CMOSP w=100 l=2
+  ad=0 pd=0 as=0 ps=0
M1869 vdd xcla_lo_p0 xcla_lo_xt11_nint vdd CMOSP w=25 l=2
+  ad=0 pd=0 as=0 ps=0
M1870 xrb1_qm clkb xrb1_xs_x vdd CMOSP w=50 l=2
+  ad=0 pd=0 as=0 ps=0
M1871 vdd xcla_hi_xt20_nint xcla_hi_t20 vdd CMOSP w=100 l=2
+  ad=0 pd=0 as=1100 ps=222
M1872 gnd xcla_lo_t21 xcla_lo_xc3_nint Gnd CMOSN w=10 l=2
+  ad=0 pd=0 as=0 ps=0
M1873 vdd xra5_xs_x xra5_xs_xb vdd CMOSP w=100 l=2
+  ad=0 pd=0 as=1100 ps=222
M1874 xcla_lo_xs3_bb xcla_lo_xs3_ab lsum3 vdd CMOSP w=50 l=2
+  ad=0 pd=0 as=0 ps=0
M1875 a_2241_1959# xcla_hi_t11 vdd vdd CMOSP w=75 l=2
+  ad=0 pd=0 as=0 ps=0
M1876 gnd b2r a_2911_714# Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1877 xcla_lo_c3 xcla_lo_xs3_ab lsum3 Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1878 gnd xcla_lo_g1 a_851_1149# Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1879 xcla_lo_xp1_bb a1r xcla_lo_p1 Gnd CMOSN w=40 l=2
+  ad=0 pd=0 as=0 ps=0
M1880 xrs7_qm xrs7_xm_xb gnd Gnd CMOSN w=40 l=2
+  ad=0 pd=0 as=0 ps=0
M1881 xra3_qm clkb xra3_xm_x vdd CMOSP w=50 l=2
+  ad=0 pd=0 as=0 ps=0
M1882 vdd clk clkb vdd CMOSP w=100 l=2
+  ad=0 pd=0 as=0 ps=0
M1883 xrs6_qm clkb xrs6_xm_x vdd CMOSP w=50 l=2
+  ad=0 pd=0 as=0 ps=0
C0 xcla_hi_xt32_nint vdd 2.07fF
C1 a6r vdd 2.28fF
C2 vdd clk 31.80fF
C3 xcla_lo_xt33_nint vdd 2.62fF
C4 lsum2 xcla_lo_p2 3.77fF
C5 a0r vdd 2.16fF
C6 b3r vdd 2.13fF
C7 xcla_lo_xs2_bb xcla_lo_p2 3.33fF
C8 b3r xcla_lo_g3 3.58fF
C9 xcla_hi_p1 xcla_hi_g0 3.49fF
C10 xcla_hi_g1 xcla_hi_p0 2.38fF
C11 xcla_hi_p1 vdd 5.69fF
C12 xcla_hi_xc3_nint xcla_hi_t22 4.91fF
C13 xcla_lo_xt32_nint vdd 2.07fF
C14 xcla_lo_p1 xcla_lo_g1 2.17fF
C15 xcla_lo_xs2_ab xcla_lo_xs2_bb 5.76fF
C16 a3r b3r 4.34fF
C17 b7r vdd 2.13fF
C18 xcla_lo_g2 xcla_lo_xg2_nint 3.38fF
C19 vdd clkb 37.69fF
C20 xcla_lo_c3 cir 2.34fF
C21 xcla_lo_p3 moder 4.09fF
C22 xcla_hi_p3 xcla_hi_g2 3.14fF
C23 cin_hi xcla_lo_p3 2.56fF
C24 a5r vdd 2.45fF
C25 cin_hi vdd 4.08fF
C26 xcla_lo_p1 xcla_lo_c2 3.74fF
C27 xcla_hi_xt22_nint vdd 2.07fF
C28 cin_hi xcla_lo_xs2_ab 4.14fF
C29 xcla_lo_p0 vdd 4.37fF
C30 b4r clk 2.83fF
C31 xcla_hi_g2 xcla_hi_p0 2.55fF
C32 xcla_lo_g1 xcla_lo_g2 2.41fF
C33 xcla_hi_p2 vdd 5.69fF
C34 xcla_lo_p0 xcla_lo_g3 3.82fF
C35 a1r b1r 2.31fF
C36 b6r vdd 2.07fF
C37 xcla_hi_p1 xcla_hi_p0 2.16fF
C38 xcla_hi_c3 xcla_hi_t22 2.96fF
C39 xrb5_xm_x clkb 4.29fF
C40 gnd clkb 2.30fF
C41 xcla_lo_p3 xcla_lo_p2 3.42fF
C42 xcla_lo_p3 vdd 4.51fF
C43 a2r vdd 2.16fF
C44 a4r vdd 2.39fF
C45 xcla_lo_g0 vdd 3.02fF
C46 xcla_hi_g0 vdd 2.97fF
C47 xcla_lo_p2 vdd 5.84fF
C48 xcla_hi_p0 cin_hi 3.99fF
C49 clk clkb 21.65fF
C50 a3r xcla_lo_g0 3.13fF
C51 xcla_lo_p0 cir 6.30fF
C52 xcla_lo_g0 xcla_lo_xg2_nint 2.98fF
C53 a3r vdd 2.31fF
C54 xcla_lo_p0 xcla_lo_p1 2.16fF
C55 xcla_hi_p2 xcla_hi_g1 3.66fF
C56 xcla_hi_p3 vdd 4.37fF
C57 b5r vdd 2.08fF
C58 xcla_hi_xt33_nint vdd 2.62fF
C59 a7r vdd 2.26fF
C60 a1r vdd 2.16fF
C61 xrs2_xs_x clk 6.18fF
C62 cir vdd 4.24fF
C63 xcla_hi_g1 vdd 2.16fF
C64 xcla_lo_p2 xcla_lo_p1 2.57fF
C65 xcla_lo_p1 vdd 5.62fF
C66 xcla_lo_g0 xcla_lo_g1 2.22fF
C67 clk sum2 5.80fF
C68 xcla_hi_p0 vdd 4.27fF
C69 xcla_lo_g1 vdd 2.21fF
C70 a2r b2r 2.19fF
C71 xrb5_qm clkb 4.47fF
C72 b0r clk 2.03fF
C73 xcla_lo_xt22_nint vdd 2.07fF
C74 clow xcla_hi_g0 2.21fF
C75 b4r vdd 2.24fF
C76 xcla_hi_p2 xcla_hi_p1 2.66fF
C77 cin_in Gnd 2.56fF
C78 b7_in Gnd 2.56fF
C79 b6_in Gnd 2.56fF
C80 sum1 Gnd 5.10fF
C81 sum0 Gnd 5.10fF
C82 cout_lo Gnd 3.33fF
C83 cout Gnd 3.33fF
C84 sum7 Gnd 3.33fF
C85 sum6 Gnd 3.33fF
C86 sum5 Gnd 3.33fF
C87 sum4 Gnd 3.33fF
C88 sum3 Gnd 3.33fF
C89 sum2 Gnd 6.35fF
C90 clk Gnd 140.06fF
C91 vdd Gnd 3299.12fF
C92 xra5_qm Gnd 5.03fF
C93 xra4_qm Gnd 5.03fF
C94 xra3_qm Gnd 5.03fF
C95 xra2_qm Gnd 5.03fF
C96 xra1_qm Gnd 5.03fF
C97 xra0_qm Gnd 5.03fF
C98 xra5_xs_xb Gnd 3.35fF
C99 xra5_xs_x Gnd 5.13fF
C100 xra5_xm_xb Gnd 3.35fF
C101 xra5_xm_x Gnd 5.13fF
C102 xra4_xs_xb Gnd 3.35fF
C103 xra4_xs_x Gnd 5.13fF
C104 xra4_xm_xb Gnd 3.35fF
C105 xra4_xm_x Gnd 5.13fF
C106 xra3_xs_xb Gnd 3.35fF
C107 xra3_xs_x Gnd 5.13fF
C108 xra3_xm_xb Gnd 3.35fF
C109 xra3_xm_x Gnd 5.13fF
C110 xra2_xs_xb Gnd 3.35fF
C111 xra2_xs_x Gnd 5.13fF
C112 xra2_xm_xb Gnd 3.35fF
C113 xra2_xm_x Gnd 5.13fF
C114 xra1_xs_xb Gnd 3.35fF
C115 xra1_xs_x Gnd 5.13fF
C116 xra1_xm_xb Gnd 3.35fF
C117 xra1_xm_x Gnd 5.13fF
C118 xra0_xs_xb Gnd 3.35fF
C119 xra0_xs_x Gnd 5.13fF
C120 xra0_xm_xb Gnd 3.35fF
C121 xra0_xm_x Gnd 5.13fF
C122 xrb4_qm Gnd 4.70fF
C123 xrb3_qm Gnd 4.70fF
C124 xrb2_qm Gnd 4.70fF
C125 xrb1_qm Gnd 4.70fF
C126 xrb0_qm Gnd 4.70fF
C127 xra7_qm Gnd 4.70fF
C128 xra6_qm Gnd 4.70fF
C129 xrb5_xm_xb Gnd 3.13fF
C130 xrb4_xs_xb Gnd 3.13fF
C131 xrb4_xs_x Gnd 4.80fF
C132 xrb4_xm_xb Gnd 3.13fF
C133 xrb4_xm_x Gnd 4.80fF
C134 xrb3_xs_xb Gnd 3.13fF
C135 xrb3_xs_x Gnd 4.80fF
C136 xrb3_xm_xb Gnd 3.13fF
C137 xrb3_xm_x Gnd 4.80fF
C138 xrb2_xs_xb Gnd 3.13fF
C139 xrb2_xs_x Gnd 4.80fF
C140 xrb2_xm_xb Gnd 3.13fF
C141 xrb2_xm_x Gnd 4.80fF
C142 xrb1_xs_xb Gnd 3.13fF
C143 xrb1_xs_x Gnd 4.80fF
C144 xrb1_xm_xb Gnd 3.13fF
C145 xrb1_xm_x Gnd 4.80fF
C146 xrb0_xs_xb Gnd 3.13fF
C147 xrb0_xs_x Gnd 4.80fF
C148 xrb0_xm_xb Gnd 3.13fF
C149 xrb0_xm_x Gnd 4.80fF
C150 xra7_xs_xb Gnd 3.13fF
C151 xra7_xs_x Gnd 4.80fF
C152 xra7_xm_xb Gnd 3.13fF
C153 xra7_xm_x Gnd 4.80fF
C154 xra6_xs_xb Gnd 3.13fF
C155 xra6_xs_x Gnd 4.80fF
C156 xra6_xm_xb Gnd 3.13fF
C157 xra6_xm_x Gnd 4.80fF
C158 xcla_lo_xp3_bb Gnd 5.14fF
C159 xcla_lo_xp2_bb Gnd 5.14fF
C160 xcla_lo_xp1_bb Gnd 5.14fF
C161 xcla_lo_xp0_bb Gnd 5.14fF
C162 xrm_qm Gnd 7.69fF
C163 xrci_qm Gnd 7.68fF
C164 xrb7_qm Gnd 7.69fF
C165 xrb6_qm Gnd 7.69fF
C166 xrb5_qm Gnd 8.85fF
C167 xrb5_xm_x Gnd 7.91fF
C168 xcla_lo_xg1_nint Gnd 7.17fF
C169 xcla_lo_xg0_nint Gnd 7.16fF
C170 xcla_lo_xp3_ab Gnd 5.25fF
C171 xcla_lo_xp2_ab Gnd 5.25fF
C172 b2r Gnd 11.84fF
C173 a2r Gnd 12.41fF
C174 xcla_lo_xp1_ab Gnd 5.25fF
C175 b1r Gnd 12.01fF
C176 a1r Gnd 12.61fF
C177 xcla_lo_xp0_ab Gnd 5.25fF
C178 b0r Gnd 12.21fF
C179 a0r Gnd 12.78fF
C180 xrm_xs_xb Gnd 5.12fF
C181 xrm_xs_x Gnd 7.78fF
C182 xrm_xm_xb Gnd 5.12fF
C183 xrm_xm_x Gnd 7.79fF
C184 xrci_xs_xb Gnd 5.12fF
C185 xrci_xs_x Gnd 7.78fF
C186 xrci_xm_xb Gnd 5.12fF
C187 xrci_xm_x Gnd 7.79fF
C188 xrb7_xs_xb Gnd 5.12fF
C189 xrb7_xs_x Gnd 7.78fF
C190 xrb7_xm_xb Gnd 5.12fF
C191 xrb7_xm_x Gnd 7.79fF
C192 xrb6_xs_xb Gnd 5.12fF
C193 xrb6_xs_x Gnd 7.78fF
C194 xrb6_xm_xb Gnd 5.12fF
C195 xrb6_xm_x Gnd 7.79fF
C196 xrb5_xs_xb Gnd 5.12fF
C197 xrb5_xs_x Gnd 7.78fF
C198 xcla_lo_xg2_nint Gnd 9.71fF
C199 xcla_lo_xs1_bb Gnd 5.43fF
C200 xcla_lo_xs0_bb Gnd 5.43fF
C201 xcla_lo_c2 Gnd 9.75fF
C202 xcla_lo_xs1_ab Gnd 5.61fF
C203 xcla_lo_c1 Gnd 9.92fF
C204 xcla_lo_xs0_ab Gnd 5.60fF
C205 xcla_lo_xc4_nint Gnd 8.87fF
C206 xcla_lo_g3 Gnd 7.05fF
C207 xcla_lo_t30 Gnd 6.03fF
C208 xcla_lo_t31 Gnd 5.90fF
C209 xcla_lo_t32 Gnd 5.79fF
C210 xcla_lo_t33 Gnd 5.64fF
C211 xcla_lo_xt33_nint Gnd 10.66fF
C212 xcla_lo_xt32_nint Gnd 9.35fF
C213 xcla_lo_xt31_nint Gnd 8.04fF
C214 xcla_lo_xt30_nint Gnd 6.72fF
C215 xcla_lo_xc3_nint Gnd 11.34fF
C216 xcla_lo_g2 Gnd 9.74fF
C217 xcla_lo_t20 Gnd 5.82fF
C218 xcla_lo_t21 Gnd 5.73fF
C219 xcla_lo_t22 Gnd 5.61fF
C220 xcla_lo_xt22_nint Gnd 7.69fF
C221 xcla_lo_xt21_nint Gnd 6.93fF
C222 xcla_lo_xt20_nint Gnd 6.17fF
C223 xcla_lo_xc2_nint Gnd 9.63fF
C224 xcla_lo_g1 Gnd 12.76fF
C225 xcla_lo_t10 Gnd 5.67fF
C226 xcla_lo_t11 Gnd 5.57fF
C227 xcla_lo_xt11_nint Gnd 7.60fF
C228 xcla_lo_xt10_nint Gnd 6.50fF
C229 xcla_lo_p1 Gnd 28.96fF
C230 xcla_lo_xc1_nint Gnd 7.13fF
C231 xcla_lo_g0 Gnd 16.23fF
C232 xcla_lo_t00 Gnd 5.54fF
C233 xcla_lo_xt00_nint Gnd 7.39fF
C234 cir Gnd 23.43fF
C235 xcla_lo_p0 Gnd 23.53fF
C236 xcla_lo_xg3_nint Gnd 7.39fF
C237 b3r Gnd 13.29fF
C238 a3r Gnd 13.67fF
C239 xcla_lo_p2 Gnd 29.21fF
C240 xcla_hi_xp3_bb Gnd 6.25fF
C241 xcla_hi_xp2_bb Gnd 6.25fF
C242 xcla_hi_xp1_bb Gnd 6.25fF
C243 xcla_hi_xp0_bb Gnd 6.25fF
C244 xcla_lo_xs3_bb Gnd 6.32fF
C245 xcla_lo_xs2_bb Gnd 8.12fF
C246 xcla_hi_t20 Gnd 6.70fF
C247 xcla_hi_t21 Gnd 6.61fF
C248 xcla_hi_xt22_nint Gnd 13.88fF
C249 xcla_hi_xt21_nint Gnd 11.35fF
C250 xcla_hi_xt20_nint Gnd 8.83fF
C251 xcla_hi_xc2_nint Gnd 7.63fF
C252 xcla_hi_t10 Gnd 6.55fF
C253 xcla_hi_t11 Gnd 6.46fF
C254 xcla_hi_xt11_nint Gnd 11.35fF
C255 xcla_hi_xt10_nint Gnd 8.83fF
C256 xcla_hi_xc1_nint Gnd 7.46fF
C257 xcla_hi_t00 Gnd 6.43fF
C258 xcla_hi_xt00_nint Gnd 7.94fF
C259 xcla_hi_xg3_nint Gnd 7.94fF
C260 xcla_hi_xg2_nint Gnd 7.94fF
C261 xcla_hi_xg1_nint Gnd 7.94fF
C262 xcla_hi_xg0_nint Gnd 7.92fF
C263 xcla_hi_xp3_ab Gnd 6.36fF
C264 b7r Gnd 15.49fF
C265 a7r Gnd 13.91fF
C266 xcla_hi_xp2_ab Gnd 6.36fF
C267 b6r Gnd 15.72fF
C268 a6r Gnd 14.10fF
C269 xcla_hi_xp1_ab Gnd 6.36fF
C270 b5r Gnd 15.90fF
C271 a5r Gnd 15.32fF
C272 xcla_hi_xp0_ab Gnd 6.35fF
C273 b4r Gnd 14.86fF
C274 a4r Gnd 15.11fF
C275 xcg_nint Gnd 8.16fF
C276 modeb Gnd 6.44fF
C277 moder Gnd 9.87fF
C278 xcla_lo_xs3_ab Gnd 6.49fF
C279 xcla_lo_c3 Gnd 10.22fF
C280 xcla_lo_p3 Gnd 25.00fF
C281 xcla_lo_xs2_ab Gnd 7.96fF
C282 xcla_hi_t22 Gnd 8.79fF
C283 xrs2_qm Gnd 7.68fF
C284 lsum2 Gnd 10.89fF
C285 xrs1_qm Gnd 7.69fF
C286 lsum1 Gnd 8.74fF
C287 xrs0_qm Gnd 7.69fF
C288 lsum0 Gnd 8.87fF
C289 xcla_hi_xs3_bb Gnd 5.21fF
C290 xcla_hi_xs2_bb Gnd 5.21fF
C291 xcla_hi_xs1_bb Gnd 5.21fF
C292 xcla_hi_xs0_bb Gnd 5.21fF
C293 xrs2_xs_xb Gnd 5.12fF
C294 xrs2_xm_xb Gnd 5.12fF
C295 xrs2_xm_x Gnd 7.78fF
C296 xrs1_xs_xb Gnd 5.12fF
C297 xrs1_xs_x Gnd 7.78fF
C298 xrs1_xm_xb Gnd 5.12fF
C299 xrs1_xm_x Gnd 7.78fF
C300 xrs0_xs_xb Gnd 5.12fF
C301 xrs0_xs_x Gnd 7.78fF
C302 xrs0_xm_xb Gnd 5.12fF
C303 xrs0_xm_x Gnd 7.78fF
C304 xcla_hi_xs3_ab Gnd 5.39fF
C305 xcla_hi_c3 Gnd 9.08fF
C306 xcla_hi_xs2_ab Gnd 5.39fF
C307 xcla_hi_c2 Gnd 9.20fF
C308 xcla_hi_xs1_ab Gnd 5.39fF
C309 xcla_hi_c1 Gnd 9.08fF
C310 xcla_hi_xs0_ab Gnd 5.38fF
C311 xcla_hi_xc4_nint Gnd 14.41fF
C312 xcla_hi_g3 Gnd 6.56fF
C313 xcla_hi_t30 Gnd 5.77fF
C314 xcla_hi_t31 Gnd 5.68fF
C315 xcla_hi_t32 Gnd 5.56fF
C316 xcla_hi_t33 Gnd 5.41fF
C317 xcla_hi_xt33_nint Gnd 12.21fF
C318 cin_hi Gnd 22.77fF
C319 xcla_hi_p0 Gnd 25.87fF
C320 xcla_hi_xt32_nint Gnd 10.46fF
C321 xcla_hi_g0 Gnd 17.57fF
C322 xcla_hi_p1 Gnd 31.76fF
C323 xcla_hi_xt31_nint Gnd 8.70fF
C324 xcla_hi_g1 Gnd 14.60fF
C325 xcla_hi_p2 Gnd 31.27fF
C326 xcla_hi_xt30_nint Gnd 6.95fF
C327 xcla_hi_g2 Gnd 11.27fF
C328 xcla_hi_p3 Gnd 23.34fF
C329 xcla_hi_xc3_nint Gnd 9.62fF
C330 xrc4l_qm Gnd 5.03fF
C331 clow Gnd 9.83fF
C332 xrc8_qm Gnd 5.03fF
C333 cout_comb Gnd 5.15fF
C334 xrs7_qm Gnd 5.03fF
C335 hsum3 Gnd 7.08fF
C336 xrs6_qm Gnd 5.03fF
C337 hsum2 Gnd 7.17fF
C338 xrs5_qm Gnd 5.03fF
C339 hsum1 Gnd 7.30fF
C340 xrs4_qm Gnd 5.03fF
C341 hsum0 Gnd 7.44fF
C342 xrs3_qm Gnd 5.03fF
C343 lsum3 Gnd 8.41fF
C344 xrs2_xs_x Gnd 9.39fF
C345 xrc4l_xs_xb Gnd 3.35fF
C346 xrc4l_xs_x Gnd 5.13fF
C347 xrc4l_xm_xb Gnd 3.35fF
C348 xrc4l_xm_x Gnd 5.13fF
C349 xrc8_xs_xb Gnd 3.35fF
C350 xrc8_xs_x Gnd 5.13fF
C351 xrc8_xm_xb Gnd 3.35fF
C352 xrc8_xm_x Gnd 5.13fF
C353 xrs7_xs_xb Gnd 3.35fF
C354 xrs7_xs_x Gnd 5.13fF
C355 xrs7_xm_xb Gnd 3.35fF
C356 xrs7_xm_x Gnd 5.13fF
C357 xrs6_xs_xb Gnd 3.35fF
C358 xrs6_xs_x Gnd 5.13fF
C359 xrs6_xm_xb Gnd 3.35fF
C360 xrs6_xm_x Gnd 5.13fF
C361 xrs5_xs_xb Gnd 3.35fF
C362 xrs5_xs_x Gnd 5.13fF
C363 xrs5_xm_xb Gnd 3.35fF
C364 xrs5_xm_x Gnd 5.13fF
C365 xrs4_xs_xb Gnd 3.35fF
C366 xrs4_xs_x Gnd 5.13fF
C367 xrs4_xm_xb Gnd 3.35fF
C368 xrs4_xm_x Gnd 5.13fF
C369 xrs3_xs_xb Gnd 3.35fF
C370 xrs3_xs_x Gnd 5.13fF
C371 clkb Gnd 139.66fF
C372 xrs3_xm_xb Gnd 3.35fF
C373 xrs3_xm_x Gnd 5.13fF
.ends

* --- Instantiate DUT ---
Xsimd8 a0_in a1_in a2_in a3_in a4_in a5_in a6_in a7_in
+      b0_in b1_in b2_in b3_in b4_in b5_in b6_in b7_in
+      cin_in mode_in clk
+      sum0 sum1 sum2 sum3 sum4 sum5 sum6 sum7 cout cout_lo vdd 0 simd8_reg

* --- Required Output Load Inverters (Wp/Wn = 20L/10L, L = 2L at scale=0.09u) ---
Mld_p0  l_s0  sum0    vdd vdd CMOSP w=20 l=2
Mld_n0  l_s0  sum0    0   0   CMOSN w=10 l=2
Mld_p1  l_s1  sum1    vdd vdd CMOSP w=20 l=2
Mld_n1  l_s1  sum1    0   0   CMOSN w=10 l=2
Mld_p2  l_s2  sum2    vdd vdd CMOSP w=20 l=2
Mld_n2  l_s2  sum2    0   0   CMOSN w=10 l=2
Mld_p3  l_s3  sum3    vdd vdd CMOSP w=20 l=2
Mld_n3  l_s3  sum3    0   0   CMOSN w=10 l=2
Mld_p4  l_s4  sum4    vdd vdd CMOSP w=20 l=2
Mld_n4  l_s4  sum4    0   0   CMOSN w=10 l=2
Mld_p5  l_s5  sum5    vdd vdd CMOSP w=20 l=2
Mld_n5  l_s5  sum5    0   0   CMOSN w=10 l=2
Mld_p6  l_s6  sum6    vdd vdd CMOSP w=20 l=2
Mld_n6  l_s6  sum6    0   0   CMOSN w=10 l=2
Mld_p7  l_s7  sum7    vdd vdd CMOSP w=20 l=2
Mld_n7  l_s7  sum7    0   0   CMOSN w=10 l=2
Mld_pc  l_co  cout    vdd vdd CMOSP w=20 l=2
Mld_nc  l_co  cout    0   0   CMOSN w=10 l=2
Mld_pcl l_col cout_lo vdd vdd CMOSP w=20 l=2
Mld_ncl l_col cout_lo 0   0   CMOSN w=10 l=2

* --- Power Supply & Stimulus ---
* CLK period = 6ns (rising edges at 2ns, 8ns, 14ns, 20ns, 26ns, 32ns)
* Phase 1 (MODE=0, 8-bit mode):
*   CLK=2ns:  Latches A=0xFF, B=0x00, Cin=0, Mode=0 -> lsum=1111, hsum=1111, clow=0, cout_comb=0
*   CLK=8ns:  Latches Cin=1, Mode=0 -> carry ripples all 8 bits! lsum->0000, clow->1, cin_hi->1, hsum->0000, cout_comb->1
*   CLK=14ns: Latches Cin=0, Mode=0 -> lsum->1111, hsum->1111, cout_comb->0 (outputs sum7=0, cout=1 appear)
*   CLK=20ns: Latches Cin=0, Mode=1 -> sum7=1, cout=0 appear; both 4-bit lanes idle at 1111
* Phase 2 (MODE=1, Dual 4-bit mode):
*   CLK=26ns: Latches Cin=1, Mode=1 -> lower lane flips (lsum->0000, clow->1), cin_hi stays 0, upper lane stays 1111!
Vdd  vdd 0 1.8
Vclk clk 0 PULSE(0 1.8 2n 50p 50p 3n 6n)

Va0 a0_in 0 1.8
Va1 a1_in 0 1.8
Va2 a2_in 0 1.8
Va3 a3_in 0 1.8
Va4 a4_in 0 1.8
Va5 a5_in 0 1.8
Va6 a6_in 0 1.8
Va7 a7_in 0 1.8

Vb0 b0_in 0 0
Vb1 b1_in 0 0
Vb2 b2_in 0 0
Vb3 b3_in 0 0
Vb4 b4_in 0 0
Vb5 b5_in 0 0
Vb6 b6_in 0 0
Vb7 b7_in 0 0

* Cin=1 sampled at CLK=8ns (MODE=0) and at CLK=26ns (MODE=1)
Vcin  cin_in  0 PWL(0 0  6n 0  6.05n 1.8  12n 1.8  12.05n 0  24n 0  24.05n 1.8  30n 1.8  30.05n 0)
* MODE=0 from 0 to 18ns (8-bit mode), MODE=1 from 18ns onward (Dual 4-bit mode)
Vmode mode_in 0 PWL(0 0  18n 0  18.05n 1.8  38n 1.8)

* --- Transient Analysis ---
.tran 2p 36n

* --- Phase 1 (MODE=0, 8-bit Mode): Critical Path Delay from cir to S7 (hsum3) & Cout ---
.meas tran tpd_m0_S7_HL   TRIG v(xsimd8.cir)  VAL=0.9 TD=7.5n  RISE=1 TARG v(xsimd8.hsum3)     VAL=0.9 TD=7.5n  FALL=1
.meas tran tpd_m0_S7_LH   TRIG v(xsimd8.cir)  VAL=0.9 TD=13.5n FALL=1 TARG v(xsimd8.hsum3)     VAL=0.9 TD=13.5n RISE=1
.meas tran tpd_m0_Cout_LH TRIG v(xsimd8.cir)  VAL=0.9 TD=7.5n  RISE=1 TARG v(xsimd8.cout_comb) VAL=0.9 TD=7.5n  RISE=1
.meas tran tpd_m0_Cout_HL TRIG v(xsimd8.cir)  VAL=0.9 TD=13.5n FALL=1 TARG v(xsimd8.cout_comb) VAL=0.9 TD=13.5n FALL=1
.meas tran tpd_m0_cg_LH   TRIG v(xsimd8.clow) VAL=0.9 TD=7.5n  RISE=1 TARG v(xsimd8.cin_hi)    VAL=0.9 TD=7.5n  RISE=1
.meas tran tpd_m0_S7      PARAM='max(tpd_m0_S7_HL, tpd_m0_S7_LH)'
.meas tran tpd_m0_Cout    PARAM='max(tpd_m0_Cout_LH, tpd_m0_Cout_HL)'
.meas tran tpd_m0_max     PARAM='max(tpd_m0_S7, tpd_m0_Cout)'

* --- Phase 2 (MODE=1, Dual 4-bit Mode): Lower 4-bit Delay & Carry Isolation Check ---
.meas tran tpd_m1_S3_HL   TRIG v(xsimd8.cir) VAL=0.9 TD=25.5n RISE=1 TARG v(xsimd8.lsum3) VAL=0.9 TD=25.5n FALL=1
.meas tran tpd_m1_Clow_LH TRIG v(xsimd8.cir) VAL=0.9 TD=25.5n RISE=1 TARG v(xsimd8.clow)  VAL=0.9 TD=25.5n RISE=1
.meas tran tpd_m1_max     PARAM='max(tpd_m1_S3_HL, tpd_m1_Clow_LH)'
* Verify upper lane carry-in stays 0V in Dual 4-bit mode (25ns-31ns)
.meas tran v_cin_hi_m1_max MAX v(xsimd8.cin_hi) FROM=25n TO=31n

* --- Rise & Fall Times on Registered Outputs (sum7, cout) ---
.meas tran tfall_sum7 TRIG v(sum7) VAL=1.62 TD=13.5n FALL=1 TARG v(sum7) VAL=0.18 TD=13.5n FALL=1
.meas tran trise_sum7 TRIG v(sum7) VAL=0.18 TD=19.5n RISE=1 TARG v(sum7) VAL=1.62 TD=19.5n RISE=1
.meas tran trise_cout TRIG v(cout) VAL=0.18 TD=13.5n RISE=1 TARG v(cout) VAL=1.62 TD=13.5n RISE=1
.meas tran tfall_cout TRIG v(cout) VAL=1.62 TD=19.5n FALL=1 TARG v(cout) VAL=0.18 TD=19.5n FALL=1

* --- Part II Q4: Average Dynamic Power & EDP ---
.meas tran Iavg_m0 AVG i(Vdd) FROM=8n  TO=20n
.meas tran Pavg_m0 PARAM='-1.8 * Iavg_m0'
.meas tran EDP_m0  PARAM='Pavg_m0 * tpd_m0_max * tpd_m0_max'

.meas tran Iavg_m1 AVG i(Vdd) FROM=26n TO=36n
.meas tran Pavg_m1 PARAM='-1.8 * Iavg_m1'
.meas tran EDP_m1  PARAM='Pavg_m1 * tpd_m1_max * tpd_m1_max'

.control
  run
  * Uncomment to plot interactively:
  * set curplottitle = "Post-Layout 8-bit SIMD CLA (180nm)"
  * plot v(clk)+12 v(mode_in)+10 v(cin_in)+8 v(xsimd8.clow)+6 v(xsimd8.cin_hi)+4 v(sum7)+2 v(cout)
.endc

.end
