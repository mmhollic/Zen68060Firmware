// Verilog netlist produced by program LSE :  version Diamond (64-bit) 3.14.0.75.2
// Netlist written on Wed Dec 23 19:23:28 2026
//
// Verilog Description of module ZenMainLogic
//

module ZenMainLogic (LOCK, RST, A, CLK, TS_N, RW_IN, SIZ0, SIZ1, 
            RW_OUT, TA_N, CLA_N, RAM_CS_N, RAM_OE_N, ROM_CS_N, ROM_OE_N, 
            ROM_BUFFER_OE_N) /* synthesis syn_module_defined=1 */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(1[8:20])
    output LOCK;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(2[14:18])
    input RST;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(3[13:16])
    input [31:23]A;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(4[22:23])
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
    wire EARLY_CLK /* synthesis is_clock=1, SET_AS_NETWORK=EARLY_CLK */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(28[7:16])
    wire HI_FREQ_TIMING_CLK /* synthesis is_clock=1, SET_AS_NETWORK=HI_FREQ_TIMING_CLK */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(29[7:25])
    
    wire GND_net, VCC_net, LOCK_c, RST_c, A_c_31, A_c_30, A_c_29, 
        A_c_28, A_c_27, A_c_26, A_c_25, A_c_24, A_c_23, TS_N_c, 
        SIZ0_c, SIZ1_c, ramTrigger, romTrigger, sampledRW, previousTS_N, 
        ramLineTrigger, prevTS_2_N, prevTS_3_N, INT_CLA;
    wire [31:0]ramTap;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(107[14:20])
    wire [31:0]romTap;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(114[14:20])
    
    wire romEnd, TS_N_N_9, previousTS_N_N_11, ramLineTrigger_N_26, INT_CLA_N_5, 
        ramTap_7__N_1, romTap_15__N_2, romEnd_N_18, INT_RAM_CS_N_N_24, 
        n538, n537, n4, n376;
    
    VHI i2 (.Z(VCC_net));
    ZenDelayLine u_romdelay (.HI_FREQ_TIMING_CLK(HI_FREQ_TIMING_CLK), .\romTap[0] (romTap[0]), 
            .romTap_15__N_2(romTap_15__N_2), .\romTap[11] (romTap[11]), 
            .\romTap[13] (romTap[13]), .\romTap[14] (romTap[14]), .\romTap[15] (romTap[15])) /* synthesis syn_module_defined=1 */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(115[15] 119[3])
    OB CLA_N_pad (.I(CLA_N_c), .O(CLA_N));   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(12[14:19])
    LUT4 ROM_CS_N_I_0_79_4_lut (.A(romTap[0]), .B(previousTS_N), .C(romEnd), 
         .D(n537), .Z(ROM_BUFFER_OE_N_c)) /* synthesis lut_function=(A (B (C)+!B (C (D)))+!A (B+(D))) */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(146[23:78])
    defparam ROM_CS_N_I_0_79_4_lut.init = 16'hf5c4;
    LUT4 i395_3_lut (.A(ramTap[0]), .B(ramLineTrigger), .C(INT_RAM_CS_N_N_24), 
         .Z(RAM_CS_N_c)) /* synthesis lut_function=(!(A (B+!(C))+!A (B))) */ ;
    defparam i395_3_lut.init = 16'h3131;
    FD1S3AY previousTS_N_67 (.D(TS_N_c), .CK(EARLY_CLK), .Q(previousTS_N)) /* synthesis lse_init_val=1 */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(89[9] 104[5])
    defparam previousTS_N_67.GSR = "ENABLED";
    FD1S3JX romTrigger_68 (.D(previousTS_N_N_11), .CK(EARLY_CLK), .PD(TS_N_N_9), 
            .Q(romTrigger)) /* synthesis lse_init_val=0 */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(89[9] 104[5])
    defparam romTrigger_68.GSR = "ENABLED";
    FD1S3AY prevTS_2_N_71 (.D(previousTS_N), .CK(EARLY_CLK), .Q(prevTS_2_N)) /* synthesis lse_init_val=1 */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(89[9] 104[5])
    defparam prevTS_2_N_71.GSR = "ENABLED";
    FD1S3AY prevTS_3_N_72 (.D(prevTS_2_N), .CK(EARLY_CLK), .Q(prevTS_3_N)) /* synthesis lse_init_val=1 */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(89[9] 104[5])
    defparam prevTS_3_N_72.GSR = "ENABLED";
    FD1S3AX ramLineTrigger_73 (.D(ramLineTrigger_N_26), .CK(EARLY_CLK), 
            .Q(ramLineTrigger)) /* synthesis lse_init_val=0 */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(89[9] 104[5])
    defparam ramLineTrigger_73.GSR = "ENABLED";
    FD1S3AY INT_CLA_74 (.D(INT_CLA_N_5), .CK(EARLY_CLK), .Q(INT_CLA)) /* synthesis lse_init_val=1 */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(89[9] 104[5])
    defparam INT_CLA_74.GSR = "ENABLED";
    FD1S3AX romEnd_75 (.D(romEnd_N_18), .CK(HI_FREQ_TIMING_CLK), .Q(romEnd)) /* synthesis lse_init_val=0 */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(131[9] 134[5])
    defparam romEnd_75.GSR = "ENABLED";
    OB ROM_CS_N_pad (.I(ROM_BUFFER_OE_N_c), .O(ROM_CS_N));   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(15[14:22])
    IB A_pad_31 (.I(A[31]), .O(A_c_31));   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(4[22:23])
    FD1S3AX sampledRW_65 (.D(RW_OUT_c_c), .CK(EARLY_CLK), .Q(sampledRW)) /* synthesis lse_init_val=0 */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(89[9] 104[5])
    defparam sampledRW_65.GSR = "ENABLED";
    PUR PUR_INST (.PUR(VCC_net));
    defparam PUR_INST.RST_PULSE = 1;
    LUT4 romTap_13__I_0_2_lut (.A(romTap[13]), .B(romTap[14]), .Z(romEnd_N_18)) /* synthesis lut_function=(A (B)) */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(133[13:36])
    defparam romTap_13__I_0_2_lut.init = 16'h8888;
    LUT4 previousTS_N_I_0_78_1_lut (.A(previousTS_N), .Z(previousTS_N_N_11)) /* synthesis lut_function=(!(A)) */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(94[25:40])
    defparam previousTS_N_I_0_78_1_lut.init = 16'h5555;
    OB TA_N_pad (.I(TA_N_c), .O(TA_N));   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(11[14:18])
    IB RST_pad (.I(RST), .O(RST_c));   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(3[13:16])
    LUT4 i2_4_lut (.A(n538), .B(n4), .C(ramTap[7]), .D(ramTap[1]), .Z(TA_N_c)) /* synthesis lut_function=(A (B)+!A (B (C+!(D)))) */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(54[16:47])
    defparam i2_4_lut.init = 16'hc8cc;
    VLO i1 (.Z(GND_net));
    FD1S3AX ramTrigger_66 (.D(TS_N_N_9), .CK(EARLY_CLK), .Q(ramTrigger)) /* synthesis lse_init_val=0 */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(89[9] 104[5])
    defparam ramTrigger_66.GSR = "ENABLED";
    OB ROM_BUFFER_OE_N_pad (.I(ROM_BUFFER_OE_N_c), .O(ROM_BUFFER_OE_N));   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(17[14:29])
    OB ROM_OE_N_pad (.I(ROM_OE_N_c), .O(ROM_OE_N));   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(16[14:22])
    OB RAM_OE_N_pad (.I(RAM_OE_N_c), .O(RAM_OE_N));   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(14[14:22])
    OB RW_OUT_pad (.I(RW_OUT_c_c), .O(RW_OUT));   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(10[14:20])
    OB LOCK_pad (.I(LOCK_c), .O(LOCK));   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(2[14:18])
    OB RAM_CS_N_pad (.I(RAM_CS_N_c), .O(RAM_CS_N));   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(13[14:22])
    IB A_pad_30 (.I(A[30]), .O(A_c_30));   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(4[22:23])
    IB A_pad_29 (.I(A[29]), .O(A_c_29));   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(4[22:23])
    IB A_pad_28 (.I(A[28]), .O(A_c_28));   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(4[22:23])
    IB A_pad_27 (.I(A[27]), .O(A_c_27));   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(4[22:23])
    IB A_pad_26 (.I(A[26]), .O(A_c_26));   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(4[22:23])
    IB A_pad_25 (.I(A[25]), .O(A_c_25));   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(4[22:23])
    IB A_pad_24 (.I(A[24]), .O(A_c_24));   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(4[22:23])
    IB A_pad_23 (.I(A[23]), .O(A_c_23));   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(4[22:23])
    IB CLK_pad (.I(CLK), .O(CLK_c));   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(5[13:16])
    IB TS_N_pad (.I(TS_N), .O(TS_N_c));   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(6[13:17])
    IB RW_OUT_c_pad (.I(RW_IN), .O(RW_OUT_c_c));   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(7[13:18])
    IB SIZ0_pad (.I(SIZ0), .O(SIZ0_c));   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(8[13:17])
    IB SIZ1_pad (.I(SIZ1), .O(SIZ1_c));   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(9[13:17])
    ZenDelayLine_U0 u_ramdelay (.\ramTap[0] (ramTap[0]), .HI_FREQ_TIMING_CLK(HI_FREQ_TIMING_CLK), 
            .ramTap_7__N_1(ramTap_7__N_1), .\ramTap[1] (ramTap[1]), .\ramTap[6] (ramTap[6]), 
            .\ramTap[7] (ramTap[7])) /* synthesis syn_module_defined=1 */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(108[15] 112[3])
    ZenAddressDecode u_decode (.A_c_23(A_c_23), .A_c_29(A_c_29), .A_c_26(A_c_26), 
            .A_c_31(A_c_31), .A_c_27(A_c_27), .A_c_28(A_c_28), .ramTrigger(ramTrigger), 
            .ramTap_7__N_1(ramTap_7__N_1), .A_c_25(A_c_25), .A_c_24(A_c_24), 
            .A_c_30(A_c_30), .n538(n538), .n537(n537), .romTrigger(romTrigger), 
            .romTap_15__N_2(romTap_15__N_2)) /* synthesis syn_module_defined=1 */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(64[22] 68[3])
    GSR GSR_INST (.GSR(VCC_net));
    LUT4 ramTap_6__I_0_3_lut (.A(ramTap[6]), .B(ramTap[7]), .C(sampledRW), 
         .Z(INT_RAM_CS_N_N_24)) /* synthesis lut_function=(A (B+!(C))+!A (B (C))) */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(143[39:74])
    defparam ramTap_6__I_0_3_lut.init = 16'hcaca;
    TSALL TSALL_INST (.TSALL(GND_net));
    LUT4 i1_3_lut_4_lut (.A(SIZ0_c), .B(SIZ1_c), .C(prevTS_3_N), .D(n376), 
         .Z(ramLineTrigger_N_26)) /* synthesis lut_function=(!(((C (D))+!B)+!A)) */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(62[16:25])
    defparam i1_3_lut_4_lut.init = 16'h0888;
    LUT4 i1_4_lut (.A(ramLineTrigger), .B(n537), .C(romTap[11]), .D(romTap[15]), 
         .Z(n4)) /* synthesis lut_function=(!(A+!(B+((D)+!C)))) */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(54[16:47])
    defparam i1_4_lut.init = 16'h5545;
    ZenPLL u_ZenPLL (.CLK_c(CLK_c), .RST_c(RST_c), .EARLY_CLK(EARLY_CLK), 
           .HI_FREQ_TIMING_CLK(HI_FREQ_TIMING_CLK), .LOCK_c(LOCK_c), .GND_net(GND_net)) /* synthesis NGD_DRC_MASK=1, syn_module_defined=1 */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(32[9] 40[3])
    LUT4 INT_CLA_I_0_1_lut (.A(INT_CLA), .Z(CLA_N_c)) /* synthesis lut_function=(!(A)) */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(59[17:25])
    defparam INT_CLA_I_0_1_lut.init = 16'h5555;
    LUT4 i1_2_lut_3_lut (.A(SIZ0_c), .B(SIZ1_c), .C(n376), .Z(INT_CLA_N_5)) /* synthesis lut_function=(!(((C)+!B)+!A)) */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(62[16:25])
    defparam i1_2_lut_3_lut.init = 16'h0808;
    LUT4 i251_2_lut (.A(ROM_BUFFER_OE_N_c), .B(sampledRW), .Z(ROM_OE_N_c)) /* synthesis lut_function=(A+!(B)) */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(140[20:51])
    defparam i251_2_lut.init = 16'hbbbb;
    LUT4 TS_N_I_0_1_lut (.A(TS_N_c), .Z(TS_N_N_9)) /* synthesis lut_function=(!(A)) */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(92[17:22])
    defparam TS_N_I_0_1_lut.init = 16'h5555;
    LUT4 i397_3_lut (.A(ramTap[7]), .B(ramTap[0]), .C(sampledRW), .Z(RAM_OE_N_c)) /* synthesis lut_function=(A+!(B (C))) */ ;
    defparam i397_3_lut.init = 16'hbfbf;
    LUT4 i2_3_lut (.A(prevTS_2_N), .B(previousTS_N), .C(TS_N_c), .Z(n376)) /* synthesis lut_function=(A (B (C))) */ ;
    defparam i2_3_lut.init = 16'h8080;
    
