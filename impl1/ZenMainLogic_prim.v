// Verilog netlist produced by program LSE :  version Diamond (64-bit) 3.14.0.75.2
// Netlist written on Tue Dec 29 18:39:08 2026
//
// Verilog Description of module ZenMainLogic
//

module ZenMainLogic (LOCK, RST, A, CLK, TS_N, RW_IN, SIZ0, SIZ1, 
            RW_OUT, TA_N, CLA_N, RAM_CS_N, RAM_OE_N, ROM_CS_N, ROM_OE_N, 
            ROM_BUFFER_OE_N) /* synthesis syn_module_defined=1 */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(1[8:20])
    output LOCK;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(2[14:18])
    input RST;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(3[13:16])
    input [31:23]A;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(4[21:22])
    input CLK;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(5[13:16])
    input TS_N;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(6[13:17])
    input RW_IN;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(7[13:18])
    input SIZ0;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(8[13:17])
    input SIZ1;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(9[13:17])
    output RW_OUT /* synthesis DOUT="TRUE", SLEWRATE="FAST" */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(10[14:20])
    output TA_N /* synthesis DOUT="TRUE", SLEWRATE="FAST" */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(11[14:18])
    output CLA_N /* synthesis DOUT="TRUE", SLEWRATE="FAST" */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(12[14:19])
    output RAM_CS_N /* synthesis DOUT="TRUE", SLEWRATE="FAST" */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(13[14:22])
    output RAM_OE_N /* synthesis DOUT="TRUE", SLEWRATE="FAST" */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(14[14:22])
    output ROM_CS_N /* synthesis DOUT="TRUE", SLEWRATE="FAST" */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(15[14:22])
    output ROM_OE_N /* synthesis DOUT="TRUE", SLEWRATE="FAST" */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(16[14:22])
    output ROM_BUFFER_OE_N /* synthesis DOUT="TRUE", SLEWRATE="FAST" */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(17[14:29])
    
    wire CLK_c /* synthesis is_clock=1 */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(5[13:16])
    wire RW_OUT_c_c /* synthesis DOUT="TRUE", SLEWRATE="FAST" */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(10[14:20])
    wire TA_N_c /* synthesis DOUT="TRUE", SLEWRATE="FAST" */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(11[14:18])
    wire CLA_N_c /* synthesis DOUT="TRUE", SLEWRATE="FAST" */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(12[14:19])
    wire RAM_CS_N_c /* synthesis DOUT="TRUE", SLEWRATE="FAST" */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(13[14:22])
    wire RAM_OE_N_c /* synthesis DOUT="TRUE", SLEWRATE="FAST" */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(14[14:22])
    wire ROM_BUFFER_OE_N_c /* synthesis DOUT="TRUE", SLEWRATE="FAST" */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(15[14:22])
    wire ROM_OE_N_c /* synthesis DOUT="TRUE", SLEWRATE="FAST" */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(16[14:22])
    wire EARLY_CLK /* synthesis is_clock=1, SET_AS_NETWORK=EARLY_CLK */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(29[7:16])
    wire HI_FREQ_TIMING_CLK /* synthesis is_clock=1, SET_AS_NETWORK=HI_FREQ_TIMING_CLK */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(30[7:25])
    
    wire GND_net, VCC_net, LOCK_c, RST_c, A_c_31, A_c_30, A_c_29, 
        A_c_28, A_c_27, A_c_26, A_c_25, A_c_24, A_c_23, TS_N_c, 
        SIZ0_c, SIZ1_c, ramTrigger, romTrigger, sampledRW, sampledTS_N, 
        sampledRAM_CS_ADDR, sampledROM_CS_ADDR, sampledTS123, ramLineTrigger, 
        prevTS_1_N, prevTS_2_N, prevTS_3_N, prevTS_4_N, INT_CLA;
    wire [15:0]ramTap;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(118[14:20])
    wire [15:0]romTap;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(125[14:20])
    wire [7:0]ramLineTapTA;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(132[13:25])
    wire [7:0]ramLineTapCS1;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(139[13:26])
    
    wire CS1;
    wire [7:0]ramLineTapCS2;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(148[13:26])
    wire [7:0]ramLineTapCS3;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(157[13:26])
    
    wire CS3;
    wire [7:0]ramLineTapCS4;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(166[13:26])
    
    wire romEnd, TS_N_N_22, prevTS_3_N_N_13, prevTS_1_N_N_8, prevTS_2_N_N_11, 
        INT_CLA_N_18, ramTap_7__N_1, romTap_15__N_5, ramLineTapTA_7__N_6, 
        prevTS_4_N_N_15, romEnd_N_36, n602, RAM_OE_N_N_28, n618, n585, 
        n617, n601, sampledTS_N_N_39, n616, n600, n522, RAM_ADDR_N_67, 
        ROM_ADDR_N_69, n6, n603;
    
    VHI i2 (.Z(VCC_net));
    ZenDelayLine u_romdelay (.\romTap[0] (romTap[0]), .HI_FREQ_TIMING_CLK(HI_FREQ_TIMING_CLK), 
            .romTap_15__N_5(romTap_15__N_5), .\romTap[11] (romTap[11]), 
            .\romTap[13] (romTap[13]), .\romTap[14] (romTap[14]), .\romTap[15] (romTap[15])) /* synthesis syn_module_defined=1 */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(126[15] 130[3])
    OB ROM_OE_N_pad (.I(ROM_OE_N_c), .O(ROM_OE_N));   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(16[14:22])
    LUT4 SIZ0_I_0_2_lut_rep_3 (.A(SIZ0_c), .B(SIZ1_c), .Z(n602)) /* synthesis lut_function=(A (B)) */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(86[20:29])
    defparam SIZ0_I_0_2_lut_rep_3.init = 16'h8888;
    FD1S3AX ramTrigger_98 (.D(TS_N_N_22), .CK(EARLY_CLK), .Q(ramTrigger)) /* synthesis lse_init_val=0 */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(89[9] 115[5])
    defparam ramTrigger_98.GSR = "ENABLED";
    FD1S3AY sampledTS_N_99 (.D(TS_N_c), .CK(EARLY_CLK), .Q(sampledTS_N)) /* synthesis lse_init_val=1 */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(89[9] 115[5])
    defparam sampledTS_N_99.GSR = "ENABLED";
    FD1S3JX romTrigger_100 (.D(sampledTS_N_N_39), .CK(EARLY_CLK), .PD(TS_N_N_22), 
            .Q(romTrigger)) /* synthesis lse_init_val=0 */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(89[9] 115[5])
    defparam romTrigger_100.GSR = "ENABLED";
    FD1S3AX sampledRAM_CS_ADDR_101 (.D(RAM_ADDR_N_67), .CK(EARLY_CLK), .Q(sampledRAM_CS_ADDR)) /* synthesis lse_init_val=0 */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(89[9] 115[5])
    defparam sampledRAM_CS_ADDR_101.GSR = "ENABLED";
    FD1S3AX sampledROM_CS_ADDR_102 (.D(ROM_ADDR_N_69), .CK(EARLY_CLK), .Q(sampledROM_CS_ADDR)) /* synthesis lse_init_val=0 */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(89[9] 115[5])
    defparam sampledROM_CS_ADDR_102.GSR = "ENABLED";
    FD1S3JX prevTS_1_N_103 (.D(n600), .CK(EARLY_CLK), .PD(TS_N_c), .Q(prevTS_1_N)) /* synthesis lse_init_val=1 */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(89[9] 115[5])
    defparam prevTS_1_N_103.GSR = "ENABLED";
    FD1S3AY prevTS_2_N_104 (.D(prevTS_1_N), .CK(EARLY_CLK), .Q(prevTS_2_N)) /* synthesis lse_init_val=1 */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(89[9] 115[5])
    defparam prevTS_2_N_104.GSR = "ENABLED";
    FD1S3AY prevTS_3_N_105 (.D(prevTS_2_N), .CK(EARLY_CLK), .Q(prevTS_3_N)) /* synthesis lse_init_val=1 */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(89[9] 115[5])
    defparam prevTS_3_N_105.GSR = "ENABLED";
    FD1S3AY prevTS_4_N_106 (.D(prevTS_3_N), .CK(EARLY_CLK), .Q(prevTS_4_N)) /* synthesis lse_init_val=1 */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(89[9] 115[5])
    defparam prevTS_4_N_106.GSR = "ENABLED";
    FD1S3AX ramLineTrigger_107 (.D(prevTS_3_N_N_13), .CK(EARLY_CLK), .Q(ramLineTrigger)) /* synthesis lse_init_val=0 */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(89[9] 115[5])
    defparam ramLineTrigger_107.GSR = "ENABLED";
    FD1S3JX sampledTS123_108 (.D(n601), .CK(EARLY_CLK), .PD(prevTS_3_N_N_13), 
            .Q(sampledTS123)) /* synthesis lse_init_val=1 */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(89[9] 115[5])
    defparam sampledTS123_108.GSR = "ENABLED";
    FD1S3AY INT_CLA_109 (.D(INT_CLA_N_18), .CK(EARLY_CLK), .Q(INT_CLA)) /* synthesis lse_init_val=1 */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(89[9] 115[5])
    defparam INT_CLA_109.GSR = "ENABLED";
    FD1S3AX romEnd_110 (.D(romEnd_N_36), .CK(HI_FREQ_TIMING_CLK), .Q(romEnd)) /* synthesis lse_init_val=0 */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(180[9] 183[5])
    defparam romEnd_110.GSR = "ENABLED";
    OB CLA_N_pad (.I(CLA_N_c), .O(CLA_N));   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(12[14:19])
    OB ROM_CS_N_pad (.I(ROM_BUFFER_OE_N_c), .O(ROM_CS_N));   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(15[14:22])
    OB TA_N_pad (.I(TA_N_c), .O(TA_N));   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(11[14:18])
    OB RAM_OE_N_pad (.I(RAM_OE_N_c), .O(RAM_OE_N));   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(14[14:22])
    LUT4 i440_2_lut_2_lut (.A(n603), .B(RAM_OE_N_N_28), .Z(RAM_CS_N_c)) /* synthesis lut_function=(!(A+(B))) */ ;
    defparam i440_2_lut_2_lut.init = 16'h1111;
    OB RW_OUT_pad (.I(RW_OUT_c_c), .O(RW_OUT));   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(10[14:20])
    OB RAM_CS_N_pad (.I(RAM_CS_N_c), .O(RAM_CS_N));   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(13[14:22])
    LUT4 LINEwire_I_0_1_lut_rep_1_2_lut (.A(SIZ0_c), .B(SIZ1_c), .Z(n600)) /* synthesis lut_function=(!(A (B))) */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(86[20:29])
    defparam LINEwire_I_0_1_lut_rep_1_2_lut.init = 16'h7777;
    IB A_pad_23 (.I(A[23]), .O(A_c_23));   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(4[21:22])
    LUT4 TS_N_I_0_1_lut (.A(TS_N_c), .Z(TS_N_N_22)) /* synthesis lut_function=(!(A)) */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(93[17:22])
    defparam TS_N_I_0_1_lut.init = 16'h5555;
    VLO i1 (.Z(GND_net));
    PUR PUR_INST (.PUR(VCC_net));
    defparam PUR_INST.RST_PULSE = 1;
    LUT4 romTap_13__I_0_2_lut (.A(romTap[13]), .B(romTap[14]), .Z(romEnd_N_36)) /* synthesis lut_function=(A (B)) */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(182[13:36])
    defparam romTap_13__I_0_2_lut.init = 16'h8888;
    LUT4 i443_2_lut (.A(ROM_BUFFER_OE_N_c), .B(sampledRW), .Z(ROM_OE_N_c)) /* synthesis lut_function=(A+!(B)) */ ;
    defparam i443_2_lut.init = 16'hbbbb;
    LUT4 prevTS_3_N_I_0_1_lut (.A(prevTS_3_N), .Z(prevTS_3_N_N_13)) /* synthesis lut_function=(!(A)) */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(109[21:32])
    defparam prevTS_3_N_I_0_1_lut.init = 16'h5555;
    LUT4 INT_CLA_I_0_113_2_lut_4_lut (.A(prevTS_2_N), .B(prevTS_1_N), .C(TS_N_c), 
         .D(n602), .Z(INT_CLA_N_18)) /* synthesis lut_function=(!(A (B (C+!(D))+!B !(D))+!A !(D))) */ ;
    defparam INT_CLA_I_0_113_2_lut_4_lut.init = 16'h7f00;
    LUT4 ramTap_0__I_0_4_lut_rep_4 (.A(ramTap[0]), .B(ramTap[6]), .C(ramTap[7]), 
         .D(sampledRW), .Z(n603)) /* synthesis lut_function=(!((B (C+!(D))+!B (C (D)))+!A)) */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(192[25:75])
    defparam ramTap_0__I_0_4_lut_rep_4.init = 16'h0a22;
    LUT4 i449_3_lut_rep_2 (.A(prevTS_2_N), .B(prevTS_1_N), .C(TS_N_c), 
         .Z(n601)) /* synthesis lut_function=(!(A (B (C)))) */ ;
    defparam i449_3_lut_rep_2.init = 16'h7f7f;
    LUT4 romTrigger_I_0_2_lut (.A(romTrigger), .B(sampledROM_CS_ADDR), .Z(romTap_15__N_5)) /* synthesis lut_function=(A (B)) */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(128[7:38])
    defparam romTrigger_I_0_2_lut.init = 16'h8888;
    IB A_pad_24 (.I(A[24]), .O(A_c_24));   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(4[21:22])
    LUT4 prevTS_4_N_I_0_1_lut (.A(prevTS_4_N), .Z(prevTS_4_N_N_15)) /* synthesis lut_function=(!(A)) */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(171[7:18])
    defparam prevTS_4_N_I_0_1_lut.init = 16'h5555;
    TSALL TSALL_INST (.TSALL(GND_net));
    LUT4 i461_4_lut (.A(n603), .B(sampledRW), .C(RAM_OE_N_N_28), .D(n602), 
         .Z(RAM_OE_N_c)) /* synthesis lut_function=(!(A (B (C+!(D)))+!A (B (C (D))))) */ ;
    defparam i461_4_lut.init = 16'h3f77;
    LUT4 sampledTS_N_I_0_1_lut (.A(sampledTS_N), .Z(sampledTS_N_N_39)) /* synthesis lut_function=(!(A)) */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(195[50:62])
    defparam sampledTS_N_I_0_1_lut.init = 16'h5555;
    LUT4 i2_3_lut_3_lut_4_lut (.A(SIZ0_c), .B(SIZ1_c), .C(sampledRAM_CS_ADDR), 
         .D(ramTrigger), .Z(ramTap_7__N_1)) /* synthesis lut_function=(!(A (B+!(C (D)))+!A !(C (D)))) */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(86[20:29])
    defparam i2_3_lut_3_lut_4_lut.init = 16'h7000;
    LUT4 RAM_OE_N_I_6_4_lut (.A(CS1), .B(RAM_ADDR_N_67), .C(n6), .D(CS3), 
         .Z(RAM_OE_N_N_28)) /* synthesis lut_function=(A (B)+!A (B (C+(D)))) */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(185[30:63])
    defparam RAM_OE_N_I_6_4_lut.init = 16'hccc8;
    IB A_pad_25 (.I(A[25]), .O(A_c_25));   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(4[21:22])
    IB A_pad_26 (.I(A[26]), .O(A_c_26));   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(4[21:22])
    OB LOCK_pad (.I(LOCK_c), .O(LOCK));   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(2[14:18])
    IB A_pad_27 (.I(A[27]), .O(A_c_27));   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(4[21:22])
    IB A_pad_28 (.I(A[28]), .O(A_c_28));   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(4[21:22])
    IB A_pad_29 (.I(A[29]), .O(A_c_29));   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(4[21:22])
    IB A_pad_30 (.I(A[30]), .O(A_c_30));   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(4[21:22])
    IB A_pad_31 (.I(A[31]), .O(A_c_31));   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(4[21:22])
    IB RST_pad (.I(RST), .O(RST_c));   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(3[13:16])
    OB ROM_BUFFER_OE_N_pad (.I(ROM_BUFFER_OE_N_c), .O(ROM_BUFFER_OE_N));   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(17[14:29])
    IB CLK_pad (.I(CLK), .O(CLK_c));   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(5[13:16])
    IB TS_N_pad (.I(TS_N), .O(TS_N_c));   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(6[13:17])
    IB RW_OUT_c_pad (.I(RW_IN), .O(RW_OUT_c_c));   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(7[13:18])
    IB SIZ0_pad (.I(SIZ0), .O(SIZ0_c));   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(8[13:17])
    IB SIZ1_pad (.I(SIZ1), .O(SIZ1_c));   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(9[13:17])
    ZenAddressDecode u_decode (.n522(n522), .A_c_27(A_c_27), .A_c_28(A_c_28), 
            .RAM_ADDR_N_67(RAM_ADDR_N_67), .A_c_25(A_c_25), .A_c_24(A_c_24), 
            .A_c_30(A_c_30), .A_c_23(A_c_23), .A_c_29(A_c_29), .A_c_26(A_c_26), 
            .A_c_31(A_c_31), .ROM_ADDR_N_69(ROM_ADDR_N_69)) /* synthesis syn_module_defined=1 */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(60[22] 64[3])
    ZenDelayLineTA u_ramdelayTA (.\ramLineTapTA[0] (ramLineTapTA[0]), .HI_FREQ_TIMING_CLK(HI_FREQ_TIMING_CLK), 
            .ramLineTapTA_7__N_6(ramLineTapTA_7__N_6), .\ramLineTapTA[7] (ramLineTapTA[7])) /* synthesis syn_module_defined=1 */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(133[17] 137[3])
    ZenDelayLineTA_U0 u_ramdelayCS4 (.\ramLineTapCS4[0] (ramLineTapCS4[0]), 
            .HI_FREQ_TIMING_CLK(HI_FREQ_TIMING_CLK), .prevTS_4_N_N_15(prevTS_4_N_N_15), 
            .\ramLineTapCS4[6] (ramLineTapCS4[6])) /* synthesis syn_module_defined=1 */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(169[17] 173[3])
    ZenDelayLine_U4 u_ramdelay (.\ramTap[1] (ramTap[1]), .HI_FREQ_TIMING_CLK(HI_FREQ_TIMING_CLK), 
            .\ramTap[0] (ramTap[0]), .ramTap_7__N_1(ramTap_7__N_1), .\ramTap[6] (ramTap[6]), 
            .\ramTap[7] (ramTap[7])) /* synthesis syn_module_defined=1 */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(119[15] 123[3])
    ZenDelayLineTA_U3 u_ramdelayCS1 (.\ramLineTapCS1[0] (ramLineTapCS1[0]), 
            .HI_FREQ_TIMING_CLK(HI_FREQ_TIMING_CLK), .prevTS_1_N_N_8(prevTS_1_N_N_8), 
            .\ramLineTapCS1[6] (ramLineTapCS1[6])) /* synthesis syn_module_defined=1 */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(142[17] 146[3])
    ZenDelayLineTA_U2 u_ramdelayCS2 (.\ramLineTapCS2[0] (ramLineTapCS2[0]), 
            .HI_FREQ_TIMING_CLK(HI_FREQ_TIMING_CLK), .prevTS_2_N_N_11(prevTS_2_N_N_11), 
            .\ramLineTapCS2[6] (ramLineTapCS2[6])) /* synthesis syn_module_defined=1 */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(151[17] 155[3])
    ZenDelayLineTA_U1 u_ramdelayCS3 (.\ramLineTapCS3[0] (ramLineTapCS3[0]), 
            .HI_FREQ_TIMING_CLK(HI_FREQ_TIMING_CLK), .prevTS_3_N_N_13(prevTS_3_N_N_13), 
            .\ramLineTapCS3[6] (ramLineTapCS3[6])) /* synthesis syn_module_defined=1 */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(160[17] 164[3])
    FD1S3AX sampledRW_97 (.D(RW_OUT_c_c), .CK(EARLY_CLK), .Q(sampledRW)) /* synthesis lse_init_val=0 */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(89[9] 115[5])
    defparam sampledRW_97.GSR = "ENABLED";
    GSR GSR_INST (.GSR(VCC_net));
    LUT4 prevTS_2_N_I_0_1_lut (.A(prevTS_2_N), .Z(prevTS_2_N_N_11)) /* synthesis lut_function=(!(A)) */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(111[37:48])
    defparam prevTS_2_N_I_0_1_lut.init = 16'h5555;
    LUT4 n582_bdd_4_lut_else_4_lut (.A(ramTap[7]), .B(A_c_28), .C(ramTap[1]), 
         .Z(n616)) /* synthesis lut_function=(A+(B+!(C))) */ ;
    defparam n582_bdd_4_lut_else_4_lut.init = 16'hefef;
    LUT4 n582_bdd_4_lut_then_4_lut (.A(sampledTS123), .B(ramLineTapTA[0]), 
         .C(A_c_28), .D(ramLineTapTA[7]), .Z(n617)) /* synthesis lut_function=(A (C)+!A ((C+(D))+!B)) */ ;
    defparam n582_bdd_4_lut_then_4_lut.init = 16'hf5f1;
    LUT4 INT_CLA_I_0_1_lut (.A(INT_CLA), .Z(CLA_N_c)) /* synthesis lut_function=(!(A)) */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(58[17:25])
    defparam INT_CLA_I_0_1_lut.init = 16'h5555;
    LUT4 n585_bdd_4_lut (.A(n585), .B(n618), .C(A_c_27), .D(n522), .Z(TA_N_c)) /* synthesis lut_function=(A (B+((D)+!C))+!A (B (C+(D))+!B (D))) */ ;
    defparam n585_bdd_4_lut.init = 16'hffca;
    LUT4 ramLineTapCS1_0__I_0_2_lut (.A(ramLineTapCS1[0]), .B(ramLineTapCS1[6]), 
         .Z(CS1)) /* synthesis lut_function=(!((B)+!A)) */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(141[15:53])
    defparam ramLineTapCS1_0__I_0_2_lut.init = 16'h2222;
    LUT4 romTap_15__bdd_3_lut (.A(romTap[15]), .B(romTap[11]), .C(A_c_28), 
         .Z(n585)) /* synthesis lut_function=(A+!(B (C))) */ ;
    defparam romTap_15__bdd_3_lut.init = 16'hbfbf;
    PFUMX i494 (.BLUT(n616), .ALUT(n617), .C0(n602), .Z(n618));
    LUT4 i2_4_lut (.A(ramLineTapCS4[0]), .B(ramLineTapCS2[0]), .C(ramLineTapCS4[6]), 
         .D(ramLineTapCS2[6]), .Z(n6)) /* synthesis lut_function=(!(A (B (C (D))+!B (C))+!A ((D)+!B))) */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(185[31:48])
    defparam i2_4_lut.init = 16'h0ace;
    LUT4 ramLineTapCS3_0__I_0_2_lut (.A(ramLineTapCS3[0]), .B(ramLineTapCS3[6]), 
         .Z(CS3)) /* synthesis lut_function=(!((B)+!A)) */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(159[15:53])
    defparam ramLineTapCS3_0__I_0_2_lut.init = 16'h2222;
    LUT4 ramLineTrigger_I_0_2_lut (.A(ramLineTrigger), .B(sampledRAM_CS_ADDR), 
         .Z(ramLineTapTA_7__N_6)) /* synthesis lut_function=(A (B)) */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(135[7:42])
    defparam ramLineTrigger_I_0_2_lut.init = 16'h8888;
    ZenPLL u_ZenPLL (.CLK_c(CLK_c), .RST_c(RST_c), .EARLY_CLK(EARLY_CLK), 
           .HI_FREQ_TIMING_CLK(HI_FREQ_TIMING_CLK), .LOCK_c(LOCK_c), .GND_net(GND_net)) /* synthesis NGD_DRC_MASK=1, syn_module_defined=1 */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(33[9] 41[3])
    LUT4 i446_4_lut (.A(romTap[0]), .B(sampledTS_N), .C(romEnd), .D(ROM_ADDR_N_69), 
         .Z(ROM_BUFFER_OE_N_c)) /* synthesis lut_function=(A (B (C)+!B !((D)+!C))+!A (B+!(D))) */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(195[23:78])
    defparam i446_4_lut.init = 16'hc4f5;
    LUT4 prevTS_1_N_I_0_1_lut (.A(prevTS_1_N), .Z(prevTS_1_N_N_8)) /* synthesis lut_function=(!(A)) */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(111[25:36])
    defparam prevTS_1_N_I_0_1_lut.init = 16'h5555;
    
