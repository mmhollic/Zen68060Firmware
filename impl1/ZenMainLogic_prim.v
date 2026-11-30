// Verilog netlist produced by program LSE :  version Diamond (64-bit) 3.14.0.75.2
// Netlist written on Sun Nov 29 14:13:42 2026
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
    
    wire GND_net /* synthesis DOUT="TRUE", SLEWRATE="FAST" */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zentimingsequencer.v(5[16:19])
    wire CLK_c /* synthesis is_clock=1 */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(5[13:16])
    wire RW_OUT_c_c /* synthesis DOUT="TRUE", SLEWRATE="FAST" */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(10[14:20])
    wire TA_N_c /* synthesis DOUT="TRUE", SLEWRATE="FAST" */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(11[14:18])
    wire RAM_CS_N_c /* synthesis DOUT="TRUE", SLEWRATE="FAST" */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(13[14:22])
    wire RAM_OE_N_c /* synthesis DOUT="TRUE", SLEWRATE="FAST" */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(14[14:22])
    wire EARLY_CLK /* synthesis is_clock=1, SET_AS_NETWORK=EARLY_CLK */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(27[7:16])
    wire HI_FREQ_TIMING_CLK /* synthesis is_clock=1, SET_AS_NETWORK=HI_FREQ_TIMING_CLK */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(28[7:25])
    
    wire VCC_net, LOCK_c, RST_c, A_c_31, A_c_30, A_c_29, A_c_28, 
        A_c_27, A_c_26, A_c_25, A_c_24, A_c_23, TS_N_c, startRAM, 
        RAM_ADDR_N_4;
    
    VHI i2 (.Z(VCC_net));
    ZenAddressDecode u_decode (.A_c_25(A_c_25), .A_c_28(A_c_28), .A_c_26(A_c_26), 
            .A_c_29(A_c_29), .A_c_31(A_c_31), .A_c_27(A_c_27), .A_c_30(A_c_30), 
            .A_c_24(A_c_24), .A_c_23(A_c_23), .RAM_ADDR_N_4(RAM_ADDR_N_4)) /* synthesis syn_module_defined=1 */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(61[22] 65[3])
    VLO i1 (.Z(GND_net));
    IB A_pad_25 (.I(A[25]), .O(A_c_25));   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(4[22:23])
    IB A_pad_26 (.I(A[26]), .O(A_c_26));   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(4[22:23])
    ZenTimingSequencer u_RAM_TIMING (.startRAM(startRAM), .HI_FREQ_TIMING_CLK(HI_FREQ_TIMING_CLK), 
            .TA_N_c(TA_N_c), .RAM_OE_N_c(RAM_OE_N_c), .RAM_CS_N_c(RAM_CS_N_c)) /* synthesis syn_module_defined=1 */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(80[21] 91[3])
    PUR PUR_INST (.PUR(VCC_net));
    defparam PUR_INST.RST_PULSE = 1;
    IB A_pad_28 (.I(A[28]), .O(A_c_28));   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(4[22:23])
    FD1S3IX startRAM_12 (.D(RAM_ADDR_N_4), .CK(EARLY_CLK), .CD(TS_N_c), 
            .Q(startRAM)) /* synthesis lse_init_val=0 */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(73[9] 78[5])
    defparam startRAM_12.GSR = "ENABLED";
    IB RW_OUT_c_pad (.I(RW_IN), .O(RW_OUT_c_c));   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(7[13:18])
    IB TS_N_pad (.I(TS_N), .O(TS_N_c));   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(6[13:17])
    IB CLK_pad (.I(CLK), .O(CLK_c));   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(5[13:16])
    IB A_pad_23 (.I(A[23]), .O(A_c_23));   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(4[22:23])
    IB A_pad_24 (.I(A[24]), .O(A_c_24));   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(4[22:23])
    OB CLA_N_pad (.I(GND_net), .O(CLA_N));   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(12[14:19])
    IB A_pad_27 (.I(A[27]), .O(A_c_27));   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(4[22:23])
    OB TA_N_pad (.I(TA_N_c), .O(TA_N));   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(11[14:18])
    OB ROM_CS_N_pad (.I(GND_net), .O(ROM_CS_N));   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(15[14:22])
    IB A_pad_29 (.I(A[29]), .O(A_c_29));   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(4[22:23])
    IB A_pad_30 (.I(A[30]), .O(A_c_30));   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(4[22:23])
    IB A_pad_31 (.I(A[31]), .O(A_c_31));   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(4[22:23])
    OB RAM_OE_N_pad (.I(RAM_OE_N_c), .O(RAM_OE_N));   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(14[14:22])
    IB RST_pad (.I(RST), .O(RST_c));   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(3[13:16])
    OB RAM_CS_N_pad (.I(RAM_CS_N_c), .O(RAM_CS_N));   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(13[14:22])
    OB ROM_BUFFER_OE_N_pad (.I(GND_net), .O(ROM_BUFFER_OE_N));   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(17[14:29])
    OB ROM_OE_N_pad (.I(GND_net), .O(ROM_OE_N));   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(16[14:22])
    OB RW_OUT_pad (.I(RW_OUT_c_c), .O(RW_OUT));   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(10[14:20])
    OB LOCK_pad (.I(LOCK_c), .O(LOCK));   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(2[14:18])
    TSALL TSALL_INST (.TSALL(GND_net));
    GSR GSR_INST (.GSR(VCC_net));
    ZenPLL u_ZenPLL (.CLK_c(CLK_c), .RST_c(RST_c), .EARLY_CLK(EARLY_CLK), 
           .HI_FREQ_TIMING_CLK(HI_FREQ_TIMING_CLK), .LOCK_c(LOCK_c), .GND_net(GND_net)) /* synthesis NGD_DRC_MASK=1, syn_module_defined=1 */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(31[9] 39[3])
    
