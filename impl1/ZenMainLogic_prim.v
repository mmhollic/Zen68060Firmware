// Verilog netlist produced by program LSE :  version Diamond (64-bit) 3.14.0.75.2
// Netlist written on Thu Dec 31 16:09:06 2026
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
    wire ROM_CS_N_c /* synthesis DOUT="TRUE", SLEWRATE="FAST" */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(15[14:22])
    wire ROM_OE_N_c /* synthesis DOUT="TRUE", SLEWRATE="FAST" */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(16[14:22])
    wire ROM_BUFFER_OE_N_c /* synthesis DOUT="TRUE", SLEWRATE="FAST" */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(17[14:29])
    wire EARLY_CLK /* synthesis is_clock=1, SET_AS_NETWORK=EARLY_CLK */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(31[7:16])
    wire HI_FREQ_TIMING_CLK /* synthesis is_clock=1, SET_AS_NETWORK=HI_FREQ_TIMING_CLK */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(32[7:25])
    
    wire GND_net, VCC_net, LOCK_c, RST_c, A_c_31, A_c_30, A_c_29, 
        A_c_28, A_c_27, A_c_26, A_c_25, A_c_24, A_c_23, TS_N_c, 
        SIZ0_c, SIZ1_c, INT_RAM_LINE_CS_N, ramTrigger, romReadTrigger, 
        sampledRW, sampledTS1Rom, sampledTS12Rom, sampledTS123RamLine, 
        ramLineTrigger, prevTS_1_N, prevTS_2_N, prevTS_3_N;
    wire [7:0]ramTap;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(121[13:19])
    wire [7:0]ramRotate;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(127[13:22])
    wire [31:0]LineShift;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(139[14:23])
    wire [7:0]ramLineTapTA;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(148[13:25])
    wire [7:0]romReadTap;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(161[13:23])
    
    wire TS_N_N_32, prevTS_1_N_N_34, prevTS_3_N_N_38, sampledTS123RamLine_N_29, 
        INT_RAM_CS_N_N_18, INT_RAM_CS_N_N_16, n272, INT_RAM_LINE_CS_N_N_24, 
        RAM_LINE_TA_N_N_47, romReadTap_5__N_2, n610, n609, n608, n607, 
        n12, n612, n8, n4, n611;
    
    VHI i2 (.Z(VCC_net));
    ZenDelayLineTA u_romReaddelay (.\romReadTap[0] (romReadTap[0]), .HI_FREQ_TIMING_CLK(HI_FREQ_TIMING_CLK), 
            .romReadTap_5__N_2(romReadTap_5__N_2), .\romReadTap[1] (romReadTap[1]), 
            .\romReadTap[2] (romReadTap[2]), .\romReadTap[3] (romReadTap[3]), 
            .\romReadTap[4] (romReadTap[4]), .\romReadTap[5] (romReadTap[5])) /* synthesis syn_module_defined=1 */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(162[17] 166[3])
    IB A_pad_26 (.I(A[26]), .O(A_c_26));   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(4[21:22])
    LUT4 i489_4_lut (.A(n611), .B(sampledTS1Rom), .C(sampledTS12Rom), 
         .D(sampledRW), .Z(ROM_CS_N_c)) /* synthesis lut_function=(A+!(B (C+!(D))+!B (C (D)))) */ ;
    defparam i489_4_lut.init = 16'hafbb;
    LUT4 i487_2_lut_3_lut_4_lut (.A(SIZ1_c), .B(SIZ0_c), .C(sampledTS12Rom), 
         .D(n610), .Z(CLA_N_c)) /* synthesis lut_function=((((D)+!C)+!B)+!A) */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(64[29:50])
    defparam i487_2_lut_3_lut_4_lut.init = 16'hff7f;
    FD1S3AX ramTrigger_95 (.D(TS_N_N_32), .CK(EARLY_CLK), .Q(ramTrigger)) /* synthesis lse_init_val=0 */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(92[9] 116[5])
    defparam ramTrigger_95.GSR = "ENABLED";
    FD1S3AY prevTS_1_N_96 (.D(TS_N_c), .CK(EARLY_CLK), .Q(prevTS_1_N)) /* synthesis lse_init_val=1 */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(92[9] 116[5])
    defparam prevTS_1_N_96.GSR = "ENABLED";
    FD1S3AY prevTS_2_N_97 (.D(prevTS_1_N), .CK(EARLY_CLK), .Q(prevTS_2_N)) /* synthesis lse_init_val=1 */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(92[9] 116[5])
    defparam prevTS_2_N_97.GSR = "ENABLED";
    FD1S3AY prevTS_3_N_98 (.D(prevTS_2_N), .CK(EARLY_CLK), .Q(prevTS_3_N)) /* synthesis lse_init_val=1 */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(92[9] 116[5])
    defparam prevTS_3_N_98.GSR = "ENABLED";
    FD1S3AX romReadTrigger_100 (.D(prevTS_1_N_N_34), .CK(EARLY_CLK), .Q(romReadTrigger)) /* synthesis lse_init_val=0 */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(92[9] 116[5])
    defparam romReadTrigger_100.GSR = "ENABLED";
    LUT4 prevTS_1_N_I_0_1_lut (.A(prevTS_1_N), .Z(prevTS_1_N_N_34)) /* synthesis lut_function=(!(A)) */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(107[21:32])
    defparam prevTS_1_N_I_0_1_lut.init = 16'h5555;
    FD1S3AX ramLineTrigger_101 (.D(prevTS_3_N_N_38), .CK(EARLY_CLK), .Q(ramLineTrigger)) /* synthesis lse_init_val=0 */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(92[9] 116[5])
    defparam ramLineTrigger_101.GSR = "ENABLED";
    FD1S3JX sampledTS1Rom_102 (.D(prevTS_1_N_N_34), .CK(EARLY_CLK), .PD(TS_N_N_32), 
            .Q(sampledTS1Rom)) /* synthesis lse_init_val=1 */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(92[9] 116[5])
    defparam sampledTS1Rom_102.GSR = "ENABLED";
    FD1S3AY sampledTS12Rom_103 (.D(sampledTS123RamLine_N_29), .CK(EARLY_CLK), 
            .Q(sampledTS12Rom)) /* synthesis lse_init_val=1 */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(92[9] 116[5])
    defparam sampledTS12Rom_103.GSR = "ENABLED";
    FD1S3JX sampledTS123RamLine_104 (.D(sampledTS123RamLine_N_29), .CK(EARLY_CLK), 
            .PD(prevTS_3_N_N_38), .Q(sampledTS123RamLine)) /* synthesis lse_init_val=1 */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(92[9] 116[5])
    defparam sampledTS123RamLine_104.GSR = "ENABLED";
    IB A_pad_27 (.I(A[27]), .O(A_c_27));   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(4[21:22])
    IB A_pad_28 (.I(A[28]), .O(A_c_28));   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(4[21:22])
    LUT4 i2_4_lut (.A(n608), .B(n4), .C(ramTap[7]), .D(ramTap[0]), .Z(TA_N_c)) /* synthesis lut_function=(A (B)+!A (B (C+!(D)))) */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(86[16:47])
    defparam i2_4_lut.init = 16'hc8cc;
    IB A_pad_29 (.I(A[29]), .O(A_c_29));   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(4[21:22])
    IB A_pad_30 (.I(A[30]), .O(A_c_30));   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(4[21:22])
    LUT4 prevTS_3_N_I_0_113_1_lut (.A(prevTS_3_N), .Z(prevTS_3_N_N_38)) /* synthesis lut_function=(!(A)) */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(110[21:32])
    defparam prevTS_3_N_I_0_113_1_lut.init = 16'h5555;
    IB A_pad_24 (.I(A[24]), .O(A_c_24));   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(4[21:22])
    IB A_pad_31 (.I(A[31]), .O(A_c_31));   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(4[21:22])
    LUT4 i1_4_lut (.A(prevTS_3_N), .B(RAM_LINE_TA_N_N_47), .C(n611), .D(n609), 
         .Z(n4)) /* synthesis lut_function=(!(A (B (D))+!A (B ((D)+!C)+!B !(C)))) */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(86[16:47])
    defparam i1_4_lut.init = 16'h32fa;
    LUT4 RAM_LINE_TA_N_I_19_3_lut (.A(ramLineTapTA[0]), .B(sampledTS123RamLine), 
         .C(ramLineTapTA[6]), .Z(RAM_LINE_TA_N_N_47)) /* synthesis lut_function=(A (B+!(C))+!A (B)) */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(154[27:85])
    defparam RAM_LINE_TA_N_I_19_3_lut.init = 16'hcece;
    IB RST_pad (.I(RST), .O(RST_c));   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(3[13:16])
    ZenShiftRotate u_LineShift (.HI_FREQ_TIMING_CLK(HI_FREQ_TIMING_CLK), .\LineShift[31] (LineShift[31]), 
            .\LineShift[6] (LineShift[6]), .sampledTS123RamLine(sampledTS123RamLine)) /* synthesis syn_module_defined=1 */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(142[17] 146[3])
    IB A_pad_25 (.I(A[25]), .O(A_c_25));   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(4[21:22])
    LUT4 i494_4_lut (.A(romReadTap[1]), .B(n611), .C(n12), .D(n8), .Z(ROM_BUFFER_OE_N_c)) /* synthesis lut_function=(A (B)+!A (B+!(C+(D)))) */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(173[26:142])
    defparam i494_4_lut.init = 16'hcccd;
    LUT4 INT_RAM_CS_N_I_9_4_lut (.A(INT_RAM_CS_N_N_18), .B(n608), .C(ramTrigger), 
         .D(ramRotate[7]), .Z(INT_RAM_CS_N_N_16)) /* synthesis lut_function=(!(A (B)+!A (B+!(C (D))))) */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(133[25:118])
    defparam INT_RAM_CS_N_I_9_4_lut.init = 16'h3222;
    LUT4 ramTap_0__I_0_112_4_lut (.A(ramTap[0]), .B(ramTap[5]), .C(ramTap[6]), 
         .D(sampledRW), .Z(INT_RAM_CS_N_N_18)) /* synthesis lut_function=(!((B (C+!(D))+!B (C (D)))+!A)) */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(133[27:77])
    defparam ramTap_0__I_0_112_4_lut.init = 16'h0a22;
    LUT4 INT_RAM_LINE_CS_N_I_12_4_lut (.A(INT_RAM_LINE_CS_N_N_24), .B(n609), 
         .C(sampledTS123RamLine), .D(sampledRW), .Z(INT_RAM_LINE_CS_N)) /* synthesis lut_function=(!(A (B (C (D)))+!A (B (C+!(D))))) */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(140[29:124])
    defparam INT_RAM_LINE_CS_N_I_12_4_lut.init = 16'h3fbb;
    LUT4 i5_4_lut (.A(sampledTS1Rom), .B(romReadTap[3]), .C(romReadTap[2]), 
         .D(romReadTap[5]), .Z(n12)) /* synthesis lut_function=(A+(B+(C+(D)))) */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(173[28:127])
    defparam i5_4_lut.init = 16'hfffe;
    LUT4 LineShift_31__I_0_3_lut (.A(LineShift[31]), .B(prevTS_1_N), .C(LineShift[6]), 
         .Z(INT_RAM_LINE_CS_N_N_24)) /* synthesis lut_function=(A (B+(C))) */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(140[62:103])
    defparam LineShift_31__I_0_3_lut.init = 16'ha8a8;
    OB ROM_BUFFER_OE_N_pad (.I(ROM_BUFFER_OE_N_c), .O(ROM_BUFFER_OE_N));   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(17[14:29])
    OB ROM_OE_N_pad (.I(ROM_OE_N_c), .O(ROM_OE_N));   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(16[14:22])
    OB CLA_N_pad (.I(CLA_N_c), .O(CLA_N));   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(12[14:19])
    OB ROM_CS_N_pad (.I(ROM_CS_N_c), .O(ROM_CS_N));   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(15[14:22])
    OB TA_N_pad (.I(TA_N_c), .O(TA_N));   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(11[14:18])
    ZenAddressDecode u_decode (.A_c_27(A_c_27), .A_c_28(A_c_28), .n610(n610), 
            .romReadTrigger(romReadTrigger), .romReadTap_5__N_2(romReadTap_5__N_2), 
            .A_c_23(A_c_23), .A_c_29(A_c_29), .A_c_26(A_c_26), .A_c_31(A_c_31), 
            .n611(n611), .n612(n612), .n609(n609), .A_c_25(A_c_25), 
            .A_c_24(A_c_24), .A_c_30(A_c_30), .n608(n608)) /* synthesis syn_module_defined=1 */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(59[22] 63[3])
    OB RW_OUT_pad (.I(RW_OUT_c_c), .O(RW_OUT));   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(10[14:20])
    OB RAM_OE_N_pad (.I(RAM_OE_N_c), .O(RAM_OE_N));   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(14[14:22])
    OB RAM_CS_N_pad (.I(RAM_CS_N_c), .O(RAM_CS_N));   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(13[14:22])
    FD1S3AX sampledRW_94 (.D(RW_OUT_c_c), .CK(EARLY_CLK), .Q(sampledRW)) /* synthesis lse_init_val=0 */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(92[9] 116[5])
    defparam sampledRW_94.GSR = "ENABLED";
    OB LOCK_pad (.I(LOCK_c), .O(LOCK));   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(2[14:18])
    IB A_pad_23 (.I(A[23]), .O(A_c_23));   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(4[21:22])
    IB CLK_pad (.I(CLK), .O(CLK_c));   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(5[13:16])
    IB TS_N_pad (.I(TS_N), .O(TS_N_c));   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(6[13:17])
    IB RW_OUT_c_pad (.I(RW_IN), .O(RW_OUT_c_c));   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(7[13:18])
    IB SIZ0_pad (.I(SIZ0), .O(SIZ0_c));   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(8[13:17])
    IB SIZ1_pad (.I(SIZ1), .O(SIZ1_c));   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(9[13:17])
    ZenShiftRotate8 u_ramShift8 (.HI_FREQ_TIMING_CLK(HI_FREQ_TIMING_CLK), 
            .n272(n272), .\ramRotate[7] (ramRotate[7])) /* synthesis syn_module_defined=1 */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(128[18] 132[3])
    LUT4 i1_2_lut_rep_9 (.A(SIZ1_c), .B(SIZ0_c), .Z(n612)) /* synthesis lut_function=(A (B)) */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(64[29:50])
    defparam i1_2_lut_rep_9.init = 16'h8888;
    LUT4 ramTrigger_I_0_108_2_lut_rep_4_3_lut_4_lut (.A(SIZ1_c), .B(SIZ0_c), 
         .C(ramTrigger), .D(n610), .Z(n607)) /* synthesis lut_function=(!(A (B+((D)+!C))+!A ((D)+!C))) */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(64[29:50])
    defparam ramTrigger_I_0_108_2_lut_rep_4_3_lut_4_lut.init = 16'h0070;
    LUT4 TS_N_I_0_1_lut (.A(TS_N_c), .Z(TS_N_N_32)) /* synthesis lut_function=(!(A)) */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(100[17:22])
    defparam TS_N_I_0_1_lut.init = 16'h5555;
    LUT4 i1_2_lut (.A(romReadTap[0]), .B(romReadTap[4]), .Z(n8)) /* synthesis lut_function=(A+(B)) */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(173[28:127])
    defparam i1_2_lut.init = 16'heeee;
    LUT4 i190_1_lut_2_lut_3_lut_4_lut (.A(SIZ1_c), .B(SIZ0_c), .C(ramTrigger), 
         .D(n610), .Z(n272)) /* synthesis lut_function=(A (B+((D)+!C))+!A ((D)+!C)) */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(64[29:50])
    defparam i190_1_lut_2_lut_3_lut_4_lut.init = 16'hff8f;
    ZenDelayLineTA_U1 u_ramdelay (.HI_FREQ_TIMING_CLK(HI_FREQ_TIMING_CLK), 
            .\ramTap[0] (ramTap[0]), .n607(n607), .\ramTap[5] (ramTap[5]), 
            .\ramTap[6] (ramTap[6]), .\ramTap[7] (ramTap[7])) /* synthesis syn_module_defined=1 */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(122[17] 126[3])
    ZenDelayLineTA_U0 u_ramdelayTA (.\ramLineTapTA[0] (ramLineTapTA[0]), .HI_FREQ_TIMING_CLK(HI_FREQ_TIMING_CLK), 
            .ramLineTrigger(ramLineTrigger), .\ramLineTapTA[6] (ramLineTapTA[6])) /* synthesis syn_module_defined=1 */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(149[17] 153[3])
    GSR GSR_INST (.GSR(VCC_net));
    LUT4 i496_3_lut (.A(n611), .B(sampledTS12Rom), .C(sampledRW), .Z(ROM_OE_N_c)) /* synthesis lut_function=(A+!(B (C))) */ ;
    defparam i496_3_lut.init = 16'hbfbf;
    PUR PUR_INST (.PUR(VCC_net));
    defparam PUR_INST.RST_PULSE = 1;
    LUT4 INT_RAM_LINE_CS_N_I_0_2_lut (.A(INT_RAM_LINE_CS_N), .B(INT_RAM_CS_N_N_16), 
         .Z(RAM_CS_N_c)) /* synthesis lut_function=(!((B)+!A)) */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(87[20:50])
    defparam INT_RAM_LINE_CS_N_I_0_2_lut.init = 16'h2222;
    VLO i1 (.Z(GND_net));
    TSALL TSALL_INST (.TSALL(GND_net));
    LUT4 i492_3_lut (.A(prevTS_2_N), .B(prevTS_1_N), .C(TS_N_c), .Z(sampledTS123RamLine_N_29)) /* synthesis lut_function=(!(A (B (C)))) */ ;
    defparam i492_3_lut.init = 16'h7f7f;
    LUT4 i284_4_lut (.A(INT_RAM_CS_N_N_16), .B(RW_OUT_c_c), .C(INT_RAM_LINE_CS_N), 
         .D(n609), .Z(RAM_OE_N_c)) /* synthesis lut_function=(A ((C (D))+!B)+!A ((C+!(D))+!B)) */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(135[20:86])
    defparam i284_4_lut.init = 16'hf377;
    ZenPLL u_ZenPLL (.CLK_c(CLK_c), .RST_c(RST_c), .EARLY_CLK(EARLY_CLK), 
           .HI_FREQ_TIMING_CLK(HI_FREQ_TIMING_CLK), .LOCK_c(LOCK_c), .GND_net(GND_net)) /* synthesis NGD_DRC_MASK=1, syn_module_defined=1 */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(35[9] 43[3])
    