endmodule
//
// Verilog Description of module ZenDelayLine
//

module ZenDelayLine (\romTap[0] , HI_FREQ_TIMING_CLK, romTap_15__N_5, 
            \romTap[11] , \romTap[13] , \romTap[14] , \romTap[15] ) /* synthesis syn_module_defined=1 */ ;
    output \romTap[0] ;
    input HI_FREQ_TIMING_CLK;
    input romTap_15__N_5;
    output \romTap[11] ;
    output \romTap[13] ;
    output \romTap[14] ;
    output \romTap[15] ;
    
    wire HI_FREQ_TIMING_CLK /* synthesis is_clock=1, SET_AS_NETWORK=HI_FREQ_TIMING_CLK */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(30[7:25])
    wire [15:0]TAP;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zendelayline.v(6[29:32])
    
    FD1S3AX delay_i0 (.D(romTap_15__N_5), .CK(HI_FREQ_TIMING_CLK), .Q(\romTap[0] )) /* synthesis lse_init_val=0, LSE_LINE_FILE_ID=3, LSE_LCOL=15, LSE_RCOL=3, LSE_LLINE=126, LSE_RLINE=130 */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zendelayline.v(11[12] 14[8])
    defparam delay_i0.GSR = "ENABLED";
    FD1S3AX delay_i1 (.D(\romTap[0] ), .CK(HI_FREQ_TIMING_CLK), .Q(TAP[1])) /* synthesis lse_init_val=0, LSE_LINE_FILE_ID=3, LSE_LCOL=15, LSE_RCOL=3, LSE_LLINE=126, LSE_RLINE=130 */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zendelayline.v(11[12] 14[8])
    defparam delay_i1.GSR = "ENABLED";
    FD1S3AX delay_i2 (.D(TAP[1]), .CK(HI_FREQ_TIMING_CLK), .Q(TAP[2])) /* synthesis lse_init_val=0, LSE_LINE_FILE_ID=3, LSE_LCOL=15, LSE_RCOL=3, LSE_LLINE=126, LSE_RLINE=130 */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zendelayline.v(11[12] 14[8])
    defparam delay_i2.GSR = "ENABLED";
    FD1S3AX delay_i3 (.D(TAP[2]), .CK(HI_FREQ_TIMING_CLK), .Q(TAP[3])) /* synthesis lse_init_val=0, LSE_LINE_FILE_ID=3, LSE_LCOL=15, LSE_RCOL=3, LSE_LLINE=126, LSE_RLINE=130 */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zendelayline.v(11[12] 14[8])
    defparam delay_i3.GSR = "ENABLED";
    FD1S3AX delay_i4 (.D(TAP[3]), .CK(HI_FREQ_TIMING_CLK), .Q(TAP[4])) /* synthesis lse_init_val=0, LSE_LINE_FILE_ID=3, LSE_LCOL=15, LSE_RCOL=3, LSE_LLINE=126, LSE_RLINE=130 */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zendelayline.v(11[12] 14[8])
    defparam delay_i4.GSR = "ENABLED";
    FD1S3AX delay_i5 (.D(TAP[4]), .CK(HI_FREQ_TIMING_CLK), .Q(TAP[5])) /* synthesis lse_init_val=0, LSE_LINE_FILE_ID=3, LSE_LCOL=15, LSE_RCOL=3, LSE_LLINE=126, LSE_RLINE=130 */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zendelayline.v(11[12] 14[8])
    defparam delay_i5.GSR = "ENABLED";
    FD1S3AX delay_i6 (.D(TAP[5]), .CK(HI_FREQ_TIMING_CLK), .Q(TAP[6])) /* synthesis lse_init_val=0, LSE_LINE_FILE_ID=3, LSE_LCOL=15, LSE_RCOL=3, LSE_LLINE=126, LSE_RLINE=130 */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zendelayline.v(11[12] 14[8])
    defparam delay_i6.GSR = "ENABLED";
    FD1S3AX delay_i7 (.D(TAP[6]), .CK(HI_FREQ_TIMING_CLK), .Q(TAP[7])) /* synthesis lse_init_val=0, LSE_LINE_FILE_ID=3, LSE_LCOL=15, LSE_RCOL=3, LSE_LLINE=126, LSE_RLINE=130 */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zendelayline.v(11[12] 14[8])
    defparam delay_i7.GSR = "ENABLED";
    FD1S3AX delay_i8 (.D(TAP[7]), .CK(HI_FREQ_TIMING_CLK), .Q(TAP[8])) /* synthesis lse_init_val=0, LSE_LINE_FILE_ID=3, LSE_LCOL=15, LSE_RCOL=3, LSE_LLINE=126, LSE_RLINE=130 */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zendelayline.v(11[12] 14[8])
    defparam delay_i8.GSR = "ENABLED";
    FD1S3AX delay_i9 (.D(TAP[8]), .CK(HI_FREQ_TIMING_CLK), .Q(TAP[9])) /* synthesis lse_init_val=0, LSE_LINE_FILE_ID=3, LSE_LCOL=15, LSE_RCOL=3, LSE_LLINE=126, LSE_RLINE=130 */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zendelayline.v(11[12] 14[8])
    defparam delay_i9.GSR = "ENABLED";
    FD1S3AX delay_i10 (.D(TAP[9]), .CK(HI_FREQ_TIMING_CLK), .Q(TAP[10])) /* synthesis lse_init_val=0, LSE_LINE_FILE_ID=3, LSE_LCOL=15, LSE_RCOL=3, LSE_LLINE=126, LSE_RLINE=130 */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zendelayline.v(11[12] 14[8])
    defparam delay_i10.GSR = "ENABLED";
    FD1S3AX delay_i11 (.D(TAP[10]), .CK(HI_FREQ_TIMING_CLK), .Q(\romTap[11] )) /* synthesis lse_init_val=0, LSE_LINE_FILE_ID=3, LSE_LCOL=15, LSE_RCOL=3, LSE_LLINE=126, LSE_RLINE=130 */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zendelayline.v(11[12] 14[8])
    defparam delay_i11.GSR = "ENABLED";
    FD1S3AX delay_i12 (.D(\romTap[11] ), .CK(HI_FREQ_TIMING_CLK), .Q(TAP[12])) /* synthesis lse_init_val=0, LSE_LINE_FILE_ID=3, LSE_LCOL=15, LSE_RCOL=3, LSE_LLINE=126, LSE_RLINE=130 */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zendelayline.v(11[12] 14[8])
    defparam delay_i12.GSR = "ENABLED";
    FD1S3AX delay_i13 (.D(TAP[12]), .CK(HI_FREQ_TIMING_CLK), .Q(\romTap[13] )) /* synthesis lse_init_val=0, LSE_LINE_FILE_ID=3, LSE_LCOL=15, LSE_RCOL=3, LSE_LLINE=126, LSE_RLINE=130 */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zendelayline.v(11[12] 14[8])
    defparam delay_i13.GSR = "ENABLED";
    FD1S3AX delay_i14 (.D(\romTap[13] ), .CK(HI_FREQ_TIMING_CLK), .Q(\romTap[14] )) /* synthesis lse_init_val=0, LSE_LINE_FILE_ID=3, LSE_LCOL=15, LSE_RCOL=3, LSE_LLINE=126, LSE_RLINE=130 */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zendelayline.v(11[12] 14[8])
    defparam delay_i14.GSR = "ENABLED";
    FD1S3AX delay_i15 (.D(\romTap[14] ), .CK(HI_FREQ_TIMING_CLK), .Q(\romTap[15] )) /* synthesis lse_init_val=0, LSE_LINE_FILE_ID=3, LSE_LCOL=15, LSE_RCOL=3, LSE_LLINE=126, LSE_RLINE=130 */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zendelayline.v(11[12] 14[8])
    defparam delay_i15.GSR = "ENABLED";
    