endmodule
//
// Verilog Description of module ZenDelayLine
//

module ZenDelayLine (HI_FREQ_TIMING_CLK, \romTap[0] , romTap_15__N_2, 
            \romTap[11] , \romTap[13] , \romTap[14] , \romTap[15] ) /* synthesis syn_module_defined=1 */ ;
    input HI_FREQ_TIMING_CLK;
    output \romTap[0] ;
    input romTap_15__N_2;
    output \romTap[11] ;
    output \romTap[13] ;
    output \romTap[14] ;
    output \romTap[15] ;
    
    wire HI_FREQ_TIMING_CLK /* synthesis is_clock=1, SET_AS_NETWORK=HI_FREQ_TIMING_CLK */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(29[7:25])
    wire [31:0]TAP;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zendelayline.v(6[29:32])
    
    FD1S3AX delay__1_i2 (.D(\romTap[0] ), .CK(HI_FREQ_TIMING_CLK), .Q(TAP[1]));   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zendelayline.v(11[12] 14[8])
    defparam delay__1_i2.GSR = "ENABLED";
    FD1S3AX delay__1_i1 (.D(romTap_15__N_2), .CK(HI_FREQ_TIMING_CLK), .Q(\romTap[0] ));   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zendelayline.v(11[12] 14[8])
    defparam delay__1_i1.GSR = "ENABLED";
    FD1S3AX delay__1_i3 (.D(TAP[1]), .CK(HI_FREQ_TIMING_CLK), .Q(TAP[2]));   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zendelayline.v(11[12] 14[8])
    defparam delay__1_i3.GSR = "ENABLED";
    FD1S3AX delay__1_i4 (.D(TAP[2]), .CK(HI_FREQ_TIMING_CLK), .Q(TAP[3]));   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zendelayline.v(11[12] 14[8])
    defparam delay__1_i4.GSR = "ENABLED";
    FD1S3AX delay__1_i5 (.D(TAP[3]), .CK(HI_FREQ_TIMING_CLK), .Q(TAP[4]));   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zendelayline.v(11[12] 14[8])
    defparam delay__1_i5.GSR = "ENABLED";
    FD1S3AX delay__1_i6 (.D(TAP[4]), .CK(HI_FREQ_TIMING_CLK), .Q(TAP[5]));   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zendelayline.v(11[12] 14[8])
    defparam delay__1_i6.GSR = "ENABLED";
    FD1S3AX delay__1_i7 (.D(TAP[5]), .CK(HI_FREQ_TIMING_CLK), .Q(TAP[6]));   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zendelayline.v(11[12] 14[8])
    defparam delay__1_i7.GSR = "ENABLED";
    FD1S3AX delay__1_i8 (.D(TAP[6]), .CK(HI_FREQ_TIMING_CLK), .Q(TAP[7]));   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zendelayline.v(11[12] 14[8])
    defparam delay__1_i8.GSR = "ENABLED";
    FD1S3AX delay__1_i9 (.D(TAP[7]), .CK(HI_FREQ_TIMING_CLK), .Q(TAP[8]));   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zendelayline.v(11[12] 14[8])
    defparam delay__1_i9.GSR = "ENABLED";
    FD1S3AX delay__1_i10 (.D(TAP[8]), .CK(HI_FREQ_TIMING_CLK), .Q(TAP[9]));   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zendelayline.v(11[12] 14[8])
    defparam delay__1_i10.GSR = "ENABLED";
    FD1S3AX delay__1_i11 (.D(TAP[9]), .CK(HI_FREQ_TIMING_CLK), .Q(TAP[10]));   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zendelayline.v(11[12] 14[8])
    defparam delay__1_i11.GSR = "ENABLED";
    FD1S3AX delay__1_i12 (.D(TAP[10]), .CK(HI_FREQ_TIMING_CLK), .Q(\romTap[11] ));   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zendelayline.v(11[12] 14[8])
    defparam delay__1_i12.GSR = "ENABLED";
    FD1S3AX delay__1_i13 (.D(\romTap[11] ), .CK(HI_FREQ_TIMING_CLK), .Q(TAP[12]));   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zendelayline.v(11[12] 14[8])
    defparam delay__1_i13.GSR = "ENABLED";
    FD1S3AX delay__1_i14 (.D(TAP[12]), .CK(HI_FREQ_TIMING_CLK), .Q(\romTap[13] ));   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zendelayline.v(11[12] 14[8])
    defparam delay__1_i14.GSR = "ENABLED";
    FD1S3AX delay__1_i15 (.D(\romTap[13] ), .CK(HI_FREQ_TIMING_CLK), .Q(\romTap[14] ));   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zendelayline.v(11[12] 14[8])
    defparam delay__1_i15.GSR = "ENABLED";
    FD1S3AX delay__1_i16 (.D(\romTap[14] ), .CK(HI_FREQ_TIMING_CLK), .Q(\romTap[15] ));   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zendelayline.v(11[12] 14[8])
    defparam delay__1_i16.GSR = "ENABLED";
    