endmodule
//
// Verilog Description of module ZenAddressDecode
//

module ZenAddressDecode (A_c_25, A_c_28, A_c_26, A_c_29, A_c_31, A_c_27, 
            A_c_30, A_c_24, A_c_23, RAM_ADDR_N_4) /* synthesis syn_module_defined=1 */ ;
    input A_c_25;
    input A_c_28;
    input A_c_26;
    input A_c_29;
    input A_c_31;
    input A_c_27;
    input A_c_30;
    input A_c_24;
    input A_c_23;
    output RAM_ADDR_N_4;
    
    
    wire n15, n14;
    
    LUT4 i6_4_lut (.A(A_c_25), .B(A_c_28), .C(A_c_26), .D(A_c_29), .Z(n15)) /* synthesis lut_function=(A+(B+(C+(D)))) */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zenaddressdecode.v(34[23:53])
    defparam i6_4_lut.init = 16'hfffe;
    LUT4 i5_3_lut (.A(A_c_31), .B(A_c_27), .C(A_c_30), .Z(n14)) /* synthesis lut_function=(A+((C)+!B)) */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zenaddressdecode.v(34[23:53])
    defparam i5_3_lut.init = 16'hfbfb;
    LUT4 i452_4_lut (.A(n15), .B(A_c_24), .C(n14), .D(A_c_23), .Z(RAM_ADDR_N_4)) /* synthesis lut_function=(!(A+(B+(C+(D))))) */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zenaddressdecode.v(34[23:53])
    defparam i452_4_lut.init = 16'h0001;
    
endmodule
//
// Verilog Description of module ZenTimingSequencer
//