endmodule
//
// Verilog Description of module PUR
// module not written out since it is a black-box. 
//

//
// Verilog Description of module TSALL
// module not written out since it is a black-box. 
//

//
// Verilog Description of module ZenAddressDecode
//

module ZenAddressDecode (n522, A_c_27, A_c_28, RAM_ADDR_N_67, A_c_25, 
            A_c_24, A_c_30, A_c_23, A_c_29, A_c_26, A_c_31, ROM_ADDR_N_69) /* synthesis syn_module_defined=1 */ ;
    output n522;
    input A_c_27;
    input A_c_28;
    output RAM_ADDR_N_67;
    input A_c_25;
    input A_c_24;
    input A_c_30;
    input A_c_23;
    input A_c_29;
    input A_c_26;
    input A_c_31;
    output ROM_ADDR_N_69;
    
    
    wire n12;
    
    LUT4 i453_3_lut (.A(n522), .B(A_c_27), .C(A_c_28), .Z(RAM_ADDR_N_67)) /* synthesis lut_function=(!(A+((C)+!B))) */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zenaddressdecode.v(34[22:53])
    defparam i453_3_lut.init = 16'h0404;
    LUT4 i6_4_lut (.A(A_c_25), .B(n12), .C(A_c_24), .D(A_c_30), .Z(n522)) /* synthesis lut_function=(A+(B+(C+(D)))) */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zenaddressdecode.v(11[11] 14[16])
    defparam i6_4_lut.init = 16'hfffe;
    LUT4 i5_4_lut (.A(A_c_23), .B(A_c_29), .C(A_c_26), .D(A_c_31), .Z(n12)) /* synthesis lut_function=(A+(B+(C+(D)))) */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zenaddressdecode.v(11[11] 14[16])
    defparam i5_4_lut.init = 16'hfffe;
    LUT4 i458_3_lut (.A(n522), .B(A_c_27), .C(A_c_28), .Z(ROM_ADDR_N_69)) /* synthesis lut_function=(!(A+(B+!(C)))) */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zenaddressdecode.v(35[19:50])
    defparam i458_3_lut.init = 16'h1010;
    