endmodule
//
// Verilog Description of module PUR
// module not written out since it is a black-box. 
//

//
// Verilog Description of module ZenDelayLine_U0
//

module ZenDelayLine_U0 (\ramTap[0] , HI_FREQ_TIMING_CLK, ramTap_7__N_1, 
            \ramTap[1] , \ramTap[6] , \ramTap[7] ) /* synthesis syn_module_defined=1 */ ;
    output \ramTap[0] ;
    input HI_FREQ_TIMING_CLK;
    input ramTap_7__N_1;
    output \ramTap[1] ;
    output \ramTap[6] ;
    output \ramTap[7] ;
    
    wire HI_FREQ_TIMING_CLK /* synthesis is_clock=1, SET_AS_NETWORK=HI_FREQ_TIMING_CLK */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(29[7:25])
    wire [31:0]TAP;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zendelayline.v(6[29:32])
    
    FD1S3AX delay__0_i1 (.D(ramTap_7__N_1), .CK(HI_FREQ_TIMING_CLK), .Q(\ramTap[0] ));   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zendelayline.v(11[12] 14[8])
    defparam delay__0_i1.GSR = "ENABLED";
    FD1S3AX delay__0_i2 (.D(\ramTap[0] ), .CK(HI_FREQ_TIMING_CLK), .Q(\ramTap[1] ));   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zendelayline.v(11[12] 14[8])
    defparam delay__0_i2.GSR = "ENABLED";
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
// Verilog Description of module ZenAddressDecode
//

