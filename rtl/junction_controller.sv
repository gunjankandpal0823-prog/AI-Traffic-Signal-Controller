
`timescale 1ns/1ps

module junction_controller #(
    parameter GREEN_TIME  = 10,
    parameter YELLOW_TIME = 3,
    parameter RED_TIME    = 2
)(
    input wire clk,
    input wire reset,
    input wire emergency,
    output reg [2:0] ns_light,
    output reg [2:0] ew_light
);

    // Traffic light encoding
    localparam RED    = 3'b100;
    localparam YELLOW = 3'b010;
    localparam GREEN  = 3'b001;

    // FSM states
    localparam NS_GREEN      = 3'd0;
    localparam NS_YELLOW     = 3'd1;
    localparam ALL_RED_TO_EW = 3'd2;
    localparam EW_GREEN      = 3'd3;
    localparam EW_YELLOW     = 3'd4;
    localparam ALL_RED_TO_NS = 3'd5;

    reg [2:0] state;
    reg [31:0] timer_count;
    reg [31:0] phase_length;

    // Determine light outputs and phase duration
    always @(*) begin
        ns_light = RED;
        ew_light = RED;
        phase_length = RED_TIME;

        case (state)
            NS_GREEN: begin
                ns_light = GREEN;
                phase_length = GREEN_TIME;
            end

            NS_YELLOW: begin
                ns_light = YELLOW;
                phase_length = YELLOW_TIME;
            end

            ALL_RED_TO_EW: begin
                ns_light = RED;
                ew_light = RED;
                phase_length = RED_TIME;
            end

            EW_GREEN: begin
                ew_light = GREEN;
                phase_length = GREEN_TIME;
            end

            EW_YELLOW: begin
                ew_light = YELLOW;
                phase_length = YELLOW_TIME;
            end

            ALL_RED_TO_NS: begin
                ns_light = RED;
                ew_light = RED;
                phase_length = RED_TIME;
            end

            default: begin
                ns_light = RED;
                ew_light = RED;
                phase_length = RED_TIME;
            end
        endcase
    end

    // Sequential FSM
    always @(posedge clk or posedge reset) begin
        if (reset) begin
            state       <= ALL_RED_TO_NS;
            timer_count <= 0;
        end else begin
            if (timer_count >= phase_length - 1) begin
                timer_count <= 0;

                case (state)
                    NS_GREEN:
                        state <= NS_YELLOW;

                    NS_YELLOW:
                        state <= ALL_RED_TO_EW;

                    ALL_RED_TO_EW:
                        state <= EW_GREEN;

                    EW_GREEN:
                        state <= EW_YELLOW;

                    EW_YELLOW:
                        state <= ALL_RED_TO_NS;

                    ALL_RED_TO_NS:
                        state <= NS_GREEN;

                    default:
                        state <= ALL_RED_TO_NS;
                endcase
            end else begin
                timer_count <= timer_count + 1;
            end
        end
    end

endmodule