endmodule
//
// Verilog Description of module ZenDelayLineTA
//

module ZenDelayLineTA (\ramLineTapTA[0] , HI_FREQ_TIMING_CLK, ramLineTapTA_7__N_6, 
            \ramLineTapTA[7] ) /* synthesis syn_module_defined=1 */ ;
    output \ramLineTapTA[0] ;
    input HI_FREQ_TIMING_CLK;
    input ramLineTapTA_7__N_6;
    output \ramLineTapTA[7] ;
    
    wire HI_FREQ_TIMING_CLK /* synthesis is_clock=1, SET_AS_NETWORK=HI_FREQ_TIMING_CLK */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(30[7:25])
    wire [7:0]TAP;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zendelaylineta.v(6[29:32])
    
    FD1S3AX delay_i0 (.D(ramLineTapTA_7__N_6), .CK(HI_FREQ_TIMING_CLK), 
            .Q(\ramLineTapTA[0] )) /* synthesis lse_init_val=0, LSE_LINE_FILE_ID=3, LSE_LCOL=17, LSE_RCOL=3, LSE_LLINE=133, LSE_RLINE=137 */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zendelaylineta.v(11[12] 14[8])
    defparam delay_i0.GSR = "ENABLED";
    FD1S3AX delay_i1 (.D(\ramLineTapTA[0] ), .CK(HI_FREQ_TIMING_CLK), .Q(TAP[1])) /* synthesis lse_init_val=0, LSE_LINE_FILE_ID=3, LSE_LCOL=17, LSE_RCOL=3, LSE_LLINE=133, LSE_RLINE=137 */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zendelaylineta.v(11[12] 14[8])
    defparam delay_i1.GSR = "ENABLED";
    FD1S3AX delay_i2 (.D(TAP[1]), .CK(HI_FREQ_TIMING_CLK), .Q(TAP[2])) /* synthesis lse_init_val=0, LSE_LINE_FILE_ID=3, LSE_LCOL=17, LSE_RCOL=3, LSE_LLINE=133, LSE_RLINE=137 */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zendelaylineta.v(11[12] 14[8])
    defparam delay_i2.GSR = "ENABLED";
    FD1S3AX delay_i3 (.D(TAP[2]), .CK(HI_FREQ_TIMING_CLK), .Q(TAP[3])) /* synthesis lse_init_val=0, LSE_LINE_FILE_ID=3, LSE_LCOL=17, LSE_RCOL=3, LSE_LLINE=133, LSE_RLINE=137 */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zendelaylineta.v(11[12] 14[8])
    defparam delay_i3.GSR = "ENABLED";
    FD1S3AX delay_i4 (.D(TAP[3]), .CK(HI_FREQ_TIMING_CLK), .Q(TAP[4])) /* synthesis lse_init_val=0, LSE_LINE_FILE_ID=3, LSE_LCOL=17, LSE_RCOL=3, LSE_LLINE=133, LSE_RLINE=137 */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zendelaylineta.v(11[12] 14[8])
    defparam delay_i4.GSR = "ENABLED";
    FD1S3AX delay_i5 (.D(TAP[4]), .CK(HI_FREQ_TIMING_CLK), .Q(TAP[5])) /* synthesis lse_init_val=0, LSE_LINE_FILE_ID=3, LSE_LCOL=17, LSE_RCOL=3, LSE_LLINE=133, LSE_RLINE=137 */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zendelaylineta.v(11[12] 14[8])
    defparam delay_i5.GSR = "ENABLED";
    FD1S3AX delay_i6 (.D(TAP[5]), .CK(HI_FREQ_TIMING_CLK), .Q(TAP[6])) /* synthesis lse_init_val=0, LSE_LINE_FILE_ID=3, LSE_LCOL=17, LSE_RCOL=3, LSE_LLINE=133, LSE_RLINE=137 */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zendelaylineta.v(11[12] 14[8])
    defparam delay_i6.GSR = "ENABLED";
    FD1S3AX delay_i7 (.D(TAP[6]), .CK(HI_FREQ_TIMING_CLK), .Q(\ramLineTapTA[7] )) /* synthesis lse_init_val=0, LSE_LINE_FILE_ID=3, LSE_LCOL=17, LSE_RCOL=3, LSE_LLINE=133, LSE_RLINE=137 */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zendelaylineta.v(11[12] 14[8])
    defparam delay_i7.GSR = "ENABLED";
    
