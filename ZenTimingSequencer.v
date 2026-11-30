module ZenTimingSequencer #(
    parameter STEPS = 10
)(
    input wire HSCLK,
    input wire RST,
    input wire START,

    input wire [STEPS-1:0] CS_PATTERN,
    input wire [STEPS-1:0] OE_PATTERN,
    input wire [STEPS-1:0] TA_PATTERN,

    output wire CS_N,
    output wire OE_N,
    output wire TA_N,
    output reg BUSY = 1'b0
);

    localparam COUNT_WIDTH = $clog2(STEPS + 1);

    reg [COUNT_WIDTH-1:0] remaining = 0;

    reg [STEPS-1:0] cs = {STEPS{1'b1}};
    reg [STEPS-1:0] oe = {STEPS{1'b1}};
    reg [STEPS-1:0] ta = {STEPS{1'b1}};

    assign CS_N = cs[STEPS-1];
    assign OE_N = oe[STEPS-1];
    assign TA_N = ta[STEPS-1];

    always @(posedge HSCLK)
    begin
        if (RST)
        begin
            BUSY <= 1'b0;
            remaining <= 0;

            cs <= {STEPS{1'b1}};
            oe <= {STEPS{1'b1}};
            ta <= {STEPS{1'b1}};
        end
        else if (BUSY)
        begin
            if (remaining == 1)
            begin
                // Sequence completed - return to idle
                BUSY <= 1'b0;
                remaining <= 0;

                cs <= {STEPS{1'b1}};
                oe <= {STEPS{1'b1}};
                ta <= {STEPS{1'b1}};
            end
            else
            begin
                // Advance to the next timing step
                cs <= (cs << 1) | 1'b1;
                oe <= (oe << 1) | 1'b1;
                ta <= (ta << 1) | 1'b1;

                remaining <= remaining - 1'b1;
            end
        end
        else if (START)
        begin
            // Load and start a new sequence
            cs <= CS_PATTERN;
            oe <= OE_PATTERN;
            ta <= TA_PATTERN;

            remaining <= STEPS;
            BUSY <= 1'b1;
        end
    end

endmodule