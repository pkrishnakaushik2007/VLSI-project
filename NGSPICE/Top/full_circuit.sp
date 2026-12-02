* Post-Layout NGSPICE Simulation: Full 4-bit Registered CLA (from full_circuit_raw.txt)
* Part I Q8, Q9, Q10, Q11: Worst-case critical path delay (A=1111, B=0000, C0: 0->1->0),
*                          registered outputs (so0-so3, co), rise/fall times, Pavg & PDP.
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

* --- Extracted Magic Netlist (full_circuit_raw.txt) ---
M1000 u1_s0 P0 VDD w_0_36# CMOSP w=20 l=2
+  ad=400 pd=120 as=29600 ps=8880
M1001 u2_p1 u1_p1 VDD w_0_36# CMOSP w=20 l=2
+  ad=400 pd=120 as=0 ps=0
M1002 tsp2_b0 n2_b0 n3_b0 Gnd CMOSN w=20 l=2
+  ad=200 pd=60 as=200 ps=60
M1003 gnd CLK tsp2_s2 Gnd CMOSN w=20 l=2
+  ad=22400 pd=6720 as=200 ps=60
M1004 gnd n3_s1 tsp3_s1 Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=200 ps=60
M1005 i0_s3 P3 gnd Gnd CMOSN w=20 l=2
+  ad=200 pd=60 as=0 ps=0
M1006 A0 Abar0 VDD w_0_36# CMOSP w=20 l=2
+  ad=200 pd=60 as=0 ps=0
M1007 u2_s3 P3 VDD w_0_36# CMOSP w=20 l=2
+  ad=400 pd=120 as=0 ps=0
M1008 sobar1 n3_s1 VDD w_0_36# CMOSP w=20 l=2
+  ad=200 pd=60 as=0 ps=0
M1009 pc0 nand_pc0 gnd Gnd CMOSN w=20 l=2
+  ad=200 pd=60 as=0 ps=0
M1010 tsp2_a2 n2_a2 n3_a2 Gnd CMOSN w=20 l=2
+  ad=200 pd=60 as=200 ps=60
M1011 u3_p0 u1_p0 i2_p0 Gnd CMOSN w=20 l=2
+  ad=200 pd=60 as=200 ps=60
M1012 G2 nand_g2 gnd Gnd CMOSN w=20 l=2
+  ad=200 pd=60 as=0 ps=0
M1013 P2 u2_p2 VDD w_0_36# CMOSP w=20 l=2
+  ad=400 pd=120 as=0 ps=0
M1014 i1_p1 A1 gnd Gnd CMOSN w=20 l=2
+  ad=200 pd=60 as=0 ps=0
M1015 gnd sobar0 so0 Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=200 ps=60
M1016 n2_s2 CLK tsp1_s2 w_0_36# CMOSP w=20 l=2
+  ad=200 pd=60 as=200 ps=60
M1017 S0 u3_s0 VDD w_0_36# CMOSP w=20 l=2
+  ad=400 pd=120 as=0 ps=0
M1018 i_g2 A2 gnd Gnd CMOSN w=20 l=2
+  ad=200 pd=60 as=0 ps=0
M1019 n2_b3 CLK tsp1_b3 w_0_36# CMOSP w=20 l=2
+  ad=200 pd=60 as=200 ps=60
M1020 u1_p3 B3 VDD w_0_36# CMOSP w=20 l=2
+  ad=400 pd=120 as=0 ps=0
M1021 u1_s0 C0 i0_s0 Gnd CMOSN w=20 l=2
+  ad=200 pd=60 as=200 ps=60
M1022 tsp3_cout CLK cobar Gnd CMOSN w=20 l=2
+  ad=200 pd=60 as=200 ps=60
M1023 gnd S1 n2_s1 Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=200 ps=60
M1024 u2_p1 A1 VDD w_0_36# CMOSP w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1025 tsp3_b2 CLK Bbar2 Gnd CMOSN w=20 l=2
+  ad=200 pd=60 as=200 ps=60
M1026 i_pc0 P0 gnd Gnd CMOSN w=20 l=2
+  ad=200 pd=60 as=0 ps=0
M1027 pc3 nand_pc3 gnd Gnd CMOSN w=20 l=2
+  ad=200 pd=60 as=0 ps=0
M1028 S1 u3_s1 i3_s1 Gnd CMOSN w=20 l=2
+  ad=200 pd=60 as=200 ps=60
M1029 Abar2 n3_a2 VDD w_0_36# CMOSP w=20 l=2
+  ad=200 pd=60 as=0 ps=0
M1030 u2_p2 A2 VDD w_0_36# CMOSP w=20 l=2
+  ad=400 pd=120 as=0 ps=0
M1031 u3_p3 u1_p3 i2_p3 Gnd CMOSN w=20 l=2
+  ad=200 pd=60 as=200 ps=60
M1032 B1 Bbar1 VDD w_0_36# CMOSP w=20 l=2
+  ad=200 pd=60 as=0 ps=0
M1033 tsp3_s2 CLK sobar2 Gnd CMOSN w=20 l=2
+  ad=200 pd=60 as=200 ps=60
M1034 u1_s3 C3 i0_s3 Gnd CMOSN w=20 l=2
+  ad=200 pd=60 as=0 ps=0
M1035 nand_pc3 C3 VDD w_0_36# CMOSP w=20 l=2
+  ad=400 pd=120 as=0 ps=0
M1036 gnd CLK tsp2_b0 Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1037 i2_s2 C2 gnd Gnd CMOSN w=20 l=2
+  ad=200 pd=60 as=0 ps=0
M1038 i_pc3 P3 gnd Gnd CMOSN w=20 l=2
+  ad=200 pd=60 as=0 ps=0
M1039 u3_s1 u1_s1 VDD w_0_36# CMOSP w=20 l=2
+  ad=400 pd=120 as=0 ps=0
M1040 G2 nand_g2 VDD w_0_36# CMOSP w=20 l=2
+  ad=200 pd=60 as=0 ps=0
M1041 u3_s2 u1_s2 VDD w_0_36# CMOSP w=20 l=2
+  ad=400 pd=120 as=0 ps=0
M1042 gnd CLK tsp2_a2 Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1043 n3_b1 CLK VDD w_0_36# CMOSP w=20 l=2
+  ad=200 pd=60 as=0 ps=0
M1044 S0 u2_s0 VDD w_0_36# CMOSP w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1045 nand_g1 B1 VDD w_0_36# CMOSP w=20 l=2
+  ad=400 pd=120 as=0 ps=0
M1046 tsp2_s1 n2_s1 n3_s1 Gnd CMOSN w=20 l=2
+  ad=200 pd=60 as=200 ps=60
M1047 u1_p3 A3 VDD w_0_36# CMOSP w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1048 u2_p1 u1_p1 i1_p1 Gnd CMOSN w=20 l=2
+  ad=200 pd=60 as=0 ps=0
M1049 C3 nor_co2 gnd Gnd CMOSN w=20 l=2
+  ad=200 pd=60 as=0 ps=0
M1050 tsp1_b1 bi1 VDD w_0_36# CMOSP w=20 l=2
+  ad=200 pd=60 as=0 ps=0
M1051 sobar2 n3_s2 VDD w_0_36# CMOSP w=20 l=2
+  ad=200 pd=60 as=0 ps=0
M1052 i3_p0 u2_p0 gnd Gnd CMOSN w=20 l=2
+  ad=200 pd=60 as=0 ps=0
M1053 nand_g2 B2 i_g2 Gnd CMOSN w=20 l=2
+  ad=200 pd=60 as=0 ps=0
M1054 i1_s0 P0 gnd Gnd CMOSN w=20 l=2
+  ad=200 pd=60 as=0 ps=0
M1055 Bbar3 n3_b3 VDD w_0_36# CMOSP w=20 l=2
+  ad=200 pd=60 as=0 ps=0
M1056 u1_s1 C1 VDD w_0_36# CMOSP w=20 l=2
+  ad=400 pd=120 as=0 ps=0
M1057 i0_p2 A2 gnd Gnd CMOSN w=20 l=2
+  ad=200 pd=60 as=0 ps=0
M1058 nand_pc3 P3 VDD w_0_36# CMOSP w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1059 nand_pc0 C0 i_pc0 Gnd CMOSN w=20 l=2
+  ad=200 pd=60 as=0 ps=0
M1060 i3_p3 u2_p3 gnd Gnd CMOSN w=20 l=2
+  ad=200 pd=60 as=0 ps=0
M1061 u3_p0 u1_p0 VDD w_0_36# CMOSP w=20 l=2
+  ad=400 pd=120 as=0 ps=0
M1062 A3 Abar3 VDD w_0_36# CMOSP w=20 l=2
+  ad=200 pd=60 as=0 ps=0
M1063 tsp3_b0 CLK Bbar0 Gnd CMOSN w=20 l=2
+  ad=200 pd=60 as=200 ps=60
M1064 u3_s2 C2 VDD w_0_36# CMOSP w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1065 P3 u3_p3 VDD w_0_36# CMOSP w=20 l=2
+  ad=400 pd=120 as=0 ps=0
M1066 gnd n3_b3 tsp3_b3 Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=200 ps=60
M1067 u3_s2 u1_s2 i2_s2 Gnd CMOSN w=20 l=2
+  ad=200 pd=60 as=0 ps=0
M1068 nand_pc3 C3 i_pc3 Gnd CMOSN w=20 l=2
+  ad=200 pd=60 as=0 ps=0
M1069 nand_g1 A1 VDD w_0_36# CMOSP w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1070 C2 nor_co1 VDD w_0_36# CMOSP w=20 l=2
+  ad=200 pd=60 as=0 ps=0
M1071 tsp3_a2 CLK Abar2 Gnd CMOSN w=20 l=2
+  ad=200 pd=60 as=200 ps=60
M1072 gnd n3_s3 tsp3_s3 Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=200 ps=60
M1073 nor_co2 pc2 gnd Gnd CMOSN w=20 l=2
+  ad=400 pd=120 as=0 ps=0
M1074 gnd n3_b1 tsp3_b1 Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=200 ps=60
M1075 i1_s3 P3 gnd Gnd CMOSN w=20 l=2
+  ad=200 pd=60 as=0 ps=0
M1076 gnd CLK tsp2_s1 Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1077 n3_a3 CLK VDD w_0_36# CMOSP w=20 l=2
+  ad=200 pd=60 as=0 ps=0
M1078 gnd ai0 n2_a0 Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=200 ps=60
M1079 tsp3_a0 CLK Abar0 Gnd CMOSN w=20 l=2
+  ad=200 pd=60 as=200 ps=60
M1080 gnd cobar co Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=200 ps=60
M1081 n2_b1 CLK tsp1_b1 w_0_36# CMOSP w=20 l=2
+  ad=200 pd=60 as=0 ps=0
M1082 u1_p0 B0 VDD w_0_36# CMOSP w=20 l=2
+  ad=400 pd=120 as=0 ps=0
M1083 gnd Bbar2 B2 Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=200 ps=60
M1084 nor_co2 G2 gnd Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1085 u1_s1 P1 VDD w_0_36# CMOSP w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1086 u2_p2 u1_p2 VDD w_0_36# CMOSP w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1087 P0 u3_p0 i3_p0 Gnd CMOSN w=20 l=2
+  ad=200 pd=60 as=0 ps=0
M1088 tsp1_a3 ai3 VDD w_0_36# CMOSP w=20 l=2
+  ad=200 pd=60 as=0 ps=0
M1089 pc0 nand_pc0 VDD w_0_36# CMOSP w=20 l=2
+  ad=200 pd=60 as=0 ps=0
M1090 u2_p3 u1_p3 VDD w_0_36# CMOSP w=20 l=2
+  ad=400 pd=120 as=0 ps=0
M1091 u2_s0 u1_s0 i1_s0 Gnd CMOSN w=20 l=2
+  ad=200 pd=60 as=0 ps=0
M1092 gnd sobar2 so2 Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=200 ps=60
M1093 Abar0 n3_a0 VDD w_0_36# CMOSP w=20 l=2
+  ad=200 pd=60 as=0 ps=0
M1094 u3_p0 B0 VDD w_0_36# CMOSP w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1095 so3 sobar3 VDD w_0_36# CMOSP w=20 l=2
+  ad=200 pd=60 as=0 ps=0
M1096 u1_p2 B2 i0_p2 Gnd CMOSN w=20 l=2
+  ad=200 pd=60 as=0 ps=0
M1097 u3_p1 B1 VDD w_0_36# CMOSP w=20 l=2
+  ad=400 pd=120 as=0 ps=0
M1098 gnd bi3 n2_b3 Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=200 ps=60
M1099 i2_p1 B1 gnd Gnd CMOSN w=20 l=2
+  ad=200 pd=60 as=0 ps=0
M1100 P3 u2_p3 VDD w_0_36# CMOSP w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1101 P3 u3_p3 i3_p3 Gnd CMOSN w=20 l=2
+  ad=200 pd=60 as=0 ps=0
M1102 gnd S3 n2_s3 Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=200 ps=60
M1103 i0_s1 P1 gnd Gnd CMOSN w=20 l=2
+  ad=200 pd=60 as=0 ps=0
M1104 gnd bi1 n2_b1 Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=200 ps=60
M1105 i3_s2 u2_s2 gnd Gnd CMOSN w=20 l=2
+  ad=200 pd=60 as=0 ps=0
M1106 i_co0 pc0 VDD w_0_36# CMOSP w=20 l=2
+  ad=200 pd=60 as=0 ps=0
M1107 n3_s3 CLK VDD w_0_36# CMOSP w=20 l=2
+  ad=200 pd=60 as=0 ps=0
M1108 tsp2_a0 n2_a0 n3_a0 Gnd CMOSN w=20 l=2
+  ad=200 pd=60 as=200 ps=60
M1109 S1 u3_s1 VDD w_0_36# CMOSP w=20 l=2
+  ad=400 pd=120 as=0 ps=0
M1110 so0 sobar0 VDD w_0_36# CMOSP w=20 l=2
+  ad=200 pd=60 as=0 ps=0
M1111 u1_p0 A0 VDD w_0_36# CMOSP w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1112 tsp1_s3 S3 VDD w_0_36# CMOSP w=20 l=2
+  ad=200 pd=60 as=0 ps=0
M1113 tsp3_s1 CLK sobar1 Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=200 ps=60
M1114 u2_s3 u1_s3 i1_s3 Gnd CMOSN w=20 l=2
+  ad=200 pd=60 as=0 ps=0
M1115 pc1 nand_pc1 gnd Gnd CMOSN w=20 l=2
+  ad=200 pd=60 as=0 ps=0
M1116 u2_p3 A3 VDD w_0_36# CMOSP w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1117 gnd n3_a3 tsp3_a3 Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=200 ps=60
M1118 tsp2_b3 n2_b3 n3_b3 Gnd CMOSN w=20 l=2
+  ad=200 pd=60 as=200 ps=60
M1119 G3 nand_g3 gnd Gnd CMOSN w=20 l=2
+  ad=200 pd=60 as=0 ps=0
M1120 n3_s0 CLK VDD w_0_36# CMOSP w=20 l=2
+  ad=200 pd=60 as=0 ps=0
M1121 i_g0 A0 gnd Gnd CMOSN w=20 l=2
+  ad=200 pd=60 as=0 ps=0
M1122 n2_a3 CLK tsp1_a3 w_0_36# CMOSP w=20 l=2
+  ad=200 pd=60 as=0 ps=0
M1123 Bbar1 n3_b1 VDD w_0_36# CMOSP w=20 l=2
+  ad=200 pd=60 as=0 ps=0
M1124 i2_s0 C0 gnd Gnd CMOSN w=20 l=2
+  ad=200 pd=60 as=0 ps=0
M1125 tsp2_s3 n2_s3 n3_s3 Gnd CMOSN w=20 l=2
+  ad=200 pd=60 as=200 ps=60
M1126 nand_pc0 P0 VDD w_0_36# CMOSP w=20 l=2
+  ad=400 pd=120 as=0 ps=0
M1127 u2_s0 u1_s0 VDD w_0_36# CMOSP w=20 l=2
+  ad=400 pd=120 as=0 ps=0
M1128 gnd n3_a1 tsp3_a1 Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=200 ps=60
M1129 gnd Bbar0 B0 Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=200 ps=60
M1130 tsp2_b1 n2_b1 n3_b1 Gnd CMOSN w=20 l=2
+  ad=200 pd=60 as=200 ps=60
M1131 tsp1_s0 S0 VDD w_0_36# CMOSP w=20 l=2
+  ad=200 pd=60 as=0 ps=0
M1132 A1 Abar1 VDD w_0_36# CMOSP w=20 l=2
+  ad=200 pd=60 as=0 ps=0
M1133 G3 nand_g3 VDD w_0_36# CMOSP w=20 l=2
+  ad=200 pd=60 as=0 ps=0
M1134 u3_s3 u1_s3 VDD w_0_36# CMOSP w=20 l=2
+  ad=400 pd=120 as=0 ps=0
M1135 u3_p1 u1_p1 i2_p1 Gnd CMOSN w=20 l=2
+  ad=200 pd=60 as=0 ps=0
M1136 n3_a0 CLK VDD w_0_36# CMOSP w=20 l=2
+  ad=200 pd=60 as=0 ps=0
M1137 P0 u3_p0 VDD w_0_36# CMOSP w=20 l=2
+  ad=400 pd=120 as=0 ps=0
M1138 nand_g2 B2 VDD w_0_36# CMOSP w=20 l=2
+  ad=400 pd=120 as=0 ps=0
M1139 gnd Abar2 A2 Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=200 ps=60
M1140 u1_s1 C1 i0_s1 Gnd CMOSN w=20 l=2
+  ad=200 pd=60 as=0 ps=0
M1141 S1 u2_s1 VDD w_0_36# CMOSP w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1142 nor_co0 G0 i_co0 w_0_36# CMOSP w=20 l=2
+  ad=200 pd=60 as=0 ps=0
M1143 S2 u3_s2 i3_s2 Gnd CMOSN w=20 l=2
+  ad=200 pd=60 as=0 ps=0
M1144 i1_p2 A2 gnd Gnd CMOSN w=20 l=2
+  ad=200 pd=60 as=0 ps=0
M1145 i_pc1 P1 gnd Gnd CMOSN w=20 l=2
+  ad=200 pd=60 as=0 ps=0
M1146 tsp1_a0 ai0 VDD w_0_36# CMOSP w=20 l=2
+  ad=200 pd=60 as=0 ps=0
M1147 gnd CLK tsp2_a0 Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1148 gnd Abar0 A0 Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=200 ps=60
M1149 gnd ai3 n2_a3 Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=200 ps=60
M1150 i_g3 A3 gnd Gnd CMOSN w=20 l=2
+  ad=200 pd=60 as=0 ps=0
M1151 n3_a1 CLK VDD w_0_36# CMOSP w=20 l=2
+  ad=200 pd=60 as=0 ps=0
M1152 u1_s2 C2 VDD w_0_36# CMOSP w=20 l=2
+  ad=400 pd=120 as=0 ps=0
M1153 n2_s3 CLK tsp1_s3 w_0_36# CMOSP w=20 l=2
+  ad=200 pd=60 as=0 ps=0
M1154 i2_s3 C3 gnd Gnd CMOSN w=20 l=2
+  ad=200 pd=60 as=0 ps=0
M1155 u2_s0 P0 VDD w_0_36# CMOSP w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1156 u3_p1 u1_p1 VDD w_0_36# CMOSP w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1157 gnd ai1 n2_a1 Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=200 ps=60
M1158 gnd CLK tsp2_b3 Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1159 C1 nor_co0 gnd Gnd CMOSN w=20 l=2
+  ad=200 pd=60 as=0 ps=0
M1160 tsp1_a1 ai1 VDD w_0_36# CMOSP w=20 l=2
+  ad=200 pd=60 as=0 ps=0
M1161 u3_p2 u1_p2 VDD w_0_36# CMOSP w=20 l=2
+  ad=400 pd=120 as=0 ps=0
M1162 nand_g0 B0 i_g0 Gnd CMOSN w=20 l=2
+  ad=200 pd=60 as=0 ps=0
M1163 u3_s3 C3 VDD w_0_36# CMOSP w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1164 gnd CLK tsp2_s3 Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1165 Abar3 n3_a3 VDD w_0_36# CMOSP w=20 l=2
+  ad=200 pd=60 as=0 ps=0
M1166 P0 u2_p0 VDD w_0_36# CMOSP w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1167 gnd CLK tsp2_b1 Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1168 u3_s0 u1_s0 i2_s0 Gnd CMOSN w=20 l=2
+  ad=200 pd=60 as=0 ps=0
M1169 B2 Bbar2 VDD w_0_36# CMOSP w=20 l=2
+  ad=200 pd=60 as=0 ps=0
M1170 nand_g2 A2 VDD w_0_36# CMOSP w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1171 C3 nor_co2 VDD w_0_36# CMOSP w=20 l=2
+  ad=200 pd=60 as=0 ps=0
M1172 n2_s0 CLK tsp1_s0 w_0_36# CMOSP w=20 l=2
+  ad=200 pd=60 as=0 ps=0
M1173 i0_p0 A0 gnd Gnd CMOSN w=20 l=2
+  ad=200 pd=60 as=0 ps=0
M1174 C4 nor_co3 gnd Gnd CMOSN w=20 l=2
+  ad=200 pd=60 as=0 ps=0
M1175 u2_p2 u1_p2 i1_p2 Gnd CMOSN w=20 l=2
+  ad=200 pd=60 as=0 ps=0
M1176 nand_g3 A3 VDD w_0_36# CMOSP w=20 l=2
+  ad=400 pd=120 as=0 ps=0
M1177 nor_co0 pc0 gnd Gnd CMOSN w=20 l=2
+  ad=400 pd=120 as=0 ps=0
M1178 i3_p1 u2_p1 gnd Gnd CMOSN w=20 l=2
+  ad=200 pd=60 as=0 ps=0
M1179 gnd n3_s0 tsp3_s0 Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=200 ps=60
M1180 tsp2_a3 n2_a3 n3_a3 Gnd CMOSN w=20 l=2
+  ad=200 pd=60 as=200 ps=60
M1181 i1_s1 P1 gnd Gnd CMOSN w=20 l=2
+  ad=200 pd=60 as=0 ps=0
M1182 u1_p1 B1 VDD w_0_36# CMOSP w=20 l=2
+  ad=400 pd=120 as=0 ps=0
M1183 gnd sobar1 so1 Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=200 ps=60
M1184 i0_p3 A3 gnd Gnd CMOSN w=20 l=2
+  ad=200 pd=60 as=0 ps=0
M1185 n2_a0 CLK tsp1_a0 w_0_36# CMOSP w=20 l=2
+  ad=200 pd=60 as=0 ps=0
M1186 u1_s2 P2 VDD w_0_36# CMOSP w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1187 tsp2_a1 n2_a1 n3_a1 Gnd CMOSN w=20 l=2
+  ad=200 pd=60 as=200 ps=60
M1188 nand_pc1 C1 i_pc1 Gnd CMOSN w=20 l=2
+  ad=200 pd=60 as=0 ps=0
M1189 n3_b2 CLK VDD w_0_36# CMOSP w=20 l=2
+  ad=200 pd=60 as=0 ps=0
M1190 pc1 nand_pc1 VDD w_0_36# CMOSP w=20 l=2
+  ad=200 pd=60 as=0 ps=0
M1191 G0 nand_g0 gnd Gnd CMOSN w=20 l=2
+  ad=200 pd=60 as=0 ps=0
M1192 nand_g3 B3 i_g3 Gnd CMOSN w=20 l=2
+  ad=200 pd=60 as=0 ps=0
M1193 nand_pc0 C0 VDD w_0_36# CMOSP w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1194 u3_p2 B2 VDD w_0_36# CMOSP w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1195 u3_s3 u1_s3 i2_s3 Gnd CMOSN w=20 l=2
+  ad=200 pd=60 as=0 ps=0
M1196 tsp1_b2 bi2 VDD w_0_36# CMOSP w=20 l=2
+  ad=200 pd=60 as=0 ps=0
M1197 nand_pc1 C1 VDD w_0_36# CMOSP w=20 l=2
+  ad=400 pd=120 as=0 ps=0
M1198 sobar3 n3_s3 VDD w_0_36# CMOSP w=20 l=2
+  ad=200 pd=60 as=0 ps=0
M1199 n2_a1 CLK tsp1_a1 w_0_36# CMOSP w=20 l=2
+  ad=200 pd=60 as=0 ps=0
M1200 tsp3_b3 CLK Bbar3 Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=200 ps=60
M1201 nor_co0 G0 gnd Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1202 nor_co3 pc3 gnd Gnd CMOSN w=20 l=2
+  ad=400 pd=120 as=0 ps=0
M1203 gnd S0 n2_s0 Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=200 ps=60
M1204 i_co1 pc1 VDD w_0_36# CMOSP w=20 l=2
+  ad=200 pd=60 as=0 ps=0
M1205 tsp3_s3 CLK sobar3 Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=200 ps=60
M1206 i_co2 pc2 VDD w_0_36# CMOSP w=20 l=2
+  ad=200 pd=60 as=0 ps=0
M1207 S2 u3_s2 VDD w_0_36# CMOSP w=20 l=2
+  ad=400 pd=120 as=0 ps=0
M1208 tsp3_b1 CLK Bbar1 Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=200 ps=60
M1209 u1_p0 B0 i0_p0 Gnd CMOSN w=20 l=2
+  ad=200 pd=60 as=0 ps=0
M1210 G0 nand_g0 VDD w_0_36# CMOSP w=20 l=2
+  ad=200 pd=60 as=0 ps=0
M1211 sobar0 n3_s0 VDD w_0_36# CMOSP w=20 l=2
+  ad=200 pd=60 as=0 ps=0
M1212 B0 Bbar0 VDD w_0_36# CMOSP w=20 l=2
+  ad=200 pd=60 as=0 ps=0
M1213 u1_p1 A1 VDD w_0_36# CMOSP w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1214 P1 u3_p1 i3_p1 Gnd CMOSN w=20 l=2
+  ad=200 pd=60 as=0 ps=0
M1215 gnd CLK tsp2_a3 Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1216 u2_s1 u1_s1 i1_s1 Gnd CMOSN w=20 l=2
+  ad=200 pd=60 as=0 ps=0
M1217 i3_s0 u2_s0 gnd Gnd CMOSN w=20 l=2
+  ad=200 pd=60 as=0 ps=0
M1218 u1_p3 B3 i0_p3 Gnd CMOSN w=20 l=2
+  ad=200 pd=60 as=0 ps=0
M1219 i2_p2 B2 gnd Gnd CMOSN w=20 l=2
+  ad=200 pd=60 as=0 ps=0
M1220 gnd CLK tsp2_a1 Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1221 nor_co3 G3 gnd Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1222 n3_b0 CLK VDD w_0_36# CMOSP w=20 l=2
+  ad=200 pd=60 as=0 ps=0
M1223 nand_pc1 P1 VDD w_0_36# CMOSP w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1224 u2_s1 u1_s1 VDD w_0_36# CMOSP w=20 l=2
+  ad=400 pd=120 as=0 ps=0
M1225 tsp2_s0 n2_s0 n3_s0 Gnd CMOSN w=20 l=2
+  ad=200 pd=60 as=200 ps=60
M1226 i0_s2 P2 gnd Gnd CMOSN w=20 l=2
+  ad=200 pd=60 as=0 ps=0
M1227 i3_s3 u2_s3 gnd Gnd CMOSN w=20 l=2
+  ad=200 pd=60 as=0 ps=0
M1228 n2_b2 CLK tsp1_b2 w_0_36# CMOSP w=20 l=2
+  ad=200 pd=60 as=0 ps=0
M1229 tsp1_b0 bi0 VDD w_0_36# CMOSP w=20 l=2
+  ad=200 pd=60 as=0 ps=0
M1230 P1 u3_p1 VDD w_0_36# CMOSP w=20 l=2
+  ad=400 pd=120 as=0 ps=0
M1231 G1 nand_g1 gnd Gnd CMOSN w=20 l=2
+  ad=200 pd=60 as=0 ps=0
M1232 Abar1 n3_a1 VDD w_0_36# CMOSP w=20 l=2
+  ad=200 pd=60 as=0 ps=0
M1233 S2 u2_s2 VDD w_0_36# CMOSP w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1234 nand_g3 B3 VDD w_0_36# CMOSP w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1235 co cobar VDD w_0_36# CMOSP w=20 l=2
+  ad=200 pd=60 as=0 ps=0
M1236 nor_co1 G1 i_co1 w_0_36# CMOSP w=20 l=2
+  ad=200 pd=60 as=0 ps=0
M1237 nor_co2 G2 i_co2 w_0_36# CMOSP w=20 l=2
+  ad=200 pd=60 as=0 ps=0
M1238 i1_p0 A0 gnd Gnd CMOSN w=20 l=2
+  ad=200 pd=60 as=0 ps=0
M1239 pc2 nand_pc2 gnd Gnd CMOSN w=20 l=2
+  ad=200 pd=60 as=0 ps=0
M1240 i_g1 A1 gnd Gnd CMOSN w=20 l=2
+  ad=200 pd=60 as=0 ps=0
M1241 gnd n3_cout tsp3_cout Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1242 u1_s3 C3 VDD w_0_36# CMOSP w=20 l=2
+  ad=400 pd=120 as=0 ps=0
M1243 tsp3_a3 CLK Abar3 Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=200 ps=60
M1244 gnd n3_b2 tsp3_b2 Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1245 u2_p0 u1_p0 VDD w_0_36# CMOSP w=20 l=2
+  ad=400 pd=120 as=0 ps=0
M1246 so1 sobar1 VDD w_0_36# CMOSP w=20 l=2
+  ad=200 pd=60 as=0 ps=0
M1247 n3_cout CLK VDD w_0_36# CMOSP w=20 l=2
+  ad=200 pd=60 as=0 ps=0
M1248 u2_s1 P1 VDD w_0_36# CMOSP w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1249 S0 u3_s0 i3_s0 Gnd CMOSN w=20 l=2
+  ad=200 pd=60 as=0 ps=0
M1250 gnd n3_s2 tsp3_s2 Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1251 u2_s2 P2 VDD w_0_36# CMOSP w=20 l=2
+  ad=400 pd=120 as=0 ps=0
M1252 u3_p3 u1_p3 VDD w_0_36# CMOSP w=20 l=2
+  ad=400 pd=120 as=0 ps=0
M1253 tsp3_a1 CLK Abar1 Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=200 ps=60
M1254 gnd Bbar3 B3 Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=200 ps=60
M1255 u3_p2 u1_p2 i2_p2 Gnd CMOSN w=20 l=2
+  ad=200 pd=60 as=0 ps=0
M1256 tsp1_cout C4 VDD w_0_36# CMOSP w=20 l=2
+  ad=200 pd=60 as=0 ps=0
M1257 u1_s2 C2 i0_s2 Gnd CMOSN w=20 l=2
+  ad=200 pd=60 as=0 ps=0
M1258 P1 u2_p1 VDD w_0_36# CMOSP w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1259 C4 nor_co3 VDD w_0_36# CMOSP w=20 l=2
+  ad=200 pd=60 as=0 ps=0
M1260 gnd sobar3 so3 Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=200 ps=60
M1261 gnd CLK tsp2_s0 Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1262 i2_s1 C1 gnd Gnd CMOSN w=20 l=2
+  ad=200 pd=60 as=0 ps=0
M1263 gnd Bbar1 B1 Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=200 ps=60
M1264 S3 u3_s3 i3_s3 Gnd CMOSN w=20 l=2
+  ad=200 pd=60 as=0 ps=0
M1265 i1_p3 A3 gnd Gnd CMOSN w=20 l=2
+  ad=200 pd=60 as=0 ps=0
M1266 i_pc2 P2 gnd Gnd CMOSN w=20 l=2
+  ad=200 pd=60 as=0 ps=0
M1267 n2_b0 CLK tsp1_b0 w_0_36# CMOSP w=20 l=2
+  ad=200 pd=60 as=0 ps=0
M1268 Bbar2 n3_b2 VDD w_0_36# CMOSP w=20 l=2
+  ad=200 pd=60 as=0 ps=0
M1269 n3_s1 CLK VDD w_0_36# CMOSP w=20 l=2
+  ad=200 pd=60 as=0 ps=0
M1270 gnd C4 n2_cout Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=200 ps=60
M1271 u1_p2 B2 VDD w_0_36# CMOSP w=20 l=2
+  ad=400 pd=120 as=0 ps=0
M1272 tsp1_s1 S1 VDD w_0_36# CMOSP w=20 l=2
+  ad=200 pd=60 as=0 ps=0
M1273 gnd bi2 n2_b2 Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=200 ps=60
M1274 A2 Abar2 VDD w_0_36# CMOSP w=20 l=2
+  ad=200 pd=60 as=0 ps=0
M1275 u1_s3 P3 VDD w_0_36# CMOSP w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1276 u2_p0 u1_p0 i1_p0 Gnd CMOSN w=20 l=2
+  ad=200 pd=60 as=0 ps=0
M1277 C2 nor_co1 gnd Gnd CMOSN w=20 l=2
+  ad=200 pd=60 as=0 ps=0
M1278 u2_p0 A0 VDD w_0_36# CMOSP w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1279 pc2 nand_pc2 VDD w_0_36# CMOSP w=20 l=2
+  ad=200 pd=60 as=0 ps=0
M1280 gnd S2 n2_s2 Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=200 ps=60
M1281 nand_g1 B1 i_g1 Gnd CMOSN w=20 l=2
+  ad=200 pd=60 as=0 ps=0
M1282 pc3 nand_pc3 VDD w_0_36# CMOSP w=20 l=2
+  ad=200 pd=60 as=0 ps=0
M1283 u3_p3 B3 VDD w_0_36# CMOSP w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1284 nand_pc2 C2 VDD w_0_36# CMOSP w=20 l=2
+  ad=400 pd=120 as=0 ps=0
M1285 i0_p1 A1 gnd Gnd CMOSN w=20 l=2
+  ad=200 pd=60 as=0 ps=0
M1286 n3_a2 CLK VDD w_0_36# CMOSP w=20 l=2
+  ad=200 pd=60 as=0 ps=0
M1287 gnd n3_b0 tsp3_b0 Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1288 i3_p2 u2_p2 gnd Gnd CMOSN w=20 l=2
+  ad=200 pd=60 as=0 ps=0
M1289 nor_co1 pc1 gnd Gnd CMOSN w=20 l=2
+  ad=400 pd=120 as=0 ps=0
M1290 u3_s0 u1_s0 VDD w_0_36# CMOSP w=20 l=2
+  ad=400 pd=120 as=0 ps=0
M1291 n2_cout CLK tsp1_cout w_0_36# CMOSP w=20 l=2
+  ad=200 pd=60 as=0 ps=0
M1292 G1 nand_g1 VDD w_0_36# CMOSP w=20 l=2
+  ad=200 pd=60 as=0 ps=0
M1293 S3 u3_s3 VDD w_0_36# CMOSP w=20 l=2
+  ad=400 pd=120 as=0 ps=0
M1294 tsp2_cout n2_cout n3_cout Gnd CMOSN w=20 l=2
+  ad=200 pd=60 as=200 ps=60
M1295 tsp3_s0 CLK sobar0 Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=200 ps=60
M1296 tsp1_a2 ai2 VDD w_0_36# CMOSP w=20 l=2
+  ad=200 pd=60 as=0 ps=0
M1297 nand_g0 B0 VDD w_0_36# CMOSP w=20 l=2
+  ad=400 pd=120 as=0 ps=0
M1298 i_co3 pc3 VDD w_0_36# CMOSP w=20 l=2
+  ad=200 pd=60 as=0 ps=0
M1299 gnd n3_a2 tsp3_a2 Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1300 tsp2_b2 n2_b2 n3_b2 Gnd CMOSN w=20 l=2
+  ad=200 pd=60 as=200 ps=60
M1301 u3_s1 u1_s1 i2_s1 Gnd CMOSN w=20 l=2
+  ad=200 pd=60 as=0 ps=0
M1302 u1_p2 A2 VDD w_0_36# CMOSP w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1303 so2 sobar2 VDD w_0_36# CMOSP w=20 l=2
+  ad=200 pd=60 as=0 ps=0
M1304 u2_p3 u1_p3 i1_p3 Gnd CMOSN w=20 l=2
+  ad=200 pd=60 as=0 ps=0
M1305 nand_pc2 C2 i_pc2 Gnd CMOSN w=20 l=2
+  ad=200 pd=60 as=0 ps=0
M1306 Bbar0 n3_b0 VDD w_0_36# CMOSP w=20 l=2
+  ad=200 pd=60 as=0 ps=0
M1307 tsp2_s2 n2_s2 n3_s2 Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=200 ps=60
M1308 gnd n3_a0 tsp3_a0 Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1309 gnd Abar3 A3 Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=200 ps=60
M1310 i1_s2 P2 gnd Gnd CMOSN w=20 l=2
+  ad=200 pd=60 as=0 ps=0
M1311 B3 Bbar3 VDD w_0_36# CMOSP w=20 l=2
+  ad=200 pd=60 as=0 ps=0
M1312 n2_s1 CLK tsp1_s1 w_0_36# CMOSP w=20 l=2
+  ad=200 pd=60 as=0 ps=0
M1313 i2_p0 B0 gnd Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1314 u1_s0 C0 VDD w_0_36# CMOSP w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1315 u2_s2 u1_s2 VDD w_0_36# CMOSP w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1316 gnd Abar1 A1 Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=200 ps=60
M1317 nor_co1 G1 gnd Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1318 nand_pc2 P2 VDD w_0_36# CMOSP w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1319 n3_s2 CLK VDD w_0_36# CMOSP w=20 l=2
+  ad=200 pd=60 as=0 ps=0
M1320 gnd bi0 n2_b0 Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=200 ps=60
M1321 u3_s0 C0 VDD w_0_36# CMOSP w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1322 u2_s3 u1_s3 VDD w_0_36# CMOSP w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1323 n3_b3 CLK VDD w_0_36# CMOSP w=20 l=2
+  ad=200 pd=60 as=0 ps=0
M1324 P2 u3_p2 VDD w_0_36# CMOSP w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1325 u1_p1 B1 i0_p1 Gnd CMOSN w=20 l=2
+  ad=200 pd=60 as=0 ps=0
M1326 u3_s1 C1 VDD w_0_36# CMOSP w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1327 S3 u2_s3 VDD w_0_36# CMOSP w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1328 tsp1_s2 S2 VDD w_0_36# CMOSP w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1329 gnd ai2 n2_a2 Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=200 ps=60
M1330 nand_g0 A0 VDD w_0_36# CMOSP w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1331 C1 nor_co0 VDD w_0_36# CMOSP w=20 l=2
+  ad=200 pd=60 as=0 ps=0
M1332 i0_s0 P0 gnd Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1333 P2 u3_p2 i3_p2 Gnd CMOSN w=20 l=2
+  ad=200 pd=60 as=0 ps=0
M1334 tsp1_b3 bi3 VDD w_0_36# CMOSP w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1335 cobar n3_cout VDD w_0_36# CMOSP w=20 l=2
+  ad=200 pd=60 as=0 ps=0
M1336 u2_s2 u1_s2 i1_s2 Gnd CMOSN w=20 l=2
+  ad=200 pd=60 as=0 ps=0
M1337 n2_a2 CLK tsp1_a2 w_0_36# CMOSP w=20 l=2
+  ad=200 pd=60 as=0 ps=0
M1338 nor_co3 G3 i_co3 w_0_36# CMOSP w=20 l=2
+  ad=200 pd=60 as=0 ps=0
M1339 gnd CLK tsp2_cout Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1340 i3_s1 u2_s1 gnd Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1341 gnd CLK tsp2_b2 Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1342 i2_p3 B3 gnd Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=0 ps=0
C0 w_0_36# CLK 3.11fF
C1 CLK Gnd 3.98fF
C2 w_0_36# Gnd 239.37fF

