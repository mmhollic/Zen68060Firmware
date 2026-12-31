module ZenShiftRotate #(
    parameter STEPS = 32
)(
    input wire CLK400,
    input wire LOAD,
    output wire [STEPS-1:0] TAP
);

    reg [STEPS-1:0] delay = 32'b10000110000001100000011000000111;

    always @(posedge CLK400)
    begin
		if (!LOAD)
			delay <= 32'b10000110000001100000011000000111;
		else
			delay <= {delay[STEPS-2:0], delay[STEPS-1]};
    end

    assign TAP = delay;

endmodule