endmodule
//
// Verilog Description of module ZenDelayLineTA_U0
//

module ZenDelayLineTA_U0 (\ramLineTapCS4[0] , HI_FREQ_TIMING_CLK, prevTS_4_N_N_15, 
            \ramLineTapCS4[6] ) /* synthesis syn_module_defined=1 */ ;
    output \ramLineTapCS4[0] ;
    input HI_FREQ_TIMING_CLK;
    input prevTS_4_N_N_15;
    output \ramLineTapCS4[6] ;
    
    wire HI_FREQ_TIMING_CLK /* synthesis is_clock=1, SET_AS_NETWORK=HI_FREQ_TIMING_CLK */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(30[7:25])
    wire [7:0]TAP;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zendelaylineta.v(6[29:32])
    
    FD1S3AX delay_i1 (.D(prevTS_4_N_N_15), .CK(HI_FREQ_TIMING_CLK), .Q(\ramLineTapCS4[0] )) /* synthesis lse_init_val=0, LSE_LINE_FILE_ID=3, LSE_LCOL=17, LSE_RCOL=3, LSE_LLINE=169, LSE_RLINE=173 */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zendelaylineta.v(11[12] 14[8])
    defparam delay_i1.GSR = "ENABLED";
    FD1S3AX delay_i2 (.D(\ramLineTapCS4[0] ), .CK(HI_FREQ_TIMING_CLK), .Q(TAP[1])) /* synthesis lse_init_val=0, LSE_LINE_FILE_ID=3, LSE_LCOL=17, LSE_RCOL=3, LSE_LLINE=169, LSE_RLINE=173 */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zendelaylineta.v(11[12] 14[8])
    defparam delay_i2.GSR = "ENABLED";
    FD1S3AX delay_i3 (.D(TAP[1]), .CK(HI_FREQ_TIMING_CLK), .Q(TAP[2])) /* synthesis lse_init_val=0, LSE_LINE_FILE_ID=3, LSE_LCOL=17, LSE_RCOL=3, LSE_LLINE=169, LSE_RLINE=173 */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zendelaylineta.v(11[12] 14[8])
    defparam delay_i3.GSR = "ENABLED";
    FD1S3AX delay_i4 (.D(TAP[2]), .CK(HI_FREQ_TIMING_CLK), .Q(TAP[3])) /* synthesis lse_init_val=0, LSE_LINE_FILE_ID=3, LSE_LCOL=17, LSE_RCOL=3, LSE_LLINE=169, LSE_RLINE=173 */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zendelaylineta.v(11[12] 14[8])
    defparam delay_i4.GSR = "ENABLED";
    FD1S3AX delay_i5 (.D(TAP[3]), .CK(HI_FREQ_TIMING_CLK), .Q(TAP[4])) /* synthesis lse_init_val=0, LSE_LINE_FILE_ID=3, LSE_LCOL=17, LSE_RCOL=3, LSE_LLINE=169, LSE_RLINE=173 */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zendelaylineta.v(11[12] 14[8])
    defparam delay_i5.GSR = "ENABLED";
    FD1S3AX delay_i6 (.D(TAP[4]), .CK(HI_FREQ_TIMING_CLK), .Q(TAP[5])) /* synthesis lse_init_val=0, LSE_LINE_FILE_ID=3, LSE_LCOL=17, LSE_RCOL=3, LSE_LLINE=169, LSE_RLINE=173 */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zendelaylineta.v(11[12] 14[8])
    defparam delay_i6.GSR = "ENABLED";
    FD1S3AX delay_i7 (.D(TAP[5]), .CK(HI_FREQ_TIMING_CLK), .Q(\ramLineTapCS4[6] )) /* synthesis lse_init_val=0, LSE_LINE_FILE_ID=3, LSE_LCOL=17, LSE_RCOL=3, LSE_LLINE=169, LSE_RLINE=173 */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zendelaylineta.v(11[12] 14[8])
    defparam delay_i7.GSR = "ENABLED";
    
