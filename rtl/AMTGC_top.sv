
`timescale 1ns/1ps

module junction_controller #(
    parameter GREEN_TIME  = 10,
    parameter YELLOW_TIME = 3,
    parameter RED_TIME    = 2
)(
    input wire clk,
    input wire reset,
    output reg [2:0] ns_light,
    output reg [2:0] ew_light
);

    localparam RED    = 3'b100;
    localparam YELLOW = 3'b010;
    localparam GREEN  = 3'b001;

    localparam NS_GREEN      = 3'd0;
    localparam NS_YELLOW     = 3'd1;
    localparam ALL_RED_TO_EW = 3'd2;
    localparam EW_GREEN      = 3'd3;
    localparam EW_YELLOW     = 3'd4;
    localparam ALL_RED_TO_NS = 3'd5;

    reg [2:0] state;
    reg [31:0] timer_count;
    reg [31:0] phase_length;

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
                phase_length = RED_TIME;
            end
            default: begin
                ns_light = RED;
                ew_light = RED;
                phase_length = RED_TIME;
            end
        endcase
    end

    always @(posedge clk or posedge reset) begin
        if (reset) begin
            state <= ALL_RED_TO_NS;
            timer_count <= 0;
        end else begin
            if (timer_count >= phase_length - 1) begin
                timer_count <= 0;
                case (state)
                    NS_GREEN:      state <= NS_YELLOW;
                    NS_YELLOW:     state <= ALL_RED_TO_EW;
                    ALL_RED_TO_EW: state <= EW_GREEN;
                    EW_GREEN:      state <= EW_YELLOW;
                    EW_YELLOW:     state <= ALL_RED_TO_NS;
                    ALL_RED_TO_NS: state <= NS_GREEN;
                    default:       state <= ALL_RED_TO_NS;
                endcase
            end else begin
                timer_count <= timer_count + 1;
            end
        end
    end
endmodule

module ped_arbiter (
    input wire clk,
    input wire reset,
    input wire request_a,
    input wire request_b,
    input wire grant_done,
    output reg grant_a,
    output reg grant_b
);
    reg last_granted;

    always @(posedge clk or posedge reset) begin
        if (reset) begin
            grant_a <= 0;
            grant_b <= 0;
            last_granted <= 1;
        end else begin
            if (grant_done) begin
                grant_a <= 0;
                grant_b <= 0;
            end

            if ((!grant_a && !grant_b) || grant_done) begin
                if (request_a && request_b) begin
                    if (last_granted == 0) begin
                        grant_b <= 1;
                        grant_a <= 0;
                        last_granted <= 1;
                    end else begin
                        grant_a <= 1;
                        grant_b <= 0;
                        last_granted <= 0;
                    end
                end else if (request_a) begin
                    grant_a <= 1;
                    grant_b <= 0;
                    last_granted <= 0;
                end else if (request_b) begin
                    grant_a <= 0;
                    grant_b <= 1;
                    last_granted <= 1;
                end else begin
                    grant_a <= 0;
                    grant_b <= 0;
                end
            end
        end
    end
endmodule

module amtgc_top #(
    parameter GREEN_TIME  = 10,
    parameter YELLOW_TIME = 3,
    parameter RED_TIME    = 2
)(
    input wire clk,
    input wire reset,
    input wire ped_request_a,
    input wire ped_request_b,
    input wire ped_grant_done,
    output wire [2:0] ns_light_a,
    output wire [2:0] ew_light_a,
    output wire [2:0] ns_light_b,
    output wire [2:0] ew_light_b,
    output wire ped_grant_a,
    output wire ped_grant_b
);
    junction_controller #(
        .GREEN_TIME(GREEN_TIME),
        .YELLOW_TIME(YELLOW_TIME),
        .RED_TIME(RED_TIME)
    ) junction_a (
        .clk(clk), .reset(reset),
        .ns_light(ns_light_a), .ew_light(ew_light_a)
    );

    junction_controller #(
        .GREEN_TIME(GREEN_TIME),
        .YELLOW_TIME(YELLOW_TIME),
        .RED_TIME(RED_TIME)
    ) junction_b (
        .clk(clk), .reset(reset),
        .ns_light(ns_light_b), .ew_light(ew_light_b)
    );

    ped_arbiter pedestrian_arbiter (
        .clk(clk), .reset(reset),
        .request_a(ped_request_a),
        .request_b(ped_request_b),
        .grant_done(ped_grant_done),
        .grant_a(ped_grant_a),
        .grant_b(ped_grant_b)
    );
endmodule

