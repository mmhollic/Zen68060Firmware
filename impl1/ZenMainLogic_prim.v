// Verilog netlist produced by program LSE :  version Diamond (64-bit) 3.14.0.75.2
// Netlist written on Mon Dec 07 21:58:12 2026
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
    
    wire GND_net /* synthesis DOUT="TRUE", SLEWRATE="FAST" */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zenpll.v(21[10:19])
    wire CLK_c /* synthesis is_clock=1 */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(5[13:16])
    wire RW_OUT_c_c /* synthesis DOUT="TRUE", SLEWRATE="FAST" */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(10[14:20])
    wire TA_N_c /* synthesis DOUT="TRUE", SLEWRATE="FAST" */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(11[14:18])
    wire RAM_CS_N_c /* synthesis DOUT="TRUE", SLEWRATE="FAST" */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(13[14:22])
    wire RAM_OE_N_c /* synthesis DOUT="TRUE", SLEWRATE="FAST" */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(14[14:22])
    wire ROM_CS_N_c /* synthesis DOUT="TRUE", SLEWRATE="FAST" */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(15[14:22])
    wire EARLY_CLK /* synthesis is_clock=1, SET_AS_NETWORK=EARLY_CLK */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(28[7:16])
    wire HI_FREQ_TIMING_CLK /* synthesis is_clock=1, SET_AS_NETWORK=HI_FREQ_TIMING_CLK */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(29[7:25])
    
    wire LOCK_c, RST_c, A_c_31, A_c_30, A_c_29, A_c_28, A_c_27, 
        A_c_26, A_c_25, A_c_24, A_c_23, TS_N_c, ramTrigger, sampledRW, 
        previousTS_N;
    wire [31:0]ramTap;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(95[14:20])
    wire [31:0]romTap;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(102[14:20])
    
    wire TS_N_N_6, previousTS_N_N_8, RAM_ADDR_N_17, VCC_net;
    
    VHI i83 (.Z(VCC_net));
    OB CLA_N_pad (.I(GND_net), .O(CLA_N));   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(12[14:19])
    OB TA_N_pad (.I(TA_N_c), .O(TA_N));   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(11[14:18])
    OB RW_OUT_pad (.I(RW_OUT_c_c), .O(RW_OUT));   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(10[14:20])
    FD1S3JX romTrigger_28 (.D(previousTS_N_N_8), .CK(EARLY_CLK), .PD(TS_N_N_6), 
            .Q(RAM_OE_N_c)) /* synthesis lse_init_val=0 */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(84[9] 91[5])
    defparam romTrigger_28.GSR = "ENABLED";
    FD1S3AX sampledRW_25 (.D(RW_OUT_c_c), .CK(EARLY_CLK), .Q(sampledRW)) /* synthesis lse_init_val=0 */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(84[9] 91[5])
    defparam sampledRW_25.GSR = "ENABLED";
    IB A_pad_31 (.I(A[31]), .O(A_c_31));   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(4[22:23])
    VLO i1 (.Z(GND_net));
    OB ROM_CS_N_pad (.I(ROM_CS_N_c), .O(ROM_CS_N));   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(15[14:22])
    OB RAM_OE_N_pad (.I(RAM_OE_N_c), .O(RAM_OE_N));   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(14[14:22])
    IB RST_pad (.I(RST), .O(RST_c));   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(3[13:16])
    PUR PUR_INST (.PUR(VCC_net));
    defparam PUR_INST.RST_PULSE = 1;
    TSALL TSALL_INST (.TSALL(GND_net));
    LUT4 TS_N_I_0_1_lut (.A(TS_N_c), .Z(TS_N_N_6)) /* synthesis lut_function=(!(A)) */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(89[17:24])
    defparam TS_N_I_0_1_lut.init = 16'h5555;
    LUT4 i120_4_lut (.A(ramTap[0]), .B(ramTap[6]), .C(ramTap[7]), .D(sampledRW), 
         .Z(RAM_CS_N_c)) /* synthesis lut_function=((B (C+!(D))+!B (C (D)))+!A) */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(110[24:75])
    defparam i120_4_lut.init = 16'hf5dd;
    FD1S3IX ramTrigger_26 (.D(RAM_ADDR_N_17), .CK(EARLY_CLK), .CD(TS_N_c), 
            .Q(ramTrigger)) /* synthesis lse_init_val=0 */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(84[9] 91[5])
    defparam ramTrigger_26.GSR = "ENABLED";
    OB ROM_BUFFER_OE_N_pad (.I(GND_net), .O(ROM_BUFFER_OE_N));   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(17[14:29])
    OB ROM_OE_N_pad (.I(GND_net), .O(ROM_OE_N));   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(16[14:22])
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
    FD1S3AY previousTS_N_27 (.D(TS_N_c), .CK(EARLY_CLK), .Q(previousTS_N)) /* synthesis lse_init_val=1 */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(84[9] 91[5])
    defparam previousTS_N_27.GSR = "ENABLED";
    ZenDelayLine_U0 u_ramdelay (.\ramTap[0] (ramTap[0]), .HI_FREQ_TIMING_CLK(HI_FREQ_TIMING_CLK), 
            .ramTrigger(ramTrigger), .\ramTap[6] (ramTap[6]), .\ramTap[7] (ramTap[7])) /* synthesis syn_module_defined=1 */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(96[15] 100[3])
    ZenAddressDecode u_decode (.A_c_25(A_c_25), .A_c_24(A_c_24), .A_c_30(A_c_30), 
            .A_c_23(A_c_23), .A_c_29(A_c_29), .A_c_26(A_c_26), .A_c_31(A_c_31), 
            .A_c_27(A_c_27), .A_c_28(A_c_28), .RAM_ADDR_N_17(RAM_ADDR_N_17), 
            .TA_N_c(TA_N_c)) /* synthesis syn_module_defined=1 */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(64[22] 68[3])
    LUT4 previousTS_N_I_0_30_1_lut (.A(previousTS_N), .Z(previousTS_N_N_8)) /* synthesis lut_function=(!(A)) */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(89[25:40])
    defparam previousTS_N_I_0_30_1_lut.init = 16'h5555;
    GSR GSR_INST (.GSR(VCC_net));
    ZenDelayLine u_romdelay (.\romTap[0] (romTap[0]), .HI_FREQ_TIMING_CLK(HI_FREQ_TIMING_CLK), 
            .RAM_OE_N_c(RAM_OE_N_c), .\romTap[15] (romTap[15])) /* synthesis syn_module_defined=1 */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(103[15] 107[3])
    LUT4 ROM_CS_N_I_0_4_lut (.A(romTap[0]), .B(previousTS_N), .C(romTap[15]), 
         .D(TA_N_c), .Z(ROM_CS_N_c)) /* synthesis lut_function=(A (B (C)+!B !((D)+!C))+!A (B+!(D))) */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(113[24:79])
    defparam ROM_CS_N_I_0_4_lut.init = 16'hc4f5;
    ZenPLL u_ZenPLL (.CLK_c(CLK_c), .RST_c(RST_c), .EARLY_CLK(EARLY_CLK), 
           .HI_FREQ_TIMING_CLK(HI_FREQ_TIMING_CLK), .LOCK_c(LOCK_c), .GND_net(GND_net)) /* synthesis NGD_DRC_MASK=1, syn_module_defined=1 */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(32[9] 40[3])
    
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
// Verilog Description of module ZenDelayLine_U0
//