endmodule
//
// Verilog Description of module ZenDelayLine_U4
//

module ZenDelayLine_U4 (\ramTap[1] , HI_FREQ_TIMING_CLK, \ramTap[0] , 
            ramTap_7__N_1, \ramTap[6] , \ramTap[7] ) /* synthesis syn_module_defined=1 */ ;
    output \ramTap[1] ;
    input HI_FREQ_TIMING_CLK;
    output \ramTap[0] ;
    input ramTap_7__N_1;
    output \ramTap[6] ;
    output \ramTap[7] ;
    
    wire HI_FREQ_TIMING_CLK /* synthesis is_clock=1, SET_AS_NETWORK=HI_FREQ_TIMING_CLK */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(30[7:25])
    wire [15:0]TAP;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zendelayline.v(6[29:32])
    
    FD1S3AX delay__0_i2 (.D(\ramTap[0] ), .CK(HI_FREQ_TIMING_CLK), .Q(\ramTap[1] ));   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zendelayline.v(11[12] 14[8])
    defparam delay__0_i2.GSR = "ENABLED";
    FD1S3AX delay__0_i1 (.D(ramTap_7__N_1), .CK(HI_FREQ_TIMING_CLK), .Q(\ramTap[0] ));   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zendelayline.v(11[12] 14[8])
    defparam delay__0_i1.GSR = "ENABLED";
    FD1S3AX delay__0_i3 (.D(\ramTap[1] ), .CK(HI_FREQ_TIMING_CLK), .Q(TAP[2]));   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zendelayline.v(11[12] 14[8])
    defparam delay__0_i3.GSR = "ENABLED";
    FD1S3AX delay__0_i4 (.D(TAP[2]), .CK(HI_FREQ_TIMING_CLK), .Q(TAP[3]));   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zendelayline.v(11[12] 14[8])
    defparam delay__0_i4.GSR = "ENABLED";
    FD1S3AX delay__0_i5 (.D(TAP[3]), .CK(HI_FREQ_TIMING_CLK), .Q(TAP[4]));   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zendelayline.v(11[12] 14[8])
    defparam delay__0_i5.GSR = "ENABLED";
    FD1S3AX delay__0_i6 (.D(TAP[4]), .CK(HI_FREQ_TIMING_CLK), .Q(TAP[5]));   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zendelayline.v(11[12] 14[8])
    defparam delay__0_i6.GSR = "ENABLED";
    FD1S3AX delay__0_i7 (.D(TAP[5]), .CK(HI_FREQ_TIMING_CLK), .Q(\ramTap[6] ));   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zendelayline.v(11[12] 14[8])
    defparam delay__0_i7.GSR = "ENABLED";
    FD1S3AX delay__0_i8 (.D(\ramTap[6] ), .CK(HI_FREQ_TIMING_CLK), .Q(\ramTap[7] ));   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zendelayline.v(11[12] 14[8])
    defparam delay__0_i8.GSR = "ENABLED";
    
endmodule
//
// Verilog Description of module ZenDelayLineTA_U3
//

module ZenDelayLineTA_U3 (\ramLineTapCS1[0] , HI_FREQ_TIMING_CLK, prevTS_1_N_N_8, 
            \ramLineTapCS1[6] ) /* synthesis syn_module_defined=1 */ ;
    output \ramLineTapCS1[0] ;
    input HI_FREQ_TIMING_CLK;
    input prevTS_1_N_N_8;
    output \ramLineTapCS1[6] ;
    
    wire HI_FREQ_TIMING_CLK /* synthesis is_clock=1, SET_AS_NETWORK=HI_FREQ_TIMING_CLK */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(30[7:25])
    wire [7:0]TAP;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zendelaylineta.v(6[29:32])
    
    FD1S3AX delay_i1 (.D(prevTS_1_N_N_8), .CK(HI_FREQ_TIMING_CLK), .Q(\ramLineTapCS1[0] )) /* synthesis lse_init_val=0, LSE_LINE_FILE_ID=3, LSE_LCOL=17, LSE_RCOL=3, LSE_LLINE=142, LSE_RLINE=146 */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zendelaylineta.v(11[12] 14[8])
    defparam delay_i1.GSR = "ENABLED";
    FD1S3AX delay_i2 (.D(\ramLineTapCS1[0] ), .CK(HI_FREQ_TIMING_CLK), .Q(TAP[1])) /* synthesis lse_init_val=0, LSE_LINE_FILE_ID=3, LSE_LCOL=17, LSE_RCOL=3, LSE_LLINE=142, LSE_RLINE=146 */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zendelaylineta.v(11[12] 14[8])
    defparam delay_i2.GSR = "ENABLED";
    FD1S3AX delay_i3 (.D(TAP[1]), .CK(HI_FREQ_TIMING_CLK), .Q(TAP[2])) /* synthesis lse_init_val=0, LSE_LINE_FILE_ID=3, LSE_LCOL=17, LSE_RCOL=3, LSE_LLINE=142, LSE_RLINE=146 */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zendelaylineta.v(11[12] 14[8])
    defparam delay_i3.GSR = "ENABLED";
    FD1S3AX delay_i4 (.D(TAP[2]), .CK(HI_FREQ_TIMING_CLK), .Q(TAP[3])) /* synthesis lse_init_val=0, LSE_LINE_FILE_ID=3, LSE_LCOL=17, LSE_RCOL=3, LSE_LLINE=142, LSE_RLINE=146 */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zendelaylineta.v(11[12] 14[8])
    defparam delay_i4.GSR = "ENABLED";
    FD1S3AX delay_i5 (.D(TAP[3]), .CK(HI_FREQ_TIMING_CLK), .Q(TAP[4])) /* synthesis lse_init_val=0, LSE_LINE_FILE_ID=3, LSE_LCOL=17, LSE_RCOL=3, LSE_LLINE=142, LSE_RLINE=146 */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zendelaylineta.v(11[12] 14[8])
    defparam delay_i5.GSR = "ENABLED";
    FD1S3AX delay_i6 (.D(TAP[4]), .CK(HI_FREQ_TIMING_CLK), .Q(TAP[5])) /* synthesis lse_init_val=0, LSE_LINE_FILE_ID=3, LSE_LCOL=17, LSE_RCOL=3, LSE_LLINE=142, LSE_RLINE=146 */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zendelaylineta.v(11[12] 14[8])
    defparam delay_i6.GSR = "ENABLED";
    FD1S3AX delay_i7 (.D(TAP[5]), .CK(HI_FREQ_TIMING_CLK), .Q(\ramLineTapCS1[6] )) /* synthesis lse_init_val=0, LSE_LINE_FILE_ID=3, LSE_LCOL=17, LSE_RCOL=3, LSE_LLINE=142, LSE_RLINE=146 */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zendelaylineta.v(11[12] 14[8])
    defparam delay_i7.GSR = "ENABLED";
    