endmodule
//
// Verilog Description of module ZenDelayLineTA
//

module ZenDelayLineTA (\romReadTap[0] , HI_FREQ_TIMING_CLK, romReadTap_5__N_2, 
            \romReadTap[1] , \romReadTap[2] , \romReadTap[3] , \romReadTap[4] , 
            \romReadTap[5] ) /* synthesis syn_module_defined=1 */ ;
    output \romReadTap[0] ;
    input HI_FREQ_TIMING_CLK;
    input romReadTap_5__N_2;
    output \romReadTap[1] ;
    output \romReadTap[2] ;
    output \romReadTap[3] ;
    output \romReadTap[4] ;
    output \romReadTap[5] ;
    
    wire HI_FREQ_TIMING_CLK /* synthesis is_clock=1, SET_AS_NETWORK=HI_FREQ_TIMING_CLK */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(32[7:25])
    
    FD1S3AX delay_i1 (.D(romReadTap_5__N_2), .CK(HI_FREQ_TIMING_CLK), .Q(\romReadTap[0] )) /* synthesis lse_init_val=0, LSE_LINE_FILE_ID=3, LSE_LCOL=17, LSE_RCOL=3, LSE_LLINE=162, LSE_RLINE=166 */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zendelaylineta.v(11[12] 14[8])
    defparam delay_i1.GSR = "ENABLED";
    FD1S3AX delay_i2 (.D(\romReadTap[0] ), .CK(HI_FREQ_TIMING_CLK), .Q(\romReadTap[1] )) /* synthesis lse_init_val=0, LSE_LINE_FILE_ID=3, LSE_LCOL=17, LSE_RCOL=3, LSE_LLINE=162, LSE_RLINE=166 */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zendelaylineta.v(11[12] 14[8])
    defparam delay_i2.GSR = "ENABLED";
    FD1S3AX delay_i3 (.D(\romReadTap[1] ), .CK(HI_FREQ_TIMING_CLK), .Q(\romReadTap[2] )) /* synthesis lse_init_val=0, LSE_LINE_FILE_ID=3, LSE_LCOL=17, LSE_RCOL=3, LSE_LLINE=162, LSE_RLINE=166 */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zendelaylineta.v(11[12] 14[8])
    defparam delay_i3.GSR = "ENABLED";
    FD1S3AX delay_i4 (.D(\romReadTap[2] ), .CK(HI_FREQ_TIMING_CLK), .Q(\romReadTap[3] )) /* synthesis lse_init_val=0, LSE_LINE_FILE_ID=3, LSE_LCOL=17, LSE_RCOL=3, LSE_LLINE=162, LSE_RLINE=166 */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zendelaylineta.v(11[12] 14[8])
    defparam delay_i4.GSR = "ENABLED";
    FD1S3AX delay_i5 (.D(\romReadTap[3] ), .CK(HI_FREQ_TIMING_CLK), .Q(\romReadTap[4] )) /* synthesis lse_init_val=0, LSE_LINE_FILE_ID=3, LSE_LCOL=17, LSE_RCOL=3, LSE_LLINE=162, LSE_RLINE=166 */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zendelaylineta.v(11[12] 14[8])
    defparam delay_i5.GSR = "ENABLED";
    FD1S3AX delay_i6 (.D(\romReadTap[4] ), .CK(HI_FREQ_TIMING_CLK), .Q(\romReadTap[5] )) /* synthesis lse_init_val=0, LSE_LINE_FILE_ID=3, LSE_LCOL=17, LSE_RCOL=3, LSE_LLINE=162, LSE_RLINE=166 */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zendelaylineta.v(11[12] 14[8])
    defparam delay_i6.GSR = "ENABLED";
    