module ZenDelayLine_U0 (\ramTap[0] , HI_FREQ_TIMING_CLK, ramTrigger, \ramTap[6] , 
            \ramTap[7] ) /* synthesis syn_module_defined=1 */ ;
    output \ramTap[0] ;
    input HI_FREQ_TIMING_CLK;
    input ramTrigger;
    output \ramTap[6] ;
    output \ramTap[7] ;
    
    wire HI_FREQ_TIMING_CLK /* synthesis is_clock=1, SET_AS_NETWORK=HI_FREQ_TIMING_CLK */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(29[7:25])
    wire [31:0]TAP;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zendelayline.v(6[29:32])
    
    FD1S3AX delay__0_i1 (.D(ramTrigger), .CK(HI_FREQ_TIMING_CLK), .Q(\ramTap[0] ));   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zendelayline.v(11[12] 14[8])
    defparam delay__0_i1.GSR = "ENABLED";
    FD1S3AX delay__0_i2 (.D(\ramTap[0] ), .CK(HI_FREQ_TIMING_CLK), .Q(TAP[1]));   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zendelayline.v(11[12] 14[8])
    defparam delay__0_i2.GSR = "ENABLED";
    FD1S3AX delay__0_i3 (.D(TAP[1]), .CK(HI_FREQ_TIMING_CLK), .Q(TAP[2]));   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zendelayline.v(11[12] 14[8])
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

