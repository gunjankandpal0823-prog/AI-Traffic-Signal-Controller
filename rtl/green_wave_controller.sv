
`timescale 1ns/1ps

module green_wave_controller #(
    parameter integer DELAY_CYCLES = 3
)(
    input  wire clk,
    input  wire reset,
    input  wire ns_green_a,
    output reg  start_ns_b
);

    reg previous_ns_green;
    reg waiting;
    reg [31:0] delay_count;

    always @(posedge clk or posedge reset) begin
        if (reset) begin
            previous_ns_green <= 1'b0;
            waiting           <= 1'b0;
            delay_count       <= 0;
            start_ns_b        <= 1'b0;
        end else begin
            start_ns_b <= 1'b0;

            if (!ns_green_a) begin
                previous_ns_green <= 1'b0;

                if (waiting) begin
                    waiting     <= 1'b0;
                    delay_count <= 0;
                end
            end else begin
                previous_ns_green <= 1'b1;

                if (!previous_ns_green && !waiting) begin
                    if (DELAY_CYCLES <= 0) begin
                        start_ns_b <= 1'b1;
                    end else begin
                        waiting     <= 1'b1;
                        delay_count <= 0;
                    end
                end else if (waiting) begin
                    if (delay_count >= DELAY_CYCLES - 1) begin
                        start_ns_b  <= 1'b1;
                        waiting     <= 1'b0;
                        delay_count <= 0;
                    end else begin
                        delay_count <= delay_count + 1'b1;
                    end
                end
            end
        end
    end

endmodule

