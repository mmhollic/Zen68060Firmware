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
	wire INT_ROM_WRITE_CS_N;
	wire INT_ROM_READ_CS_N;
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
	wire RAM_LINE_SELECTED;
	wire RAM_SELECTED;
	wire ROM_SELECTED;
	

	
    ZenAddressDecode u_decode(
		.A(A),
		.RAM_ADDR(RAM_CS_ADDR),
		.ROM_ADDR(ROM_CS_ADDR)
	);
	assign RAM_LINE_SELECTED = SIZ0&SIZ1&RAM_CS_ADDR;	// True if it's a line burst read or write
	assign RAM_SELECTED = (!SIZ0|!SIZ1)&RAM_CS_ADDR;
	assign ROM_SELECTED = ROM_CS_ADDR;

	/******************************** Generate RAM CS and RAM TA **********************************/
	// Registers for transfer from EARLY_CLK domain to HIGH_SPEED_CLOCK domain
	reg ramTrigger = 1'b0;
	reg romReadTrigger = 1'b0;
	reg sampledRW = 1'b0;
	reg sampledTS1Rom = 1'b1;
	reg sampledTS12Rom = 1'b1;
	reg sampledTS123RamLine = 1'b1;
	
	reg ramLineTrigger = 1'b0;
	reg prevTS_1_N = 1'b1;
	reg prevTS_2_N = 1'b1;
	reg prevTS_3_N = 1'b1;
	reg prevTS_4_N = 1'b1;
	
	reg INT_CLA = 1'b1;
	reg LINE = 1'b0;

	assign TA_N = RAM_LINE_TA_N&ROM_TA_N&RAM_TA_N;
	assign RAM_CS_N = INT_RAM_LINE_CS_N&INT_RAM_CS_N;
	assign ROM_CS_N = INT_ROM_CS_N;
	assign CLA_N = !(INT_CLA&RAM_LINE_SELECTED);
	
	// EARLY_CLK domain - gets trigger for HIGH_SPEED_CLK driving the shift register, and RW
	always @(posedge EARLY_CLK)
	begin
		// CLA is active just for the first three dwords
		INT_CLA <= (!TS_N|!prevTS_1_N|!prevTS_2_N);
		
		sampledRW <= RW_IN;
		
		// If it's a line, propagate TS_N for all four cycles
		ramTrigger <= !TS_N;
		prevTS_1_N <= TS_N;
		prevTS_2_N <= prevTS_1_N;
		prevTS_3_N <= prevTS_2_N;
		prevTS_4_N <= prevTS_3_N;
		
		// romTrigger is active for two cycles, indicated by TS_N and previous TS_N
		romReadTrigger <= !prevTS_1_N;
		
		// The last segment of TA for Line has to be shorter than the prevTS's
		ramLineTrigger <= !prevTS_3_N;
		
		// This is active during the first three bytes of the LINE, then the tap takes over
		sampledTS1Rom <= (!TS_N|!prevTS_1_N);
		sampledTS12Rom <= (!TS_N|!prevTS_1_N|!prevTS_2_N);
		sampledTS123RamLine <= (!TS_N|!prevTS_1_N|!prevTS_2_N|!prevTS_3_N);		
	end
	
	
	
	// ****************** RAM CS and TA ********************//
	wire [7:0] ramTap;
	ZenDelayLineTA u_ramdelay (
		.CLK400(HI_FREQ_TIMING_CLK),
		.IN(ramTrigger&RAM_SELECTED),
		.TAP(ramTap)
	);
	wire [7:0] ramRotate;
	ZenShiftRotate8 u_ramShift8 (
		.CLK400(HI_FREQ_TIMING_CLK),
		.LOAD(ramTrigger&RAM_SELECTED),
		.TAP(ramRotate)
	);
	assign INT_RAM_CS_N = !(((ramTap[0] & !(sampledRW ? ramTap[6] : ramTap[5]))|(ramTrigger&ramRotate[7]))&RAM_SELECTED);
	assign RAM_TA_N = !((ramTap[0] & !ramTap[7]) & RAM_SELECTED);
	assign RAM_OE_N = RW_IN ? (RAM_LINE_SELECTED? INT_RAM_LINE_CS_N:INT_RAM_CS_N) : 1'b1;
		
	// ****************** RAM LINE CS and TA ********************//
	// Line CS generator
	wire [31:0] LineShift;
	assign INT_RAM_LINE_CS_N = ((sampledRW?!sampledTS123RamLine:(LineShift[31]&(prevTS_1_N|LineShift[6])))|!RAM_LINE_SELECTED);//((sampledRW_IN?!sampledTS123RamLine:(LineShift[31]&prevTS_1_N))|!RAM_LINE_SELECTED);
	
	ZenShiftRotate u_LineShift (
	    .CLK400(HI_FREQ_TIMING_CLK),
		.LOAD(sampledTS123RamLine),
		.TAP(LineShift)
	);	
	
	wire [7:0] ramLineTapTA;
	ZenDelayLineTA u_ramdelayTA (
		.CLK400(HI_FREQ_TIMING_CLK),
		.IN(ramLineTrigger),
		.TAP(ramLineTapTA)
	);
	assign RAM_LINE_TA_N = !(((ramLineTapTA[0] & !ramLineTapTA[6])|sampledTS123RamLine) & RAM_LINE_SELECTED);

	
	// ****************** ROM CS and TA ********************//
	// Preserve the rising edge of tap 15, but advance
	// its falling edge by one 400 MHz clock period.

	wire [7:0] romReadTap;
	ZenDelayLineTA u_romReaddelay (
		.CLK400(HI_FREQ_TIMING_CLK),
		.IN(romReadTrigger & ROM_SELECTED),
		.TAP(romReadTap)
	);
	assign INT_ROM_READ_CS_N =!(sampledTS12Rom & ROM_SELECTED);
	assign INT_ROM_WRITE_CS_N =!(sampledTS1Rom & ROM_SELECTED);
	assign INT_ROM_CS_N = sampledRW?INT_ROM_READ_CS_N:INT_ROM_WRITE_CS_N;
	
	assign ROM_TA_N = prevTS_3_N|!ROM_SELECTED;
	assign ROM_OE_N = sampledRW ? INT_ROM_READ_CS_N : 1'b1;
	assign ROM_BUFFER_OE_N =!((sampledTS1Rom|romReadTap[0]|romReadTap[1]|romReadTap[2]|romReadTap[3]|romReadTap[4]|romReadTap[5])& ROM_SELECTED);
	
endmodule