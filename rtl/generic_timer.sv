`timescale 1ns/1ps
module generic_timer (
    input wire clk,
    input wire reset,
    input wire start,
    input wire [31:0] count_target,
    output reg [31:0] count,
    output reg done
);

    reg active;

    always @(posedge clk or posedge reset) begin
        if (reset) begin
            count  <= 0;
            done   <= 0;
            active <= 0;
        end
        else begin
            done <= 0;

            if (!active) begin
                if (start) begin
                    if (count_target == 0) begin
                        count  <= 0;
                        done   <= 1;
                        active <= 0;
                    end
                    else begin
                        count  <= 0;
                        active <= 1;
                    end
                end
            end
            else begin
                if (count == count_target - 1'b1) begin
                    count  <= count_target;
                    done   <= 1;
                    active <= 0;
                end
                else begin
                    count <= count + 1'b1;
                end
            end
        end
    end

endmodule