endmodule
//
// Verilog Description of module ZenShiftRotate
//

module ZenShiftRotate (HI_FREQ_TIMING_CLK, \LineShift[31] , \LineShift[6] , 
            sampledTS123RamLine) /* synthesis syn_module_defined=1 */ ;
    input HI_FREQ_TIMING_CLK;
    output \LineShift[31] ;
    output \LineShift[6] ;
    input sampledTS123RamLine;
    
    wire HI_FREQ_TIMING_CLK /* synthesis is_clock=1, SET_AS_NETWORK=HI_FREQ_TIMING_CLK */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(32[7:25])
    wire [31:0]TAP;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zenshiftrotate.v(6[29:32])
    
    wire sampledTS123RamLine_N_27;
    
    FD1S3JX delay_i0 (.D(\LineShift[31] ), .CK(HI_FREQ_TIMING_CLK), .PD(sampledTS123RamLine_N_27), 
            .Q(TAP[0])) /* synthesis lse_init_val=1, LSE_LINE_FILE_ID=3, LSE_LCOL=17, LSE_RCOL=3, LSE_LLINE=142, LSE_RLINE=146 */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zenshiftrotate.v(11[12] 17[8])
    defparam delay_i0.GSR = "ENABLED";
    FD1S3JX delay_i1 (.D(TAP[0]), .CK(HI_FREQ_TIMING_CLK), .PD(sampledTS123RamLine_N_27), 
            .Q(TAP[1])) /* synthesis lse_init_val=1, LSE_LINE_FILE_ID=3, LSE_LCOL=17, LSE_RCOL=3, LSE_LLINE=142, LSE_RLINE=146 */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zenshiftrotate.v(11[12] 17[8])
    defparam delay_i1.GSR = "ENABLED";
    FD1S3JX delay_i2 (.D(TAP[1]), .CK(HI_FREQ_TIMING_CLK), .PD(sampledTS123RamLine_N_27), 
            .Q(TAP[2])) /* synthesis lse_init_val=1, LSE_LINE_FILE_ID=3, LSE_LCOL=17, LSE_RCOL=3, LSE_LLINE=142, LSE_RLINE=146 */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zenshiftrotate.v(11[12] 17[8])
    defparam delay_i2.GSR = "ENABLED";
    FD1S3IX delay_i3 (.D(TAP[2]), .CK(HI_FREQ_TIMING_CLK), .CD(sampledTS123RamLine_N_27), 
            .Q(TAP[3])) /* synthesis lse_init_val=0, LSE_LINE_FILE_ID=3, LSE_LCOL=17, LSE_RCOL=3, LSE_LLINE=142, LSE_RLINE=146 */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zenshiftrotate.v(11[12] 17[8])
    defparam delay_i3.GSR = "ENABLED";
    FD1S3IX delay_i4 (.D(TAP[3]), .CK(HI_FREQ_TIMING_CLK), .CD(sampledTS123RamLine_N_27), 
            .Q(TAP[4])) /* synthesis lse_init_val=0, LSE_LINE_FILE_ID=3, LSE_LCOL=17, LSE_RCOL=3, LSE_LLINE=142, LSE_RLINE=146 */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zenshiftrotate.v(11[12] 17[8])
    defparam delay_i4.GSR = "ENABLED";
    FD1S3IX delay_i5 (.D(TAP[4]), .CK(HI_FREQ_TIMING_CLK), .CD(sampledTS123RamLine_N_27), 
            .Q(TAP[5])) /* synthesis lse_init_val=0, LSE_LINE_FILE_ID=3, LSE_LCOL=17, LSE_RCOL=3, LSE_LLINE=142, LSE_RLINE=146 */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zenshiftrotate.v(11[12] 17[8])
    defparam delay_i5.GSR = "ENABLED";
    FD1S3IX delay_i6 (.D(TAP[5]), .CK(HI_FREQ_TIMING_CLK), .CD(sampledTS123RamLine_N_27), 
            .Q(\LineShift[6] )) /* synthesis lse_init_val=0, LSE_LINE_FILE_ID=3, LSE_LCOL=17, LSE_RCOL=3, LSE_LLINE=142, LSE_RLINE=146 */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zenshiftrotate.v(11[12] 17[8])
    defparam delay_i6.GSR = "ENABLED";
    FD1S3IX delay_i7 (.D(\LineShift[6] ), .CK(HI_FREQ_TIMING_CLK), .CD(sampledTS123RamLine_N_27), 
            .Q(TAP[7])) /* synthesis lse_init_val=0, LSE_LINE_FILE_ID=3, LSE_LCOL=17, LSE_RCOL=3, LSE_LLINE=142, LSE_RLINE=146 */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zenshiftrotate.v(11[12] 17[8])
    defparam delay_i7.GSR = "ENABLED";
    FD1S3IX delay_i8 (.D(TAP[7]), .CK(HI_FREQ_TIMING_CLK), .CD(sampledTS123RamLine_N_27), 
            .Q(TAP[8])) /* synthesis lse_init_val=0, LSE_LINE_FILE_ID=3, LSE_LCOL=17, LSE_RCOL=3, LSE_LLINE=142, LSE_RLINE=146 */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zenshiftrotate.v(11[12] 17[8])
    defparam delay_i8.GSR = "ENABLED";
    FD1S3JX delay_i9 (.D(TAP[8]), .CK(HI_FREQ_TIMING_CLK), .PD(sampledTS123RamLine_N_27), 
            .Q(TAP[9])) /* synthesis lse_init_val=1, LSE_LINE_FILE_ID=3, LSE_LCOL=17, LSE_RCOL=3, LSE_LLINE=142, LSE_RLINE=146 */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zenshiftrotate.v(11[12] 17[8])
    defparam delay_i9.GSR = "ENABLED";
    FD1S3JX delay_i10 (.D(TAP[9]), .CK(HI_FREQ_TIMING_CLK), .PD(sampledTS123RamLine_N_27), 
            .Q(TAP[10])) /* synthesis lse_init_val=1, LSE_LINE_FILE_ID=3, LSE_LCOL=17, LSE_RCOL=3, LSE_LLINE=142, LSE_RLINE=146 */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zenshiftrotate.v(11[12] 17[8])
    defparam delay_i10.GSR = "ENABLED";
    FD1S3IX delay_i11 (.D(TAP[10]), .CK(HI_FREQ_TIMING_CLK), .CD(sampledTS123RamLine_N_27), 
            .Q(TAP[11])) /* synthesis lse_init_val=0, LSE_LINE_FILE_ID=3, LSE_LCOL=17, LSE_RCOL=3, LSE_LLINE=142, LSE_RLINE=146 */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zenshiftrotate.v(11[12] 17[8])
    defparam delay_i11.GSR = "ENABLED";
    FD1S3IX delay_i12 (.D(TAP[11]), .CK(HI_FREQ_TIMING_CLK), .CD(sampledTS123RamLine_N_27), 
            .Q(TAP[12])) /* synthesis lse_init_val=0, LSE_LINE_FILE_ID=3, LSE_LCOL=17, LSE_RCOL=3, LSE_LLINE=142, LSE_RLINE=146 */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zenshiftrotate.v(11[12] 17[8])
    defparam delay_i12.GSR = "ENABLED";
    FD1S3IX delay_i13 (.D(TAP[12]), .CK(HI_FREQ_TIMING_CLK), .CD(sampledTS123RamLine_N_27), 
            .Q(TAP[13])) /* synthesis lse_init_val=0, LSE_LINE_FILE_ID=3, LSE_LCOL=17, LSE_RCOL=3, LSE_LLINE=142, LSE_RLINE=146 */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zenshiftrotate.v(11[12] 17[8])
    defparam delay_i13.GSR = "ENABLED";
    FD1S3IX delay_i14 (.D(TAP[13]), .CK(HI_FREQ_TIMING_CLK), .CD(sampledTS123RamLine_N_27), 
            .Q(TAP[14])) /* synthesis lse_init_val=0, LSE_LINE_FILE_ID=3, LSE_LCOL=17, LSE_RCOL=3, LSE_LLINE=142, LSE_RLINE=146 */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zenshiftrotate.v(11[12] 17[8])
    defparam delay_i14.GSR = "ENABLED";
    FD1S3IX delay_i15 (.D(TAP[14]), .CK(HI_FREQ_TIMING_CLK), .CD(sampledTS123RamLine_N_27), 
            .Q(TAP[15])) /* synthesis lse_init_val=0, LSE_LINE_FILE_ID=3, LSE_LCOL=17, LSE_RCOL=3, LSE_LLINE=142, LSE_RLINE=146 */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zenshiftrotate.v(11[12] 17[8])
    defparam delay_i15.GSR = "ENABLED";
    FD1S3IX delay_i16 (.D(TAP[15]), .CK(HI_FREQ_TIMING_CLK), .CD(sampledTS123RamLine_N_27), 
            .Q(TAP[16])) /* synthesis lse_init_val=0, LSE_LINE_FILE_ID=3, LSE_LCOL=17, LSE_RCOL=3, LSE_LLINE=142, LSE_RLINE=146 */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zenshiftrotate.v(11[12] 17[8])
    defparam delay_i16.GSR = "ENABLED";
    FD1S3JX delay_i17 (.D(TAP[16]), .CK(HI_FREQ_TIMING_CLK), .PD(sampledTS123RamLine_N_27), 
            .Q(TAP[17])) /* synthesis lse_init_val=1, LSE_LINE_FILE_ID=3, LSE_LCOL=17, LSE_RCOL=3, LSE_LLINE=142, LSE_RLINE=146 */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zenshiftrotate.v(11[12] 17[8])
    defparam delay_i17.GSR = "ENABLED";
    FD1S3JX delay_i18 (.D(TAP[17]), .CK(HI_FREQ_TIMING_CLK), .PD(sampledTS123RamLine_N_27), 
            .Q(TAP[18])) /* synthesis lse_init_val=1, LSE_LINE_FILE_ID=3, LSE_LCOL=17, LSE_RCOL=3, LSE_LLINE=142, LSE_RLINE=146 */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zenshiftrotate.v(11[12] 17[8])
    defparam delay_i18.GSR = "ENABLED";
    FD1S3IX delay_i19 (.D(TAP[18]), .CK(HI_FREQ_TIMING_CLK), .CD(sampledTS123RamLine_N_27), 
            .Q(TAP[19])) /* synthesis lse_init_val=0, LSE_LINE_FILE_ID=3, LSE_LCOL=17, LSE_RCOL=3, LSE_LLINE=142, LSE_RLINE=146 */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zenshiftrotate.v(11[12] 17[8])
    defparam delay_i19.GSR = "ENABLED";
    FD1S3IX delay_i20 (.D(TAP[19]), .CK(HI_FREQ_TIMING_CLK), .CD(sampledTS123RamLine_N_27), 
            .Q(TAP[20])) /* synthesis lse_init_val=0, LSE_LINE_FILE_ID=3, LSE_LCOL=17, LSE_RCOL=3, LSE_LLINE=142, LSE_RLINE=146 */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zenshiftrotate.v(11[12] 17[8])
    defparam delay_i20.GSR = "ENABLED";
    FD1S3IX delay_i21 (.D(TAP[20]), .CK(HI_FREQ_TIMING_CLK), .CD(sampledTS123RamLine_N_27), 
            .Q(TAP[21])) /* synthesis lse_init_val=0, LSE_LINE_FILE_ID=3, LSE_LCOL=17, LSE_RCOL=3, LSE_LLINE=142, LSE_RLINE=146 */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zenshiftrotate.v(11[12] 17[8])
    defparam delay_i21.GSR = "ENABLED";
    FD1S3IX delay_i22 (.D(TAP[21]), .CK(HI_FREQ_TIMING_CLK), .CD(sampledTS123RamLine_N_27), 
            .Q(TAP[22])) /* synthesis lse_init_val=0, LSE_LINE_FILE_ID=3, LSE_LCOL=17, LSE_RCOL=3, LSE_LLINE=142, LSE_RLINE=146 */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zenshiftrotate.v(11[12] 17[8])
    defparam delay_i22.GSR = "ENABLED";
    FD1S3IX delay_i23 (.D(TAP[22]), .CK(HI_FREQ_TIMING_CLK), .CD(sampledTS123RamLine_N_27), 
            .Q(TAP[23])) /* synthesis lse_init_val=0, LSE_LINE_FILE_ID=3, LSE_LCOL=17, LSE_RCOL=3, LSE_LLINE=142, LSE_RLINE=146 */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zenshiftrotate.v(11[12] 17[8])
    defparam delay_i23.GSR = "ENABLED";
    FD1S3IX delay_i24 (.D(TAP[23]), .CK(HI_FREQ_TIMING_CLK), .CD(sampledTS123RamLine_N_27), 
            .Q(TAP[24])) /* synthesis lse_init_val=0, LSE_LINE_FILE_ID=3, LSE_LCOL=17, LSE_RCOL=3, LSE_LLINE=142, LSE_RLINE=146 */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zenshiftrotate.v(11[12] 17[8])
    defparam delay_i24.GSR = "ENABLED";
    FD1S3JX delay_i25 (.D(TAP[24]), .CK(HI_FREQ_TIMING_CLK), .PD(sampledTS123RamLine_N_27), 
            .Q(TAP[25])) /* synthesis lse_init_val=1, LSE_LINE_FILE_ID=3, LSE_LCOL=17, LSE_RCOL=3, LSE_LLINE=142, LSE_RLINE=146 */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zenshiftrotate.v(11[12] 17[8])
    defparam delay_i25.GSR = "ENABLED";
    FD1S3JX delay_i26 (.D(TAP[25]), .CK(HI_FREQ_TIMING_CLK), .PD(sampledTS123RamLine_N_27), 
            .Q(TAP[26])) /* synthesis lse_init_val=1, LSE_LINE_FILE_ID=3, LSE_LCOL=17, LSE_RCOL=3, LSE_LLINE=142, LSE_RLINE=146 */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zenshiftrotate.v(11[12] 17[8])
    defparam delay_i26.GSR = "ENABLED";
    FD1S3IX delay_i27 (.D(TAP[26]), .CK(HI_FREQ_TIMING_CLK), .CD(sampledTS123RamLine_N_27), 
            .Q(TAP[27])) /* synthesis lse_init_val=0, LSE_LINE_FILE_ID=3, LSE_LCOL=17, LSE_RCOL=3, LSE_LLINE=142, LSE_RLINE=146 */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zenshiftrotate.v(11[12] 17[8])
    defparam delay_i27.GSR = "ENABLED";
    FD1S3IX delay_i28 (.D(TAP[27]), .CK(HI_FREQ_TIMING_CLK), .CD(sampledTS123RamLine_N_27), 
            .Q(TAP[28])) /* synthesis lse_init_val=0, LSE_LINE_FILE_ID=3, LSE_LCOL=17, LSE_RCOL=3, LSE_LLINE=142, LSE_RLINE=146 */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zenshiftrotate.v(11[12] 17[8])
    defparam delay_i28.GSR = "ENABLED";
    FD1S3IX delay_i29 (.D(TAP[28]), .CK(HI_FREQ_TIMING_CLK), .CD(sampledTS123RamLine_N_27), 
            .Q(TAP[29])) /* synthesis lse_init_val=0, LSE_LINE_FILE_ID=3, LSE_LCOL=17, LSE_RCOL=3, LSE_LLINE=142, LSE_RLINE=146 */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zenshiftrotate.v(11[12] 17[8])
    defparam delay_i29.GSR = "ENABLED";
    FD1S3IX delay_i30 (.D(TAP[29]), .CK(HI_FREQ_TIMING_CLK), .CD(sampledTS123RamLine_N_27), 
            .Q(TAP[30])) /* synthesis lse_init_val=0, LSE_LINE_FILE_ID=3, LSE_LCOL=17, LSE_RCOL=3, LSE_LLINE=142, LSE_RLINE=146 */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zenshiftrotate.v(11[12] 17[8])
    defparam delay_i30.GSR = "ENABLED";
    FD1S3JX delay_i31 (.D(TAP[30]), .CK(HI_FREQ_TIMING_CLK), .PD(sampledTS123RamLine_N_27), 
            .Q(\LineShift[31] )) /* synthesis lse_init_val=1, LSE_LINE_FILE_ID=3, LSE_LCOL=17, LSE_RCOL=3, LSE_LLINE=142, LSE_RLINE=146 */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zenshiftrotate.v(11[12] 17[8])
    defparam delay_i31.GSR = "ENABLED";
    LUT4 sampledTS123RamLine_I_0_1_lut (.A(sampledTS123RamLine), .Z(sampledTS123RamLine_N_27)) /* synthesis lut_function=(!(A)) */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(140[41:61])
    defparam sampledTS123RamLine_I_0_1_lut.init = 16'h5555;
    
