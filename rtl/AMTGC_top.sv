
module amtgc_top #(
    parameter GREEN_TIME  = 10,
    parameter YELLOW_TIME = 3,
    parameter RED_TIME    = 2
)(
    input wire clk,
    input wire reset,
    input wire emergency,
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
        .clk(clk),
        .reset(reset),
        .emergency(emergency),
        .ns_light(ns_light_a),
        .ew_light(ew_light_a)
    );

    junction_controller #(
        .GREEN_TIME(GREEN_TIME),
        .YELLOW_TIME(YELLOW_TIME),
        .RED_TIME(RED_TIME)
    ) junction_b (
        .clk(clk),
        .reset(reset),
        .emergency(emergency),
        .ns_light(ns_light_b),
        .ew_light(ew_light_b)
    );

    ped_arbiter pedestrian_arbiter (
        .clk(clk),
        .reset(reset),
        .request_a(ped_request_a),
        .request_b(ped_request_b),
        .grant_done(ped_grant_done),
        .grant_a(ped_grant_a),
        .grant_b(ped_grant_b)
    );

endmodule