endmodule
//
// Verilog Description of module ZenDelayLineTA_U2
//

module ZenDelayLineTA_U2 (\ramLineTapCS2[0] , HI_FREQ_TIMING_CLK, prevTS_2_N_N_11, 
            \ramLineTapCS2[6] ) /* synthesis syn_module_defined=1 */ ;
    output \ramLineTapCS2[0] ;
    input HI_FREQ_TIMING_CLK;
    input prevTS_2_N_N_11;
    output \ramLineTapCS2[6] ;
    
    wire HI_FREQ_TIMING_CLK /* synthesis is_clock=1, SET_AS_NETWORK=HI_FREQ_TIMING_CLK */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(30[7:25])
    wire [7:0]TAP;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zendelaylineta.v(6[29:32])
    
    FD1S3AX delay_i1 (.D(prevTS_2_N_N_11), .CK(HI_FREQ_TIMING_CLK), .Q(\ramLineTapCS2[0] )) /* synthesis lse_init_val=0, LSE_LINE_FILE_ID=3, LSE_LCOL=17, LSE_RCOL=3, LSE_LLINE=151, LSE_RLINE=155 */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zendelaylineta.v(11[12] 14[8])
    defparam delay_i1.GSR = "ENABLED";
    FD1S3AX delay_i2 (.D(\ramLineTapCS2[0] ), .CK(HI_FREQ_TIMING_CLK), .Q(TAP[1])) /* synthesis lse_init_val=0, LSE_LINE_FILE_ID=3, LSE_LCOL=17, LSE_RCOL=3, LSE_LLINE=151, LSE_RLINE=155 */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zendelaylineta.v(11[12] 14[8])
    defparam delay_i2.GSR = "ENABLED";
    FD1S3AX delay_i3 (.D(TAP[1]), .CK(HI_FREQ_TIMING_CLK), .Q(TAP[2])) /* synthesis lse_init_val=0, LSE_LINE_FILE_ID=3, LSE_LCOL=17, LSE_RCOL=3, LSE_LLINE=151, LSE_RLINE=155 */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zendelaylineta.v(11[12] 14[8])
    defparam delay_i3.GSR = "ENABLED";
    FD1S3AX delay_i4 (.D(TAP[2]), .CK(HI_FREQ_TIMING_CLK), .Q(TAP[3])) /* synthesis lse_init_val=0, LSE_LINE_FILE_ID=3, LSE_LCOL=17, LSE_RCOL=3, LSE_LLINE=151, LSE_RLINE=155 */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zendelaylineta.v(11[12] 14[8])
    defparam delay_i4.GSR = "ENABLED";
    FD1S3AX delay_i5 (.D(TAP[3]), .CK(HI_FREQ_TIMING_CLK), .Q(TAP[4])) /* synthesis lse_init_val=0, LSE_LINE_FILE_ID=3, LSE_LCOL=17, LSE_RCOL=3, LSE_LLINE=151, LSE_RLINE=155 */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zendelaylineta.v(11[12] 14[8])
    defparam delay_i5.GSR = "ENABLED";
    FD1S3AX delay_i6 (.D(TAP[4]), .CK(HI_FREQ_TIMING_CLK), .Q(TAP[5])) /* synthesis lse_init_val=0, LSE_LINE_FILE_ID=3, LSE_LCOL=17, LSE_RCOL=3, LSE_LLINE=151, LSE_RLINE=155 */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zendelaylineta.v(11[12] 14[8])
    defparam delay_i6.GSR = "ENABLED";
    FD1S3AX delay_i7 (.D(TAP[5]), .CK(HI_FREQ_TIMING_CLK), .Q(\ramLineTapCS2[6] )) /* synthesis lse_init_val=0, LSE_LINE_FILE_ID=3, LSE_LCOL=17, LSE_RCOL=3, LSE_LLINE=151, LSE_RLINE=155 */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zendelaylineta.v(11[12] 14[8])
    defparam delay_i7.GSR = "ENABLED";
    
endmodule
//
// Verilog Description of module ZenDelayLineTA_U1
//

module ZenDelayLineTA_U1 (\ramLineTapCS3[0] , HI_FREQ_TIMING_CLK, prevTS_3_N_N_13, 
            \ramLineTapCS3[6] ) /* synthesis syn_module_defined=1 */ ;
    output \ramLineTapCS3[0] ;
    input HI_FREQ_TIMING_CLK;
    input prevTS_3_N_N_13;
    output \ramLineTapCS3[6] ;
    
    wire HI_FREQ_TIMING_CLK /* synthesis is_clock=1, SET_AS_NETWORK=HI_FREQ_TIMING_CLK */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(30[7:25])
    wire [7:0]TAP;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zendelaylineta.v(6[29:32])
    
    FD1S3AX delay_i1 (.D(prevTS_3_N_N_13), .CK(HI_FREQ_TIMING_CLK), .Q(\ramLineTapCS3[0] )) /* synthesis lse_init_val=0, LSE_LINE_FILE_ID=3, LSE_LCOL=17, LSE_RCOL=3, LSE_LLINE=160, LSE_RLINE=164 */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zendelaylineta.v(11[12] 14[8])
    defparam delay_i1.GSR = "ENABLED";
    FD1S3AX delay_i2 (.D(\ramLineTapCS3[0] ), .CK(HI_FREQ_TIMING_CLK), .Q(TAP[1])) /* synthesis lse_init_val=0, LSE_LINE_FILE_ID=3, LSE_LCOL=17, LSE_RCOL=3, LSE_LLINE=160, LSE_RLINE=164 */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zendelaylineta.v(11[12] 14[8])
    defparam delay_i2.GSR = "ENABLED";
    FD1S3AX delay_i3 (.D(TAP[1]), .CK(HI_FREQ_TIMING_CLK), .Q(TAP[2])) /* synthesis lse_init_val=0, LSE_LINE_FILE_ID=3, LSE_LCOL=17, LSE_RCOL=3, LSE_LLINE=160, LSE_RLINE=164 */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zendelaylineta.v(11[12] 14[8])
    defparam delay_i3.GSR = "ENABLED";
    FD1S3AX delay_i4 (.D(TAP[2]), .CK(HI_FREQ_TIMING_CLK), .Q(TAP[3])) /* synthesis lse_init_val=0, LSE_LINE_FILE_ID=3, LSE_LCOL=17, LSE_RCOL=3, LSE_LLINE=160, LSE_RLINE=164 */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zendelaylineta.v(11[12] 14[8])
    defparam delay_i4.GSR = "ENABLED";
    FD1S3AX delay_i5 (.D(TAP[3]), .CK(HI_FREQ_TIMING_CLK), .Q(TAP[4])) /* synthesis lse_init_val=0, LSE_LINE_FILE_ID=3, LSE_LCOL=17, LSE_RCOL=3, LSE_LLINE=160, LSE_RLINE=164 */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zendelaylineta.v(11[12] 14[8])
    defparam delay_i5.GSR = "ENABLED";
    FD1S3AX delay_i6 (.D(TAP[4]), .CK(HI_FREQ_TIMING_CLK), .Q(TAP[5])) /* synthesis lse_init_val=0, LSE_LINE_FILE_ID=3, LSE_LCOL=17, LSE_RCOL=3, LSE_LLINE=160, LSE_RLINE=164 */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zendelaylineta.v(11[12] 14[8])
    defparam delay_i6.GSR = "ENABLED";
    FD1S3AX delay_i7 (.D(TAP[5]), .CK(HI_FREQ_TIMING_CLK), .Q(\ramLineTapCS3[6] )) /* synthesis lse_init_val=0, LSE_LINE_FILE_ID=3, LSE_LCOL=17, LSE_RCOL=3, LSE_LLINE=160, LSE_RLINE=164 */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zendelaylineta.v(11[12] 14[8])
    defparam delay_i7.GSR = "ENABLED";
    