* Tie extracted floating n-well to VDD
Vw_tie w_0_36# VDD 0

* --- Required Output Load Inverters (Wp/Wn = 20L/10L, L = 2L at scale=0.09u) ---
Mld_p0 l_so0 so0 VDD VDD CMOSP w=20 l=2
Mld_n0 l_so0 so0 0   0   CMOSN w=10 l=2
Mld_p1 l_so1 so1 VDD VDD CMOSP w=20 l=2
Mld_n1 l_so1 so1 0   0   CMOSN w=10 l=2
Mld_p2 l_so2 so2 VDD VDD CMOSP w=20 l=2
Mld_n2 l_so2 so2 0   0   CMOSN w=10 l=2
Mld_p3 l_so3 so3 VDD VDD CMOSP w=20 l=2
Mld_n3 l_so3 so3 0   0   CMOSN w=10 l=2
Mld_pc l_co  co  VDD VDD CMOSP w=20 l=2
Mld_nc l_co  co  0   0   CMOSN w=10 l=2

* --- Power Supply & Stimulus ---
* Clock period = 5ns (rising edges at 2ns, 7ns, 12ns, 17ns)
* Cycle 1 (CLK=2ns): Latches A=1111, B=0000 with C0=0 -> S=1111, C4=0
* At t=4ns: C0 toggles 0 -> 1 (worst-case carry propagate: S: 1111->0000, C4: 0->1)
* Cycle 2 (CLK=7ns): Latches S=0000, C4=1 into so0..so3, co
* At t=9ns: C0 toggles 1 -> 0 (S: 0000->1111, C4: 1->0)
* Cycle 3 (CLK=12ns): Latches S=1111, C4=0 into so0..so3, co
Vdd  VDD 0 1.8
Vclk CLK 0 PULSE(0 1.8 2n 50p 50p 2.5n 5n)