endmodule
//
// Verilog Description of module ZenAddressDecode
//

module ZenAddressDecode (A_c_27, A_c_28, n610, romReadTrigger, romReadTap_5__N_2, 
            A_c_23, A_c_29, A_c_26, A_c_31, n611, n612, n609, 
            A_c_25, A_c_24, A_c_30, n608) /* synthesis syn_module_defined=1 */ ;
    input A_c_27;
    input A_c_28;
    output n610;
    input romReadTrigger;
    output romReadTap_5__N_2;
    input A_c_23;
    input A_c_29;
    input A_c_26;
    input A_c_31;
    output n611;
    input n612;
    output n609;
    input A_c_25;
    input A_c_24;
    input A_c_30;
    output n608;
    
    
    wire n556, n12;
    
    LUT4 i2_3_lut_rep_7 (.A(n556), .B(A_c_27), .C(A_c_28), .Z(n610)) /* synthesis lut_function=(A+((C)+!B)) */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zenaddressdecode.v(11[11] 14[16])
    defparam i2_3_lut_rep_7.init = 16'hfbfb;
    LUT4 romReadTrigger_I_0_2_lut_4_lut (.A(n556), .B(A_c_27), .C(A_c_28), 
         .D(romReadTrigger), .Z(romReadTap_5__N_2)) /* synthesis lut_function=(!(A+(B+!(C (D))))) */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zenaddressdecode.v(11[11] 14[16])
    defparam romReadTrigger_I_0_2_lut_4_lut.init = 16'h1000;
    LUT4 i5_4_lut (.A(A_c_23), .B(A_c_29), .C(A_c_26), .D(A_c_31), .Z(n12)) /* synthesis lut_function=(A+(B+(C+(D)))) */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zenaddressdecode.v(11[11] 14[16])
    defparam i5_4_lut.init = 16'hfffe;
    LUT4 i2_3_lut_rep_8 (.A(n556), .B(A_c_27), .C(A_c_28), .Z(n611)) /* synthesis lut_function=(A+(B+!(C))) */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zenaddressdecode.v(11[11] 14[16])
    defparam i2_3_lut_rep_8.init = 16'hefef;
    LUT4 i2_2_lut_rep_6_4_lut (.A(n556), .B(A_c_27), .C(A_c_28), .D(n612), 
         .Z(n609)) /* synthesis lut_function=(!(A+((C+!(D))+!B))) */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zenaddressdecode.v(11[11] 14[16])
    defparam i2_2_lut_rep_6_4_lut.init = 16'h0400;
    LUT4 i6_4_lut (.A(A_c_25), .B(n12), .C(A_c_24), .D(A_c_30), .Z(n556)) /* synthesis lut_function=(A+(B+(C+(D)))) */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zenaddressdecode.v(11[11] 14[16])
    defparam i6_4_lut.init = 16'hfffe;
    LUT4 i275_2_lut_rep_5_4_lut (.A(n556), .B(A_c_27), .C(A_c_28), .D(n612), 
         .Z(n608)) /* synthesis lut_function=(A+((C+(D))+!B)) */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zenaddressdecode.v(11[11] 14[16])
    defparam i275_2_lut_rep_5_4_lut.init = 16'hfffb;
    
