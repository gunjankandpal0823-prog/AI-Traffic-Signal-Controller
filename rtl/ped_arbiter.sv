
`timescale 1ns/1ps

module ped_arbiter (
    input  wire clk,
    input  wire reset,

    input  wire request_a,
    input  wire request_b,

    input  wire grant_done,

    output reg grant_a,
    output reg grant_b
);

    // 0 = prefer Junction A
    // 1 = prefer Junction B
    reg last_granted;

    always @(posedge clk or posedge reset) begin
        if (reset) begin
            grant_a      <= 1'b0;
            grant_b      <= 1'b0;
            last_granted <= 1'b1;
        end else begin

            if (grant_done) begin
                grant_a <= 1'b0;
                grant_b <= 1'b0;
            end

            if (!grant_a && !grant_b) begin

                if (request_a && request_b) begin
                    if (last_granted == 1'b0) begin
                        grant_b      <= 1'b1;
                        last_granted <= 1'b1;
                    end else begin
                        grant_a      <= 1'b1;
                        last_granted <= 1'b0;
                    end
                end else if (request_a) begin
                    grant_a      <= 1'b1;
                    last_granted <= 1'b0;
                end else if (request_b) begin
                    grant_b      <= 1'b1;
                    last_granted <= 1'b1;
                end

            end
        end
    end

endmodule

