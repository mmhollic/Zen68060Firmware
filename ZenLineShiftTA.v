module ZenLineShiftTA #(
    parameter STEPS = 16,
	parameter [STEPS-1:0] PRESET = 16'b0000000000000001
)(
    input wire CLK400,
	input wire START,
    output wire [STEPS-1:0] TAP
);

    reg [STEPS-1:0] delay = PRESET;
	reg [4:0] count = 5'b10000;
	reg mode = 1'b0;

    always @(posedge CLK400)
    begin
		if (START&!mode)
		begin
			delay <= PRESET;
			count <= 5'b10000;
			mode <= 1;
		end
		
        if (mode)
		begin
			delay <= {delay[STEPS-2:0], 1'b1};
			count <=count -1;
		end
		
		if (count == 0)
			mode <= 0;
			
    end

    assign TAP = delay;

endmodule