module ZenAddressDecode (A_c_25, A_c_24, A_c_30, A_c_23, A_c_29, A_c_26, 
            A_c_31, A_c_27, A_c_28, RAM_ADDR_N_17, TA_N_c) /* synthesis syn_module_defined=1 */ ;
    input A_c_25;
    input A_c_24;
    input A_c_30;
    input A_c_23;
    input A_c_29;
    input A_c_26;
    input A_c_31;
    input A_c_27;
    input A_c_28;
    output RAM_ADDR_N_17;
    output TA_N_c;
    
    wire TA_N_c /* synthesis DOUT="TRUE", SLEWRATE="FAST" */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(11[14:18])
    
    wire n12, n197;
    
    LUT4 i6_4_lut (.A(A_c_25), .B(n12), .C(A_c_24), .D(A_c_30), .Z(n197)) /* synthesis lut_function=(A+(B+(C+(D)))) */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zenaddressdecode.v(11[11] 14[16])
    defparam i6_4_lut.init = 16'hfffe;
    LUT4 i5_4_lut (.A(A_c_23), .B(A_c_29), .C(A_c_26), .D(A_c_31), .Z(n12)) /* synthesis lut_function=(A+(B+(C+(D)))) */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zenaddressdecode.v(11[11] 14[16])
    defparam i5_4_lut.init = 16'hfffe;
    LUT4 i123_3_lut (.A(n197), .B(A_c_27), .C(A_c_28), .Z(RAM_ADDR_N_17)) /* synthesis lut_function=(!(A+((C)+!B))) */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zenaddressdecode.v(11[11] 14[16])
    defparam i123_3_lut.init = 16'h0404;
    LUT4 i127_3_lut (.A(n197), .B(A_c_27), .C(A_c_28), .Z(TA_N_c)) /* synthesis lut_function=(!(A+(B+!(C)))) */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zenaddressdecode.v(35[19:50])
    defparam i127_3_lut.init = 16'h1010;
    
endmodule
//
// Verilog Description of module ZenDelayLine
//

module ZenDelayLine (\romTap[0] , HI_FREQ_TIMING_CLK, RAM_OE_N_c, \romTap[15] ) /* synthesis syn_module_defined=1 */ ;
    output \romTap[0] ;
    input HI_FREQ_TIMING_CLK;
    input RAM_OE_N_c;
    output \romTap[15] ;
    
    wire HI_FREQ_TIMING_CLK /* synthesis is_clock=1, SET_AS_NETWORK=HI_FREQ_TIMING_CLK */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(29[7:25])
    wire RAM_OE_N_c /* synthesis DOUT="TRUE", SLEWRATE="FAST" */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(14[14:22])
    wire [31:0]TAP;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zendelayline.v(6[29:32])
    
    FD1S3AX delay__1_i1 (.D(RAM_OE_N_c), .CK(HI_FREQ_TIMING_CLK), .Q(\romTap[0] ));   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zendelayline.v(11[12] 14[8])
    defparam delay__1_i1.GSR = "ENABLED";
    FD1S3AX delay__1_i2 (.D(\romTap[0] ), .CK(HI_FREQ_TIMING_CLK), .Q(TAP[1]));   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zendelayline.v(11[12] 14[8])
    defparam delay__1_i2.GSR = "ENABLED";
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
    FD1S3AX delay__1_i12 (.D(TAP[10]), .CK(HI_FREQ_TIMING_CLK), .Q(TAP[11]));   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zendelayline.v(11[12] 14[8])
    defparam delay__1_i12.GSR = "ENABLED";
    FD1S3AX delay__1_i13 (.D(TAP[11]), .CK(HI_FREQ_TIMING_CLK), .Q(TAP[12]));   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zendelayline.v(11[12] 14[8])
    defparam delay__1_i13.GSR = "ENABLED";
    FD1S3AX delay__1_i14 (.D(TAP[12]), .CK(HI_FREQ_TIMING_CLK), .Q(TAP[13]));   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zendelayline.v(11[12] 14[8])
    defparam delay__1_i14.GSR = "ENABLED";
    FD1S3AX delay__1_i15 (.D(TAP[13]), .CK(HI_FREQ_TIMING_CLK), .Q(TAP[14]));   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zendelayline.v(11[12] 14[8])
    defparam delay__1_i15.GSR = "ENABLED";
    FD1S3AX delay__1_i16 (.D(TAP[14]), .CK(HI_FREQ_TIMING_CLK), .Q(\romTap[15] ));   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zendelayline.v(11[12] 14[8])
    defparam delay__1_i16.GSR = "ENABLED";
    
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
    wire EARLY_CLK /* synthesis is_clock=1, SET_AS_NETWORK=EARLY_CLK */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(28[7:16])
    wire HI_FREQ_TIMING_CLK /* synthesis is_clock=1, SET_AS_NETWORK=HI_FREQ_TIMING_CLK */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(29[7:25])
    wire GND_net /* synthesis DOUT="TRUE", SLEWRATE="FAST" */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zenpll.v(21[10:19])
    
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
