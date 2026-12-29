module ZenMainLogic(
	output wire LOCK,
	input wire RST,
	input wire [31:23] A,
	input wire CLK,
	input wire TS_N,
	input wire RW_IN,
	input wire SIZ0,
	input wire SIZ1,
	output wire RW_OUT /* synthesis DOUT="TRUE" SLEWRATE="FAST" */,
	output wire TA_N /* synthesis DOUT="TRUE" SLEWRATE="FAST" */,
	output wire CLA_N /* synthesis DOUT="TRUE" SLEWRATE="FAST" */,
	output wire RAM_CS_N /* synthesis DOUT="TRUE" SLEWRATE="FAST" */,
	output wire RAM_OE_N /* synthesis DOUT="TRUE" SLEWRATE="FAST" */,
	output wire ROM_CS_N /* synthesis DOUT="TRUE" SLEWRATE="FAST" */,
	output wire ROM_OE_N /* synthesis DOUT="TRUE" SLEWRATE="FAST" */,
	output wire ROM_BUFFER_OE_N /* synthesis DOUT="TRUE" SLEWRATE="FAST" */
	
);
	assign RW_OUT = RW_IN;
	
	wire INT_RAM_CS_N;
	wire INT_ROM_CS_N;
	wire INT_RAM_LINE_CS_N;
	
	
	/******************************** Get clock signals **********************************/
	wire CLKOP;
	wire EARLY_CLK;
	wire HI_FREQ_TIMING_CLK;
	wire HI_FREQ_ROM_TIMING_CLK;

	ZenPLL u_ZenPLL(
		.CLKI(CLK), 
		.RST(RST),
		.CLKOP(CLKOP),
		.CLKOS(EARLY_CLK),
		.CLKOS2(HI_FREQ_ROM_TIMING_CLK),
		.CLKOS3(HI_FREQ_TIMING_CLK),
		.LOCK(LOCK)
	);

	
	
	/******************************** Memory decoding **********************************/		
	wire RAM_CS_ADDR;
	wire ROM_CS_ADDR;
	wire RAM_TA_N;
	wire RAM_LINE_TA_N;
	wire ROM_TA_N;
	wire LINEwire;
	
	assign TA_N = RAM_LINE_TA_N&ROM_TA_N&RAM_TA_N;
	assign RAM_CS_N = INT_RAM_LINE_CS_N&INT_RAM_CS_N;
	assign ROM_CS_N = INT_ROM_CS_N;
	assign CLA_N = !INT_CLA;
	
    ZenAddressDecode u_decode(
		.A(A),
		.RAM_ADDR(RAM_CS_ADDR),
		.ROM_ADDR(ROM_CS_ADDR)
	);


	/******************************** Generate RAM CS and RAM TA **********************************/
	// Registers for transfer from EARLY_CLK domain to HIGH_SPEED_CLOCK domain
	reg ramTrigger = 1'b0;
	reg romTrigger = 1'b0;
	reg sampledRW = 1'b0;
	reg sampledTS_N = 1'b1;
	reg sampledRAM_CS_ADDR = 1'b0;
	reg sampledROM_CS_ADDR = 1'b0;
	reg sampledTS123 = 1'b1;
	
	reg ramLineTrigger = 1'b0;
	reg prevTS_1_N = 1'b1;
	reg prevTS_2_N = 1'b1;
	reg prevTS_3_N = 1'b1;
	reg prevTS_4_N = 1'b1;
	
	reg INT_CLA = 1'b1;
	reg LINE = 1'b0;
	
	assign LINEwire = SIZ0&SIZ1;	// True if it's a line burst read or write
	
	// EARLY_CLK domain - gets trigger for HIGH_SPEED_CLK driving the shift register, and RW
	always @(posedge EARLY_CLK)
	begin
		LINE <= LINEwire;
		sampledRW <= RW_IN;
		ramTrigger <= !TS_N;
		sampledTS_N <= TS_N;
		// CLA is active just for the first three dwords
		INT_CLA <= (!TS_N|!prevTS_1_N|!prevTS_2_N)&LINEwire;
		
		// romTrigger is active for two cycles, indicated by TS_N and previous TS_N
		romTrigger <= (!TS_N)|(!sampledTS_N);
		sampledRAM_CS_ADDR = RAM_CS_ADDR;
		sampledROM_CS_ADDR = ROM_CS_ADDR;

		// If it's a line, propagate TS_N for all four cycles
		prevTS_1_N <= TS_N|!LINEwire;
		prevTS_2_N <= prevTS_1_N;
		prevTS_3_N <= prevTS_2_N;
		prevTS_4_N <= prevTS_3_N;
		
		// The last segment of TA for Line has to be shorter than the prevTS's
		ramLineTrigger <= !prevTS_3_N;
		// This is active during the first three bytes of the LINE, then the tap takes over
		sampledTS123 <= !TS_N|!prevTS_1_N|!prevTS_2_N|!prevTS_3_N;		
	end
	
	
	wire [7:0] ramTap;
	ZenDelayLineTA u_ramdelay (
		.CLK400(HI_FREQ_TIMING_CLK),
		.IN(ramTrigger&sampledRAM_CS_ADDR&!LINEwire),
		.TAP(ramTap)
	);
	
	wire [15:0] romTap;
	ZenDelayLine u_romdelay (
		.CLK400(HI_FREQ_TIMING_CLK),
		.IN(romTrigger & sampledROM_CS_ADDR),
		.TAP(romTap)
	);
	
	wire [7:0] ramLineTapTA;
	ZenDelayLineTA u_ramdelayTA (
		.CLK400(HI_FREQ_TIMING_CLK),
		.IN(ramLineTrigger & sampledRAM_CS_ADDR),
		.TAP(ramLineTapTA)
	);
	
	// Preserve the rising edge of tap 15, but advance
	// its falling edge by one 400 MHz clock period.
	reg romEnd = 1'b0;
	always @(posedge HI_FREQ_TIMING_CLK)
	begin
		romEnd <= romTap[13] & romTap[14];
	end
	
	// Line CS generator
	wire [7:0] LineShift;
	assign INT_RAM_LINE_CS_N = ((sampledRW?!sampledTS123:LineShift[7])|!RAM_CS_ADDR|!LINEwire);
	ZenShiftRotate u_LineShift (
	    .CLK400(HI_FREQ_TIMING_CLK),
		.RUN(sampledTS123),
		.TAP(LineShift)
	);

	// TA connections
	assign RAM_LINE_TA_N = !(((ramLineTapTA[0] & !ramLineTapTA[7])|sampledTS123) & (RAM_CS_ADDR&LINEwire));
	assign RAM_TA_N = !((ramTap[1] & !ramTap[7]) & (RAM_CS_ADDR&!LINEwire));
	assign ROM_TA_N = !((romTap[11] & !romTap[15]) & ROM_CS_ADDR);
	
	// OE connections
	assign RAM_OE_N = sampledRW ? (LINEwire? INT_RAM_LINE_CS_N:INT_RAM_CS_N) : 1'b1;
	assign ROM_OE_N = sampledRW ? INT_ROM_CS_N : 1'b1;
	assign ROM_BUFFER_OE_N = INT_ROM_CS_N;

	//CS connections
	assign INT_RAM_CS_N = !(ramTap[0] & !(sampledRW ? ramTap[7] : ramTap[6]));
	assign INT_ROM_CS_N =!((romTap[0] & !romEnd) |	(!sampledTS_N & ROM_CS_ADDR));

	
endmodule