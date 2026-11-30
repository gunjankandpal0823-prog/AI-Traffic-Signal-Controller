
`timescale 1ns/1ps

module green_wave_controller #(
    parameter DELAY_CYCLES = 3
)(
    input  wire clk,
    input  wire reset,
    input  wire ns_green_a,
    output reg  start_ns_b
);

    reg [31:0] delay_count;
    reg waiting;

    always @(posedge clk or posedge reset) begin
        if (reset) begin
            delay_count <= 0;
            waiting     <= 0;
            start_ns_b  <= 0;
        end else begin
            if (!ns_green_a) begin
                delay_count <= 0;
                waiting     <= 0;
                start_ns_b  <= 0;
            end else if (!waiting && !start_ns_b) begin
                if (DELAY_CYCLES == 0) begin
                    start_ns_b <= 1;
                end else begin
                    waiting     <= 1;
                    delay_count <= 0;
                end
            end else if (waiting) begin
                if (delay_count >= DELAY_CYCLES - 1) begin
                    start_ns_b <= 1;
                    waiting    <= 0;
                end else begin
                    delay_count <= delay_count + 1;
                end
            end
        end
    end

endmodule
