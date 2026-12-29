module ZenLineShift #(
    parameter STEPS = 32,			   
	parameter [STEPS-1:0] PRESET = 32'b00001100000011000000110000001111,
	parameter [STEPS-1:0] COUNT_PRESET = 32'b10000000000000000000000000000001
)(
    input wire CLK400,
	input wire START,
    output wire [STEPS-1:0] TAP
);

    reg [STEPS-1:0] delay = PRESET;
	reg [STEPS-1:0] count = COUNT_PRESET;    
	always @(posedge CLK400)
    begin		
        if (!count[31])
		begin
			delay <= {delay[STEPS-2:0], 1'b1};
			count <= {count[STEPS-2:0], 1'b1};
		end
				
    end
	always @(negedge CLK400)
	begin
		if (START&count[31])
		begin
			delay <= PRESET;	
			count <= {COUNT_PRESET[STEPS-2:0], 1'b1};
		end
	end

    assign TAP = delay;

endmodule