endmodule
//
// Verilog Description of module ZenShiftRotate8
//

module ZenShiftRotate8 (HI_FREQ_TIMING_CLK, n272, \ramRotate[7] ) /* synthesis syn_module_defined=1 */ ;
    input HI_FREQ_TIMING_CLK;
    input n272;
    output \ramRotate[7] ;
    
    wire HI_FREQ_TIMING_CLK /* synthesis is_clock=1, SET_AS_NETWORK=HI_FREQ_TIMING_CLK */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(32[7:25])
    wire [7:0]TAP;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zenshiftrotate8.v(6[29:32])
    
    FD1S3IX delay_i0 (.D(\ramRotate[7] ), .CK(HI_FREQ_TIMING_CLK), .CD(n272), 
            .Q(TAP[0])) /* synthesis lse_init_val=0, LSE_LINE_FILE_ID=3, LSE_LCOL=18, LSE_RCOL=3, LSE_LLINE=128, LSE_RLINE=132 */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zenshiftrotate8.v(11[12] 17[8])
    defparam delay_i0.GSR = "ENABLED";
    FD1S3IX delay_i1 (.D(TAP[0]), .CK(HI_FREQ_TIMING_CLK), .CD(n272), 
            .Q(TAP[1])) /* synthesis lse_init_val=0, LSE_LINE_FILE_ID=3, LSE_LCOL=18, LSE_RCOL=3, LSE_LLINE=128, LSE_RLINE=132 */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zenshiftrotate8.v(11[12] 17[8])
    defparam delay_i1.GSR = "ENABLED";
    FD1S3IX delay_i2 (.D(TAP[1]), .CK(HI_FREQ_TIMING_CLK), .CD(n272), 
            .Q(TAP[2])) /* synthesis lse_init_val=0, LSE_LINE_FILE_ID=3, LSE_LCOL=18, LSE_RCOL=3, LSE_LLINE=128, LSE_RLINE=132 */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zenshiftrotate8.v(11[12] 17[8])
    defparam delay_i2.GSR = "ENABLED";
    FD1S3IX delay_i3 (.D(TAP[2]), .CK(HI_FREQ_TIMING_CLK), .CD(n272), 
            .Q(TAP[3])) /* synthesis lse_init_val=0, LSE_LINE_FILE_ID=3, LSE_LCOL=18, LSE_RCOL=3, LSE_LLINE=128, LSE_RLINE=132 */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zenshiftrotate8.v(11[12] 17[8])
    defparam delay_i3.GSR = "ENABLED";
    FD1S3JX delay_i4 (.D(TAP[3]), .CK(HI_FREQ_TIMING_CLK), .PD(n272), 
            .Q(TAP[4])) /* synthesis lse_init_val=1, LSE_LINE_FILE_ID=3, LSE_LCOL=18, LSE_RCOL=3, LSE_LLINE=128, LSE_RLINE=132 */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zenshiftrotate8.v(11[12] 17[8])
    defparam delay_i4.GSR = "ENABLED";
    FD1S3JX delay_i5 (.D(TAP[4]), .CK(HI_FREQ_TIMING_CLK), .PD(n272), 
            .Q(TAP[5])) /* synthesis lse_init_val=1, LSE_LINE_FILE_ID=3, LSE_LCOL=18, LSE_RCOL=3, LSE_LLINE=128, LSE_RLINE=132 */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zenshiftrotate8.v(11[12] 17[8])
    defparam delay_i5.GSR = "ENABLED";
    FD1S3JX delay_i6 (.D(TAP[5]), .CK(HI_FREQ_TIMING_CLK), .PD(n272), 
            .Q(TAP[6])) /* synthesis lse_init_val=1, LSE_LINE_FILE_ID=3, LSE_LCOL=18, LSE_RCOL=3, LSE_LLINE=128, LSE_RLINE=132 */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zenshiftrotate8.v(11[12] 17[8])
    defparam delay_i6.GSR = "ENABLED";
    FD1S3JX delay_i7 (.D(TAP[6]), .CK(HI_FREQ_TIMING_CLK), .PD(n272), 
            .Q(\ramRotate[7] )) /* synthesis lse_init_val=1, LSE_LINE_FILE_ID=3, LSE_LCOL=18, LSE_RCOL=3, LSE_LLINE=128, LSE_RLINE=132 */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zenshiftrotate8.v(11[12] 17[8])
    defparam delay_i7.GSR = "ENABLED";
    
