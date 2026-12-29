module ZenDelayLineTA #(
    parameter STEPS = 8
)(
    input wire CLK400,
    input wire IN,
    output wire [STEPS-1:0] TAP
);

    reg [STEPS-1:0] delay = 0;

    always @(posedge CLK400)
    begin
        delay <= {delay[STEPS-2:0], IN};
    end

    assign TAP = delay;

endmodule