endmodule
//
// Verilog Description of module ZenPLL
//

module ZenPLL (CLK_c, RST_c, EARLY_CLK, HI_FREQ_TIMING_CLK, LOCK_c, 
            GND_net) /* synthesis NGD_DRC_MASK=1, syn_module_defined=1 */ ;
    input CLK_c;
    input RST_c;
    output EARLY_CLK;
    output HI_FREQ_TIMING_CLK;
    output LOCK_c;
    input GND_net;
    
    wire CLK_c /* synthesis is_clock=1 */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(5[13:16])
    wire CLKOP /* synthesis is_clock=1 */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zenpll.v(11[17:22])
    wire EARLY_CLK /* synthesis is_clock=1, SET_AS_NETWORK=EARLY_CLK */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(29[7:16])
    wire HI_FREQ_TIMING_CLK /* synthesis is_clock=1, SET_AS_NETWORK=HI_FREQ_TIMING_CLK */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(30[7:25])
    
    EHXPLLJ PLLInst_0 (.CLKI(CLK_c), .CLKFB(CLKOP), .PHASESEL0(GND_net), 
            .PHASESEL1(GND_net), .PHASEDIR(GND_net), .PHASESTEP(GND_net), 
            .LOADREG(GND_net), .STDBY(GND_net), .PLLWAKESYNC(GND_net), 
            .RST(RST_c), .RESETC(GND_net), .RESETD(GND_net), .RESETM(GND_net), 
            .ENCLKOP(GND_net), .ENCLKOS(GND_net), .ENCLKOS2(GND_net), 
            .ENCLKOS3(GND_net), .PLLCLK(GND_net), .PLLRST(GND_net), .PLLSTB(GND_net), 
            .PLLWE(GND_net), .PLLDATI0(GND_net), .PLLDATI1(GND_net), .PLLDATI2(GND_net), 
            .PLLDATI3(GND_net), .PLLDATI4(GND_net), .PLLDATI5(GND_net), 
            .PLLDATI6(GND_net), .PLLDATI7(GND_net), .PLLADDR0(GND_net), 
            .PLLADDR1(GND_net), .PLLADDR2(GND_net), .PLLADDR3(GND_net), 
            .PLLADDR4(GND_net), .CLKOP(CLKOP), .CLKOS(EARLY_CLK), .CLKOS3(HI_FREQ_TIMING_CLK), 
            .LOCK(LOCK_c)) /* synthesis FREQUENCY_PIN_CLKOS3="400.000000", FREQUENCY_PIN_CLKOS2="200.000000", FREQUENCY_PIN_CLKOS="50.000000", FREQUENCY_PIN_CLKOP="50.000000", FREQUENCY_PIN_CLKI="50.000000", ICP_CURRENT="7", LPF_RESISTOR="72", syn_instantiated=1, LSE_LINE_FILE_ID=3, LSE_LCOL=9, LSE_RCOL=3, LSE_LLINE=33, LSE_RLINE=41 */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(33[9] 41[3])
    defparam PLLInst_0.CLKI_DIV = 1;
    defparam PLLInst_0.CLKFB_DIV = 1;
    defparam PLLInst_0.CLKOP_DIV = 8;
    defparam PLLInst_0.CLKOS_DIV = 8;
    defparam PLLInst_0.CLKOS2_DIV = 2;
    defparam PLLInst_0.CLKOS3_DIV = 1;
    defparam PLLInst_0.CLKOP_ENABLE = "ENABLED";
    defparam PLLInst_0.CLKOS_ENABLE = "ENABLED";
    defparam PLLInst_0.CLKOS2_ENABLE = "ENABLED";
    defparam PLLInst_0.CLKOS3_ENABLE = "ENABLED";
    defparam PLLInst_0.VCO_BYPASS_A0 = "DISABLED";
    defparam PLLInst_0.VCO_BYPASS_B0 = "DISABLED";
    defparam PLLInst_0.VCO_BYPASS_C0 = "DISABLED";
    defparam PLLInst_0.VCO_BYPASS_D0 = "DISABLED";
    defparam PLLInst_0.CLKOP_CPHASE = 7;
    defparam PLLInst_0.CLKOS_CPHASE = 12;
    defparam PLLInst_0.CLKOS2_CPHASE = 2;
    defparam PLLInst_0.CLKOS3_CPHASE = 0;
    defparam PLLInst_0.CLKOP_FPHASE = 0;
    defparam PLLInst_0.CLKOS_FPHASE = 6;
    defparam PLLInst_0.CLKOS2_FPHASE = 1;
    defparam PLLInst_0.CLKOS3_FPHASE = 4;
    defparam PLLInst_0.FEEDBK_PATH = "CLKOP";
    defparam PLLInst_0.FRACN_ENABLE = "DISABLED";
    defparam PLLInst_0.FRACN_DIV = 0;
    defparam PLLInst_0.CLKOP_TRIM_POL = "RISING";
    defparam PLLInst_0.CLKOP_TRIM_DELAY = 0;
    defparam PLLInst_0.CLKOS_TRIM_POL = "RISING";
    defparam PLLInst_0.CLKOS_TRIM_DELAY = 0;
    defparam PLLInst_0.PLL_USE_WB = "DISABLED";
    defparam PLLInst_0.PREDIVIDER_MUXA1 = 0;
    defparam PLLInst_0.PREDIVIDER_MUXB1 = 0;
    defparam PLLInst_0.PREDIVIDER_MUXC1 = 0;
    defparam PLLInst_0.PREDIVIDER_MUXD1 = 0;
    defparam PLLInst_0.OUTDIVIDER_MUXA2 = "DIVA";
    defparam PLLInst_0.OUTDIVIDER_MUXB2 = "DIVB";
    defparam PLLInst_0.OUTDIVIDER_MUXC2 = "DIVC";
    defparam PLLInst_0.OUTDIVIDER_MUXD2 = "DIVD";
    defparam PLLInst_0.PLL_LOCK_MODE = 0;
    defparam PLLInst_0.STDBY_ENABLE = "DISABLED";
    defparam PLLInst_0.DPHASE_SOURCE = "DISABLED";
    defparam PLLInst_0.PLLRST_ENA = "ENABLED";
    defparam PLLInst_0.MRST_ENA = "DISABLED";
    defparam PLLInst_0.DCRST_ENA = "DISABLED";
    defparam PLLInst_0.DDRST_ENA = "DISABLED";
    defparam PLLInst_0.INTFB_WAKE = "DISABLED";
    
endmodule