endmodule
//
// Verilog Description of module ZenDelayLineTA_U1
//

module ZenDelayLineTA_U1 (HI_FREQ_TIMING_CLK, \ramTap[0] , n607, \ramTap[5] , 
            \ramTap[6] , \ramTap[7] ) /* synthesis syn_module_defined=1 */ ;
    input HI_FREQ_TIMING_CLK;
    output \ramTap[0] ;
    input n607;
    output \ramTap[5] ;
    output \ramTap[6] ;
    output \ramTap[7] ;
    
    wire HI_FREQ_TIMING_CLK /* synthesis is_clock=1, SET_AS_NETWORK=HI_FREQ_TIMING_CLK */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(32[7:25])
    wire [7:0]TAP;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zendelaylineta.v(6[29:32])
    
    FD1S3AX delay_i1 (.D(\ramTap[0] ), .CK(HI_FREQ_TIMING_CLK), .Q(TAP[1])) /* synthesis lse_init_val=0, LSE_LINE_FILE_ID=3, LSE_LCOL=17, LSE_RCOL=3, LSE_LLINE=122, LSE_RLINE=126 */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zendelaylineta.v(11[12] 14[8])
    defparam delay_i1.GSR = "ENABLED";
    FD1S3AX delay_i0 (.D(n607), .CK(HI_FREQ_TIMING_CLK), .Q(\ramTap[0] )) /* synthesis lse_init_val=0, LSE_LINE_FILE_ID=3, LSE_LCOL=17, LSE_RCOL=3, LSE_LLINE=122, LSE_RLINE=126 */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zendelaylineta.v(11[12] 14[8])
    defparam delay_i0.GSR = "ENABLED";
    FD1S3AX delay_i2 (.D(TAP[1]), .CK(HI_FREQ_TIMING_CLK), .Q(TAP[2])) /* synthesis lse_init_val=0, LSE_LINE_FILE_ID=3, LSE_LCOL=17, LSE_RCOL=3, LSE_LLINE=122, LSE_RLINE=126 */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zendelaylineta.v(11[12] 14[8])
    defparam delay_i2.GSR = "ENABLED";
    FD1S3AX delay_i3 (.D(TAP[2]), .CK(HI_FREQ_TIMING_CLK), .Q(TAP[3])) /* synthesis lse_init_val=0, LSE_LINE_FILE_ID=3, LSE_LCOL=17, LSE_RCOL=3, LSE_LLINE=122, LSE_RLINE=126 */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zendelaylineta.v(11[12] 14[8])
    defparam delay_i3.GSR = "ENABLED";
    FD1S3AX delay_i4 (.D(TAP[3]), .CK(HI_FREQ_TIMING_CLK), .Q(TAP[4])) /* synthesis lse_init_val=0, LSE_LINE_FILE_ID=3, LSE_LCOL=17, LSE_RCOL=3, LSE_LLINE=122, LSE_RLINE=126 */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zendelaylineta.v(11[12] 14[8])
    defparam delay_i4.GSR = "ENABLED";
    FD1S3AX delay_i5 (.D(TAP[4]), .CK(HI_FREQ_TIMING_CLK), .Q(\ramTap[5] )) /* synthesis lse_init_val=0, LSE_LINE_FILE_ID=3, LSE_LCOL=17, LSE_RCOL=3, LSE_LLINE=122, LSE_RLINE=126 */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zendelaylineta.v(11[12] 14[8])
    defparam delay_i5.GSR = "ENABLED";
    FD1S3AX delay_i6 (.D(\ramTap[5] ), .CK(HI_FREQ_TIMING_CLK), .Q(\ramTap[6] )) /* synthesis lse_init_val=0, LSE_LINE_FILE_ID=3, LSE_LCOL=17, LSE_RCOL=3, LSE_LLINE=122, LSE_RLINE=126 */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zendelaylineta.v(11[12] 14[8])
    defparam delay_i6.GSR = "ENABLED";
    FD1S3AX delay_i7 (.D(\ramTap[6] ), .CK(HI_FREQ_TIMING_CLK), .Q(\ramTap[7] )) /* synthesis lse_init_val=0, LSE_LINE_FILE_ID=3, LSE_LCOL=17, LSE_RCOL=3, LSE_LLINE=122, LSE_RLINE=126 */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zendelaylineta.v(11[12] 14[8])
    defparam delay_i7.GSR = "ENABLED";
    