module ZenAddressDecode (A_c_23, A_c_29, A_c_26, A_c_31, A_c_27, A_c_28, 
            ramTrigger, ramTap_7__N_1, A_c_25, A_c_24, A_c_30, n538, 
            n537, romTrigger, romTap_15__N_2) /* synthesis syn_module_defined=1 */ ;
    input A_c_23;
    input A_c_29;
    input A_c_26;
    input A_c_31;
    input A_c_27;
    input A_c_28;
    input ramTrigger;
    output ramTap_7__N_1;
    input A_c_25;
    input A_c_24;
    input A_c_30;
    output n538;
    output n537;
    input romTrigger;
    output romTap_15__N_2;
    
    
    wire n12, n499;
    
    LUT4 i5_4_lut (.A(A_c_23), .B(A_c_29), .C(A_c_26), .D(A_c_31), .Z(n12)) /* synthesis lut_function=(A+(B+(C+(D)))) */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zenaddressdecode.v(11[11] 14[16])
    defparam i5_4_lut.init = 16'hfffe;
    LUT4 ramTrigger_I_0_2_lut_4_lut (.A(n499), .B(A_c_27), .C(A_c_28), 
         .D(ramTrigger), .Z(ramTap_7__N_1)) /* synthesis lut_function=(!(A+((C+!(D))+!B))) */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zenaddressdecode.v(11[11] 14[16])
    defparam ramTrigger_I_0_2_lut_4_lut.init = 16'h0400;
    LUT4 i6_4_lut (.A(A_c_25), .B(n12), .C(A_c_24), .D(A_c_30), .Z(n499)) /* synthesis lut_function=(A+(B+(C+(D)))) */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zenaddressdecode.v(11[11] 14[16])
    defparam i6_4_lut.init = 16'hfffe;
    LUT4 i2_3_lut_rep_2 (.A(n499), .B(A_c_27), .C(A_c_28), .Z(n538)) /* synthesis lut_function=(A+((C)+!B)) */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zenaddressdecode.v(11[11] 14[16])
    defparam i2_3_lut_rep_2.init = 16'hfbfb;
    LUT4 i2_3_lut_rep_1 (.A(n499), .B(A_c_27), .C(A_c_28), .Z(n537)) /* synthesis lut_function=(A+(B+!(C))) */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zenaddressdecode.v(11[11] 14[16])
    defparam i2_3_lut_rep_1.init = 16'hefef;
    LUT4 romTrigger_I_0_2_lut_4_lut (.A(n499), .B(A_c_27), .C(A_c_28), 
         .D(romTrigger), .Z(romTap_15__N_2)) /* synthesis lut_function=(!(A+(B+!(C (D))))) */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zenaddressdecode.v(11[11] 14[16])
    defparam romTrigger_I_0_2_lut_4_lut.init = 16'h1000;
    
endmodule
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
    wire EARLY_CLK /* synthesis is_clock=1, SET_AS_NETWORK=EARLY_CLK */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(28[7:16])
    wire HI_FREQ_TIMING_CLK /* synthesis is_clock=1, SET_AS_NETWORK=HI_FREQ_TIMING_CLK */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(29[7:25])
    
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
            .LOCK(LOCK_c)) /* synthesis FREQUENCY_PIN_CLKOS3="400.000000", FREQUENCY_PIN_CLKOS2="200.000000", FREQUENCY_PIN_CLKOS="50.000000", FREQUENCY_PIN_CLKOP="50.000000", FREQUENCY_PIN_CLKI="50.000000", ICP_CURRENT="7", LPF_RESISTOR="72", syn_instantiated=1, LSE_LINE_FILE_ID=3, LSE_LCOL=9, LSE_RCOL=3, LSE_LLINE=32, LSE_RLINE=40 */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(32[9] 40[3])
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
    defparam PLLInst_0.CLKOS2_FPHASE = 2;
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
