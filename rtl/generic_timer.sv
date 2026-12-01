
`timescale 1ns/1ps

module generic_timer #(
    parameter integer COUNTER_WIDTH = 32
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
            count  <= 0;
            done   <= 0;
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