module ZenTimingSequencer (startRAM, HI_FREQ_TIMING_CLK, TA_N_c, RAM_OE_N_c, 
            RAM_CS_N_c) /* synthesis syn_module_defined=1 */ ;
    input startRAM;
    input HI_FREQ_TIMING_CLK;
    output TA_N_c;
    output RAM_OE_N_c;
    output RAM_CS_N_c;
    
    wire HI_FREQ_TIMING_CLK /* synthesis is_clock=1, SET_AS_NETWORK=HI_FREQ_TIMING_CLK */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(28[7:25])
    wire TA_N_c /* synthesis DOUT="TRUE", SLEWRATE="FAST" */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(11[14:18])
    wire RAM_OE_N_c /* synthesis DOUT="TRUE", SLEWRATE="FAST" */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(14[14:22])
    wire RAM_CS_N_c /* synthesis DOUT="TRUE", SLEWRATE="FAST" */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(13[14:22])
    wire [9:0]oe_8__N_66;
    
    wire n347;
    wire [3:0]remaining;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zentimingsequencer.v(20[27:36])
    
    wire HI_FREQ_TIMING_CLK_enable_13;
    wire [3:0]remaining_3__N_52;
    wire [9:0]oe;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zentimingsequencer.v(23[21:23])
    
    wire n538;
    wire [8:0]n98;
    wire [9:0]cs;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zentimingsequencer.v(22[21:23])
    wire [8:0]n88;
    
    wire n291;
    wire [8:0]n108;
    wire [9:0]ta;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zentimingsequencer.v(24[21:23])
    
    wire n4;
    wire [3:0]n42;
    
    wire n344, n342, n340;
    
    LUT4 i295_2_lut (.A(startRAM), .B(oe_8__N_66[6]), .Z(n347)) /* synthesis lut_function=(!((B)+!A)) */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zentimingsequencer.v(30[12] 73[8])
    defparam i295_2_lut.init = 16'h2222;
    FD1P3AX remaining_i0 (.D(remaining_3__N_52[0]), .SP(HI_FREQ_TIMING_CLK_enable_13), 
            .CK(HI_FREQ_TIMING_CLK), .Q(remaining[0])) /* synthesis lse_init_val=0, LSE_LINE_FILE_ID=3, LSE_LCOL=21, LSE_RCOL=3, LSE_LLINE=80, LSE_RLINE=91 */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zentimingsequencer.v(30[12] 73[8])
    defparam remaining_i0.GSR = "ENABLED";
    LUT4 i362_2_lut (.A(oe[6]), .B(n538), .Z(n98[6])) /* synthesis lut_function=(A+!(B)) */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zentimingsequencer.v(54[13] 61[16])
    defparam i362_2_lut.init = 16'hbbbb;
    FD1P3IX cs_i8 (.D(n88[7]), .SP(HI_FREQ_TIMING_CLK_enable_13), .CD(n347), 
            .CK(HI_FREQ_TIMING_CLK), .Q(cs[8])) /* synthesis lse_init_val=1, LSE_LINE_FILE_ID=3, LSE_LCOL=21, LSE_RCOL=3, LSE_LLINE=80, LSE_RLINE=91 */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zentimingsequencer.v(30[12] 73[8])
    defparam cs_i8.GSR = "ENABLED";
    FD1S3AX BUSY_34 (.D(n291), .CK(HI_FREQ_TIMING_CLK), .Q(oe_8__N_66[6])) /* synthesis lse_init_val=0, LSE_LINE_FILE_ID=3, LSE_LCOL=21, LSE_RCOL=3, LSE_LLINE=80, LSE_RLINE=91 */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zentimingsequencer.v(30[12] 73[8])
    defparam BUSY_34.GSR = "ENABLED";
    LUT4 i3_4_lut_rep_13 (.A(remaining[0]), .B(remaining[2]), .C(remaining[1]), 
         .D(remaining[3]), .Z(n538)) /* synthesis lut_function=((B+(C+(D)))+!A) */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zentimingsequencer.v(43[17:31])
    defparam i3_4_lut_rep_13.init = 16'hfffd;
    FD1P3IX ta_i9 (.D(n108[8]), .SP(HI_FREQ_TIMING_CLK_enable_13), .CD(n347), 
            .CK(HI_FREQ_TIMING_CLK), .Q(TA_N_c)) /* synthesis lse_init_val=1, LSE_LINE_FILE_ID=3, LSE_LCOL=21, LSE_RCOL=3, LSE_LLINE=80, LSE_RLINE=91 */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zentimingsequencer.v(30[12] 73[8])
    defparam ta_i9.GSR = "ENABLED";
    FD1P3IX ta_i8 (.D(n108[7]), .SP(HI_FREQ_TIMING_CLK_enable_13), .CD(n347), 
            .CK(HI_FREQ_TIMING_CLK), .Q(ta[8])) /* synthesis lse_init_val=1, LSE_LINE_FILE_ID=3, LSE_LCOL=21, LSE_RCOL=3, LSE_LLINE=80, LSE_RLINE=91 */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zentimingsequencer.v(30[12] 73[8])
    defparam ta_i8.GSR = "ENABLED";
    LUT4 i284_3_lut_3_lut (.A(startRAM), .B(oe_8__N_66[6]), .C(n538), 
         .Z(n291)) /* synthesis lut_function=(A ((C)+!B)+!A (B (C))) */ ;
    defparam i284_3_lut_3_lut.init = 16'he2e2;
    LUT4 i356_2_lut (.A(ta[8]), .B(n538), .Z(n108[8])) /* synthesis lut_function=(A+!(B)) */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zentimingsequencer.v(54[13] 61[16])
    defparam i356_2_lut.init = 16'hbbbb;
    LUT4 i369_2_lut (.A(cs[7]), .B(n538), .Z(n88[7])) /* synthesis lut_function=(A+!(B)) */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zentimingsequencer.v(54[13] 61[16])
    defparam i369_2_lut.init = 16'hbbbb;
    FD1P3IX ta_i7 (.D(n108[6]), .SP(HI_FREQ_TIMING_CLK_enable_13), .CD(n347), 
            .CK(HI_FREQ_TIMING_CLK), .Q(ta[7])) /* synthesis lse_init_val=1, LSE_LINE_FILE_ID=3, LSE_LCOL=21, LSE_RCOL=3, LSE_LLINE=80, LSE_RLINE=91 */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zentimingsequencer.v(30[12] 73[8])
    defparam ta_i7.GSR = "ENABLED";
    FD1P3IX ta_i6 (.D(n108[5]), .SP(HI_FREQ_TIMING_CLK_enable_13), .CD(n347), 
            .CK(HI_FREQ_TIMING_CLK), .Q(ta[6])) /* synthesis lse_init_val=1, LSE_LINE_FILE_ID=3, LSE_LCOL=21, LSE_RCOL=3, LSE_LLINE=80, LSE_RLINE=91 */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zentimingsequencer.v(30[12] 73[8])
    defparam ta_i6.GSR = "ENABLED";
    LUT4 i358_2_lut (.A(ta[6]), .B(n538), .Z(n108[6])) /* synthesis lut_function=(A+!(B)) */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zentimingsequencer.v(54[13] 61[16])
    defparam i358_2_lut.init = 16'hbbbb;
    FD1P3IX oe_i9 (.D(n98[8]), .SP(HI_FREQ_TIMING_CLK_enable_13), .CD(n347), 
            .CK(HI_FREQ_TIMING_CLK), .Q(RAM_OE_N_c)) /* synthesis lse_init_val=1, LSE_LINE_FILE_ID=3, LSE_LCOL=21, LSE_RCOL=3, LSE_LLINE=80, LSE_RLINE=91 */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zentimingsequencer.v(30[12] 73[8])
    defparam oe_i9.GSR = "ENABLED";
    FD1P3IX oe_i8 (.D(n98[7]), .SP(HI_FREQ_TIMING_CLK_enable_13), .CD(n347), 
            .CK(HI_FREQ_TIMING_CLK), .Q(oe[8])) /* synthesis lse_init_val=1, LSE_LINE_FILE_ID=3, LSE_LCOL=21, LSE_RCOL=3, LSE_LLINE=80, LSE_RLINE=91 */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zentimingsequencer.v(30[12] 73[8])
    defparam oe_i8.GSR = "ENABLED";
    FD1P3IX oe_i7 (.D(n98[6]), .SP(HI_FREQ_TIMING_CLK_enable_13), .CD(n347), 
            .CK(HI_FREQ_TIMING_CLK), .Q(oe[7])) /* synthesis lse_init_val=1, LSE_LINE_FILE_ID=3, LSE_LCOL=21, LSE_RCOL=3, LSE_LLINE=80, LSE_RLINE=91 */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zentimingsequencer.v(30[12] 73[8])
    defparam oe_i7.GSR = "ENABLED";
    LUT4 i363_4_lut (.A(remaining[3]), .B(n538), .C(remaining[2]), .D(n4), 
         .Z(n42[3])) /* synthesis lut_function=(A (B (C+(D)))+!A !((C+(D))+!B)) */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zentimingsequencer.v(54[13] 61[16])
    defparam i363_4_lut.init = 16'h8884;
    FD1P3JX remaining_i3 (.D(n42[3]), .SP(HI_FREQ_TIMING_CLK_enable_13), 
            .PD(n347), .CK(HI_FREQ_TIMING_CLK), .Q(remaining[3])) /* synthesis lse_init_val=0, LSE_LINE_FILE_ID=3, LSE_LCOL=21, LSE_RCOL=3, LSE_LLINE=80, LSE_RLINE=91 */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zentimingsequencer.v(30[12] 73[8])
    defparam remaining_i3.GSR = "ENABLED";
    FD1P3IX cs_i9 (.D(n88[8]), .SP(HI_FREQ_TIMING_CLK_enable_13), .CD(n347), 
            .CK(HI_FREQ_TIMING_CLK), .Q(RAM_CS_N_c)) /* synthesis lse_init_val=1, LSE_LINE_FILE_ID=3, LSE_LCOL=21, LSE_RCOL=3, LSE_LLINE=80, LSE_RLINE=91 */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zentimingsequencer.v(30[12] 73[8])
    defparam cs_i9.GSR = "ENABLED";
    LUT4 i1_2_lut_rep_12 (.A(startRAM), .B(oe_8__N_66[6]), .Z(HI_FREQ_TIMING_CLK_enable_13)) /* synthesis lut_function=(A+(B)) */ ;
    defparam i1_2_lut_rep_12.init = 16'heeee;
    FD1P3AX remaining_i2 (.D(remaining_3__N_52[2]), .SP(HI_FREQ_TIMING_CLK_enable_13), 
            .CK(HI_FREQ_TIMING_CLK), .Q(remaining[2])) /* synthesis lse_init_val=0, LSE_LINE_FILE_ID=3, LSE_LCOL=21, LSE_RCOL=3, LSE_LLINE=80, LSE_RLINE=91 */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zentimingsequencer.v(30[12] 73[8])
    defparam remaining_i2.GSR = "ENABLED";
    LUT4 i359_2_lut (.A(ta[5]), .B(n538), .Z(n108[5])) /* synthesis lut_function=(A+!(B)) */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zentimingsequencer.v(54[13] 61[16])
    defparam i359_2_lut.init = 16'hbbbb;
    LUT4 i361_2_lut (.A(oe[7]), .B(n538), .Z(n98[7])) /* synthesis lut_function=(A+!(B)) */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zentimingsequencer.v(54[13] 61[16])
    defparam i361_2_lut.init = 16'hbbbb;
    LUT4 i357_2_lut (.A(ta[7]), .B(n538), .Z(n108[7])) /* synthesis lut_function=(A+!(B)) */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zentimingsequencer.v(54[13] 61[16])
    defparam i357_2_lut.init = 16'hbbbb;
    FD1P3JX remaining_i1 (.D(n42[1]), .SP(HI_FREQ_TIMING_CLK_enable_13), 
            .PD(n347), .CK(HI_FREQ_TIMING_CLK), .Q(remaining[1])) /* synthesis lse_init_val=0, LSE_LINE_FILE_ID=3, LSE_LCOL=21, LSE_RCOL=3, LSE_LLINE=80, LSE_RLINE=91 */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zentimingsequencer.v(30[12] 73[8])
    defparam remaining_i1.GSR = "ENABLED";
    LUT4 i364_3_lut_2_lut (.A(remaining[0]), .B(remaining[1]), .Z(n42[1])) /* synthesis lut_function=(A (B)+!A !(B)) */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zentimingsequencer.v(43[17:31])
    defparam i364_3_lut_2_lut.init = 16'h9999;
    LUT4 i1_2_lut (.A(remaining[0]), .B(oe_8__N_66[6]), .Z(remaining_3__N_52[0])) /* synthesis lut_function=(!(A+!(B))) */ ;
    defparam i1_2_lut.init = 16'h4444;
    FD1S3JX cs_i7 (.D(n344), .CK(HI_FREQ_TIMING_CLK), .PD(oe_8__N_66[6]), 
            .Q(cs[7])) /* synthesis lse_init_val=1, LSE_LINE_FILE_ID=3, LSE_LCOL=21, LSE_RCOL=3, LSE_LLINE=80, LSE_RLINE=91 */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zentimingsequencer.v(30[12] 73[8])
    defparam cs_i7.GSR = "ENABLED";
    LUT4 i150_2_lut (.A(remaining[1]), .B(remaining[0]), .Z(n4)) /* synthesis lut_function=(A+(B)) */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zentimingsequencer.v(60[30:46])
    defparam i150_2_lut.init = 16'heeee;
    LUT4 i370_2_lut (.A(cs[8]), .B(n538), .Z(n88[8])) /* synthesis lut_function=(A+!(B)) */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zentimingsequencer.v(54[13] 61[16])
    defparam i370_2_lut.init = 16'hbbbb;
    FD1S3JX oe_i6 (.D(n342), .CK(HI_FREQ_TIMING_CLK), .PD(oe_8__N_66[6]), 
            .Q(oe[6])) /* synthesis lse_init_val=1, LSE_LINE_FILE_ID=3, LSE_LCOL=21, LSE_RCOL=3, LSE_LLINE=80, LSE_RLINE=91 */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zentimingsequencer.v(30[12] 73[8])
    defparam oe_i6.GSR = "ENABLED";
    LUT4 i2_4_lut (.A(oe_8__N_66[6]), .B(remaining[2]), .C(n538), .D(n4), 
         .Z(remaining_3__N_52[2])) /* synthesis lut_function=(A (B (C (D))+!B !((D)+!C))) */ ;
    defparam i2_4_lut.init = 16'h8020;
    FD1S3JX ta_i5 (.D(n340), .CK(HI_FREQ_TIMING_CLK), .PD(oe_8__N_66[6]), 
            .Q(ta[5])) /* synthesis lse_init_val=1, LSE_LINE_FILE_ID=3, LSE_LCOL=21, LSE_RCOL=3, LSE_LLINE=80, LSE_RLINE=91 */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zentimingsequencer.v(30[12] 73[8])
    defparam ta_i5.GSR = "ENABLED";
    LUT4 i292_2_lut (.A(startRAM), .B(cs[7]), .Z(n344)) /* synthesis lut_function=(!(A+!(B))) */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zentimingsequencer.v(30[12] 73[8])
    defparam i292_2_lut.init = 16'h4444;
    LUT4 i290_2_lut (.A(startRAM), .B(oe[6]), .Z(n342)) /* synthesis lut_function=(!(A+!(B))) */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zentimingsequencer.v(30[12] 73[8])
    defparam i290_2_lut.init = 16'h4444;
    LUT4 i288_2_lut (.A(startRAM), .B(ta[5]), .Z(n340)) /* synthesis lut_function=(!(A+!(B))) */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zentimingsequencer.v(30[12] 73[8])
    defparam i288_2_lut.init = 16'h4444;
    LUT4 i360_2_lut (.A(oe[8]), .B(n538), .Z(n98[8])) /* synthesis lut_function=(A+!(B)) */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zentimingsequencer.v(54[13] 61[16])
    defparam i360_2_lut.init = 16'hbbbb;
    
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
    wire EARLY_CLK /* synthesis is_clock=1, SET_AS_NETWORK=EARLY_CLK */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(27[7:16])
    wire HI_FREQ_TIMING_CLK /* synthesis is_clock=1, SET_AS_NETWORK=HI_FREQ_TIMING_CLK */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(28[7:25])
    wire GND_net /* synthesis DOUT="TRUE", SLEWRATE="FAST" */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zentimingsequencer.v(5[16:19])
    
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
            .LOCK(LOCK_c)) /* synthesis FREQUENCY_PIN_CLKOS3="300.000000", FREQUENCY_PIN_CLKOS2="200.000000", FREQUENCY_PIN_CLKOS="50.000000", FREQUENCY_PIN_CLKOP="50.000000", FREQUENCY_PIN_CLKI="50.000000", ICP_CURRENT="9", LPF_RESISTOR="8", syn_instantiated=1, LSE_LINE_FILE_ID=3, LSE_LCOL=9, LSE_RCOL=3, LSE_LLINE=31, LSE_RLINE=39 */ ;   // c:/lscc/diamond/3.14/bin/nt64/zen68060firmware/zen68060machmainlogic.v(31[9] 39[3])
    defparam PLLInst_0.CLKI_DIV = 1;
    defparam PLLInst_0.CLKFB_DIV = 1;
    defparam PLLInst_0.CLKOP_DIV = 12;
    defparam PLLInst_0.CLKOS_DIV = 12;
    defparam PLLInst_0.CLKOS2_DIV = 3;
    defparam PLLInst_0.CLKOS3_DIV = 2;
    defparam PLLInst_0.CLKOP_ENABLE = "ENABLED";
    defparam PLLInst_0.CLKOS_ENABLE = "ENABLED";
    defparam PLLInst_0.CLKOS2_ENABLE = "ENABLED";
    defparam PLLInst_0.CLKOS3_ENABLE = "ENABLED";
    defparam PLLInst_0.VCO_BYPASS_A0 = "DISABLED";
    defparam PLLInst_0.VCO_BYPASS_B0 = "DISABLED";
    defparam PLLInst_0.VCO_BYPASS_C0 = "DISABLED";
    defparam PLLInst_0.VCO_BYPASS_D0 = "DISABLED";
    defparam PLLInst_0.CLKOP_CPHASE = 11;
    defparam PLLInst_0.CLKOS_CPHASE = 20;
    defparam PLLInst_0.CLKOS2_CPHASE = 3;
    defparam PLLInst_0.CLKOS3_CPHASE = 2;
    defparam PLLInst_0.CLKOP_FPHASE = 0;
    defparam PLLInst_0.CLKOS_FPHASE = 0;
    defparam PLLInst_0.CLKOS2_FPHASE = 7;
    defparam PLLInst_0.CLKOS3_FPHASE = 4;
    defparam PLLInst_0.FEEDBK_PATH = "CLKOP";
    defparam PLLInst_0.FRACN_ENABLE = "DISABLED";
    defparam PLLInst_0.FRACN_DIV = 0;
    defparam PLLInst_0.CLKOP_TRIM_POL = "RISING";
    defparam PLLInst_0.CLKOP_TRIM_DELAY = 0;
    defparam PLLInst_0.CLKOS_TRIM_POL = "RISING";
    defparam PLLInst_0.CLKOS_TRIM_DELAY = 4;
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
