module ZenShiftRotate #(
    parameter STEPS = 8
)(
    input wire CLK400,
    input wire RUN,
    output wire [STEPS-1:0] TAP
);

    reg [STEPS-1:0] delay = 8'b11000000;

    always @(posedge CLK400)
    begin
		if(RUN)
			delay <= {delay[STEPS-2:0], delay[STEPS-1]};
    end

    assign TAP = delay;

endmodule