endmodule
//
// Verilog Description of module ZenDelayLineTA_U0
//

module ZenDelayLineTA_U0 (\ramLineTapTA[0] , HI_FREQ_TIMING_CLK, ramLineTrigger, 
            \ramLineTapTA[6] ) /* synthesis syn_module_defined=1 */ ;
    output \ramLineTapTA[0] ;
    input HI_FREQ_TIMING_CLK;
    input ramLineTrigger;
    output \ramLineTapTA[6] ;
    
    wire HI_FREQ_TIMING_CLK /* synthesis is_clock=1, SET_AS_NETWORK=HI_FREQ_TIMING_CLK */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(32[7:25])
    wire [7:0]TAP;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zendelaylineta.v(6[29:32])
    
    FD1S3AX delay_i1 (.D(ramLineTrigger), .CK(HI_FREQ_TIMING_CLK), .Q(\ramLineTapTA[0] )) /* synthesis lse_init_val=0, LSE_LINE_FILE_ID=3, LSE_LCOL=17, LSE_RCOL=3, LSE_LLINE=149, LSE_RLINE=153 */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zendelaylineta.v(11[12] 14[8])
    defparam delay_i1.GSR = "ENABLED";
    FD1S3AX delay_i2 (.D(\ramLineTapTA[0] ), .CK(HI_FREQ_TIMING_CLK), .Q(TAP[1])) /* synthesis lse_init_val=0, LSE_LINE_FILE_ID=3, LSE_LCOL=17, LSE_RCOL=3, LSE_LLINE=149, LSE_RLINE=153 */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zendelaylineta.v(11[12] 14[8])
    defparam delay_i2.GSR = "ENABLED";
    FD1S3AX delay_i3 (.D(TAP[1]), .CK(HI_FREQ_TIMING_CLK), .Q(TAP[2])) /* synthesis lse_init_val=0, LSE_LINE_FILE_ID=3, LSE_LCOL=17, LSE_RCOL=3, LSE_LLINE=149, LSE_RLINE=153 */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zendelaylineta.v(11[12] 14[8])
    defparam delay_i3.GSR = "ENABLED";
    FD1S3AX delay_i4 (.D(TAP[2]), .CK(HI_FREQ_TIMING_CLK), .Q(TAP[3])) /* synthesis lse_init_val=0, LSE_LINE_FILE_ID=3, LSE_LCOL=17, LSE_RCOL=3, LSE_LLINE=149, LSE_RLINE=153 */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zendelaylineta.v(11[12] 14[8])
    defparam delay_i4.GSR = "ENABLED";
    FD1S3AX delay_i5 (.D(TAP[3]), .CK(HI_FREQ_TIMING_CLK), .Q(TAP[4])) /* synthesis lse_init_val=0, LSE_LINE_FILE_ID=3, LSE_LCOL=17, LSE_RCOL=3, LSE_LLINE=149, LSE_RLINE=153 */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zendelaylineta.v(11[12] 14[8])
    defparam delay_i5.GSR = "ENABLED";
    FD1S3AX delay_i6 (.D(TAP[4]), .CK(HI_FREQ_TIMING_CLK), .Q(TAP[5])) /* synthesis lse_init_val=0, LSE_LINE_FILE_ID=3, LSE_LCOL=17, LSE_RCOL=3, LSE_LLINE=149, LSE_RLINE=153 */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zendelaylineta.v(11[12] 14[8])
    defparam delay_i6.GSR = "ENABLED";
    FD1S3AX delay_i7 (.D(TAP[5]), .CK(HI_FREQ_TIMING_CLK), .Q(\ramLineTapTA[6] )) /* synthesis lse_init_val=0, LSE_LINE_FILE_ID=3, LSE_LCOL=17, LSE_RCOL=3, LSE_LLINE=149, LSE_RLINE=153 */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zendelaylineta.v(11[12] 14[8])
    defparam delay_i7.GSR = "ENABLED";
    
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
    wire EARLY_CLK /* synthesis is_clock=1, SET_AS_NETWORK=EARLY_CLK */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(31[7:16])
    wire HI_FREQ_TIMING_CLK /* synthesis is_clock=1, SET_AS_NETWORK=HI_FREQ_TIMING_CLK */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(32[7:25])
    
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
            .LOCK(LOCK_c)) /* synthesis FREQUENCY_PIN_CLKOS3="400.000000", FREQUENCY_PIN_CLKOS2="200.000000", FREQUENCY_PIN_CLKOS="50.000000", FREQUENCY_PIN_CLKOP="50.000000", FREQUENCY_PIN_CLKI="50.000000", ICP_CURRENT="7", LPF_RESISTOR="72", syn_instantiated=1, LSE_LINE_FILE_ID=3, LSE_LCOL=9, LSE_RCOL=3, LSE_LLINE=35, LSE_RLINE=43 */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(35[9] 43[3])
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
    defparam PLLInst_0.CLKOS_CPHASE = 13;
    defparam PLLInst_0.CLKOS2_CPHASE = 2;
    defparam PLLInst_0.CLKOS3_CPHASE = 0;
    defparam PLLInst_0.CLKOP_FPHASE = 0;
    defparam PLLInst_0.CLKOS_FPHASE = 0;
    defparam PLLInst_0.CLKOS2_FPHASE = 1;
    defparam PLLInst_0.CLKOS3_FPHASE = 7;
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