Vai0 ai0 0 1.8
Vai1 ai1 0 1.8
Vai2 ai2 0 1.8
Vai3 ai3 0 1.8

Vbi0 bi0 0 0
Vbi1 bi1 0 0
Vbi2 bi2 0 0
Vbi3 bi3 0 0

Vc0  C0  0 PULSE(0 1.8 4n 50p 50p 5n 10n)

* --- Transient Analysis ---
.tran 2p 20n

* --- Part I Q9: Critical Path Delay Measurements (C0 0->1 at 4ns, 1->0 at 9ns) ---
.meas tran tpHL_S0 TRIG v(C0) VAL=0.9 TD=3.5n RISE=1 TARG v(S0) VAL=0.9 TD=3.5n FALL=1
.meas tran tpHL_S1 TRIG v(C0) VAL=0.9 TD=3.5n RISE=1 TARG v(S1) VAL=0.9 TD=3.5n FALL=1
.meas tran tpHL_S2 TRIG v(C0) VAL=0.9 TD=3.5n RISE=1 TARG v(S2) VAL=0.9 TD=3.5n FALL=1
.meas tran tpHL_S3 TRIG v(C0) VAL=0.9 TD=3.5n RISE=1 TARG v(S3) VAL=0.9 TD=3.5n FALL=1
.meas tran tpLH_C4 TRIG v(C0) VAL=0.9 TD=3.5n RISE=1 TARG v(C4) VAL=0.9 TD=3.5n RISE=1

