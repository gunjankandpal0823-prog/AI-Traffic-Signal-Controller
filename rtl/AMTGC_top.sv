
`timescale 1ns/1ps

module generic_timer #(
    parameter COUNTER_WIDTH = 32
)(
    input wire clk,
    input wire reset,
    input wire start,
    input wire [COUNTER_WIDTH-1:0] count_target,
    output reg [COUNTER_WIDTH-1:0] count,
    output reg done
);
    reg active;

    always @(posedge clk or posedge reset) begin
        if (reset) begin
            count <= 0;
            done <= 0;
            active <= 0;
        end else begin
            done <= 0;
            if (!active && start) begin
                count <= 0;
                if (count_target == 0) begin
                    done <= 1;
                    active <= 0;
                end else begin
                    active <= 1;
                end
            end else if (active) begin
                if (count >= count_target - 1'b1) begin
                    count <= count_target;
                    done <= 1;
                    active <= 0;
                end else begin
                    count <= count + 1'b1;
                end
            end
        end
    end
endmodule

module junction_controller #(
    parameter GREEN_TIME = 10,
    parameter YELLOW_TIME = 3,
    parameter RED_TIME = 2
)(
    input wire clk,
    input wire reset,
    input wire emergency,
    input wire enable,
    output reg [2:0] ns_light,
    output reg [2:0] ew_light
);
    localparam RED = 3'b100;
    localparam YELLOW = 3'b010;
    localparam GREEN = 3'b001;

    localparam NS_GREEN = 0, NS_YELLOW = 1,
               ALL_RED_TO_EW = 2, EW_GREEN = 3,
               EW_YELLOW = 4, ALL_RED_TO_NS = 5;

    reg [2:0] state;
    reg [31:0] timer_count;
    reg [31:0] phase_length;
    reg enable_d;

    always @(*) begin
        ns_light = RED;
        ew_light = RED;
        phase_length = RED_TIME;
        if (!emergency && enable) begin
            case (state)
                NS_GREEN: begin ns_light = GREEN; phase_length = GREEN_TIME; end
                NS_YELLOW: begin ns_light = YELLOW; phase_length = YELLOW_TIME; end
                ALL_RED_TO_EW: phase_length = RED_TIME;
                EW_GREEN: begin ew_light = GREEN; phase_length = GREEN_TIME; end
                EW_YELLOW: begin ew_light = YELLOW; phase_length = YELLOW_TIME; end
                ALL_RED_TO_NS: phase_length = RED_TIME;
                default: phase_length = RED_TIME;
            endcase
        end
    end

    always @(posedge clk or posedge reset) begin
        if (reset) begin
            state <= ALL_RED_TO_NS;
            timer_count <= 0;
            enable_d <= 0;
        end else begin
            enable_d <= enable;
            if (emergency || !enable) begin
                state <= ALL_RED_TO_NS;
                timer_count <= 0;
            end else if (!enable_d) begin
                state <= NS_GREEN;
                timer_count <= 0;
            end else if (timer_count >= phase_length - 1) begin
                timer_count <= 0;
                case (state)
                    NS_GREEN: state <= NS_YELLOW;
                    NS_YELLOW: state <= ALL_RED_TO_EW;
                    ALL_RED_TO_EW: state <= EW_GREEN;
                    EW_GREEN: state <= EW_YELLOW;
                    EW_YELLOW: state <= ALL_RED_TO_NS;
                    ALL_RED_TO_NS: state <= NS_GREEN;
                    default: state <= ALL_RED_TO_NS;
                endcase
            end else timer_count <= timer_count + 1;
        end
    end
endmodule

module ped_arbiter (
    input wire clk, reset,
    input wire request_a, request_b,
    input wire grant_done,
    output reg grant_a, grant_b
);
    reg last_granted;

    always @(posedge clk or posedge reset) begin
        if (reset) begin
            grant_a <= 0;
            grant_b <= 0;
            last_granted <= 1;
        end else if (grant_done) begin
            grant_a <= 0;
            grant_b <= 0;
        end else if (!grant_a && !grant_b) begin
            if (request_a && request_b) begin
                if (!last_granted) begin
                    grant_b <= 1;
                    last_granted <= 1;
                end else begin
                    grant_a <= 1;
                    last_granted <= 0;
                end
            end else if (request_a) begin
                grant_a <= 1;
                last_granted <= 0;
            end else if (request_b) begin
                grant_b <= 1;
                last_granted <= 1;
            end
        end
    end
endmodule

module green_wave_controller #(
    parameter DELAY_CYCLES = 3
)(
    input wire clk, reset, ns_green_a,
    output reg start_ns_b
);
    reg [31:0] delay_count;
    reg waiting;

    always @(posedge clk or posedge reset) begin
        if (reset) begin
            delay_count <= 0;
            waiting <= 0;
            start_ns_b <= 0;
        end else if (!start_ns_b) begin
            if (!ns_green_a) begin
                delay_count <= 0;
                waiting <= 0;
            end else if (DELAY_CYCLES == 0) begin
                start_ns_b <= 1;
            end else if (!waiting) begin
                waiting <= 1;
                delay_count <= 0;
            end else if (delay_count >= DELAY_CYCLES - 1) begin
                start_ns_b <= 1;
                waiting <= 0;
            end else delay_count <= delay_count + 1;
        end
    end
endmodule

module amtgc_top #(
    parameter GREEN_TIME = 10,
    parameter YELLOW_TIME = 3,
    parameter RED_TIME = 2,
    parameter GREEN_WAVE_DELAY = 3
)(
    input wire clk, reset, emergency,
    input wire ped_request_a, ped_request_b, ped_grant_done,
    output wire [2:0] ns_light_a, ew_light_a, ns_light_b, ew_light_b,
    output wire ped_grant_a, ped_grant_b
);
    wire start_ns_b;

    junction_controller #(.GREEN_TIME(GREEN_TIME),
        .YELLOW_TIME(YELLOW_TIME), .RED_TIME(RED_TIME)) junction_a (
        .clk(clk), .reset(reset), .emergency(emergency), .enable(1'b1),
        .ns_light(ns_light_a), .ew_light(ew_light_a)
    );

    green_wave_controller #(.DELAY_CYCLES(GREEN_WAVE_DELAY)) wave_coordinator (
        .clk(clk), .reset(reset),
        .ns_green_a(ns_light_a == 3'b001 && !emergency),
        .start_ns_b(start_ns_b)
    );

    junction_controller #(.GREEN_TIME(GREEN_TIME),
        .YELLOW_TIME(YELLOW_TIME), .RED_TIME(RED_TIME)) junction_b (
        .clk(clk), .reset(reset), .emergency(emergency), .enable(start_ns_b),
        .ns_light(ns_light_b), .ew_light(ew_light_b)
    );

    ped_arbiter pedestrian_arbiter (
        .clk(clk), .reset(reset),
        .request_a(ped_request_a), .request_b(ped_request_b),
        .grant_done(ped_grant_done),
        .grant_a(ped_grant_a), .grant_b(ped_grant_b)
    );
endmodule