.meas tran tpLH_S0 TRIG v(C0) VAL=0.9 TD=8.5n FALL=1 TARG v(S0) VAL=0.9 TD=8.5n RISE=1
.meas tran tpLH_S1 TRIG v(C0) VAL=0.9 TD=8.5n FALL=1 TARG v(S1) VAL=0.9 TD=8.5n RISE=1
.meas tran tpLH_S2 TRIG v(C0) VAL=0.9 TD=8.5n FALL=1 TARG v(S2) VAL=0.9 TD=8.5n RISE=1
.meas tran tpLH_S3 TRIG v(C0) VAL=0.9 TD=8.5n FALL=1 TARG v(S3) VAL=0.9 TD=8.5n RISE=1
.meas tran tpHL_C4 TRIG v(C0) VAL=0.9 TD=8.5n FALL=1 TARG v(C4) VAL=0.9 TD=8.5n FALL=1

.meas tran tpd_max_HL PARAM='max(tpHL_S3, tpHL_C4)'
.meas tran tpd_max_LH PARAM='max(tpLH_S3, tpLH_C4)'
.meas tran tpd_max    PARAM='max(tpd_max_HL, tpd_max_LH)'

* --- Rise & Fall Times on Critical Outputs (S3, C4) ---
.meas tran tfall_S3 TRIG v(S3) VAL=1.62 TD=3.5n FALL=1 TARG v(S3) VAL=0.18 TD=3.5n FALL=1
.meas tran trise_S3 TRIG v(S3) VAL=0.18 TD=8.5n RISE=1 TARG v(S3) VAL=1.62 TD=8.5n RISE=1
.meas tran trise_C4 TRIG v(C4) VAL=0.18 TD=3.5n RISE=1 TARG v(C4) VAL=1.62 TD=3.5n RISE=1
.meas tran tfall_C4 TRIG v(C4) VAL=1.62 TD=8.5n FALL=1 TARG v(C4) VAL=0.18 TD=8.5n FALL=1

* --- Registered Output Clock-to-Q Check (at CLK rising edge at 7ns) ---
.meas tran tcq_so3 TRIG v(CLK) VAL=0.9 TD=6.5n RISE=1 TARG v(so3) VAL=0.9 TD=6.5n FALL=1
.meas tran tcq_co  TRIG v(CLK) VAL=0.9 TD=6.5n RISE=1 TARG v(co)  VAL=0.9 TD=6.5n RISE=1

* --- Part I Q11: Average Dynamic Power & Power-Delay Product (over 2 cycles: 2ns-12ns) ---
.meas tran Iavg AVG i(Vdd) FROM=2n TO=12n
.meas tran Pavg PARAM='-1.8 * Iavg'
.meas tran PDP  PARAM='Pavg * tpd_max'

.control
  run
  * Uncomment to plot interactively:
  * set curplottitle = "Post-Layout Full 4-bit CLA (180nm)"
  * plot v(CLK)+10 v(C0)+8 v(S3)+6 v(C4)+4 v(so3)+2 v(co)
.endc

.end
