
`timescale 1ns/1ps

module tb_amtgc_top;

    reg clk, reset, emergency;
    reg ped_request_a, ped_request_b, ped_grant_done;

    wire [2:0] ns_light_a, ew_light_a;
    wire [2:0] ns_light_b, ew_light_b;
    wire ped_grant_a, ped_grant_b;

    time a_green_time, b_green_time;

    localparam RED = 3'b100;
    localparam GREEN = 3'b001;

    amtgc_top #(
        .GREEN_TIME(10),
        .YELLOW_TIME(3),
        .RED_TIME(2),
        .GREEN_WAVE_DELAY(3)
    ) dut (
        .clk(clk),
        .reset(reset),
        .emergency(emergency),
        .ped_request_a(ped_request_a),
        .ped_request_b(ped_request_b),
        .ped_grant_done(ped_grant_done),
        .ns_light_a(ns_light_a),
        .ew_light_a(ew_light_a),
        .ns_light_b(ns_light_b),
        .ew_light_b(ew_light_b),
        .ped_grant_a(ped_grant_a),
        .ped_grant_b(ped_grant_b)
    );

    always #5 clk = ~clk;

    initial begin
        clk = 0;
        reset = 1;
        emergency = 0;
        ped_request_a = 0;
        ped_request_b = 0;
        ped_grant_done = 0;

        $display("=== AMTGC Integrated Test ===");

        #12;
        reset = 0;

        // Test green-wave coordination
        wait (ns_light_a == GREEN);
        a_green_time = $time;
        $display("Junction A NS green at %0t", a_green_time);

        wait (ns_light_b == GREEN);
        b_green_time = $time;
        $display("Junction B NS green at %0t", b_green_time);

        if (b_green_time > a_green_time)
            $display("PASS: Green-wave coordination");
        else
            $display("FAIL: Green-wave coordination");

        // Test emergency override
        @(negedge clk);
        emergency = 1;
        #1;

        if (ns_light_a == RED && ew_light_a == RED &&
            ns_light_b == RED && ew_light_b == RED)
            $display("PASS: Both junctions all-red during emergency");
        else
            $display("FAIL: Emergency override");

        repeat (2) @(negedge clk);
        emergency = 0;

        // Test simultaneous pedestrian requests
        ped_request_a = 1;
        ped_request_b = 1;

        wait (ped_grant_a == 1);
        if (ped_grant_b == 0)
            $display("PASS: First pedestrian grant to A");
        else
            $display("FAIL: First pedestrian grant");

        @(negedge clk);
        ped_grant_done = 1;
        @(negedge clk);
        ped_grant_done = 0;

        wait (ped_grant_b == 1);
        if (ped_grant_a == 0)
            $display("PASS: Next pedestrian grant to B");
        else
            $display("FAIL: Second pedestrian grant");

        @(negedge clk);
        ped_grant_done = 1;
        @(negedge clk);
        ped_grant_done = 0;

        wait (ped_grant_a == 1);
        $display("PASS: Arbiter alternates back to A");

        $display("=== Integrated Test Completed ===");
        $finish;
    end

    initial begin
        #2000;
        $display("FAIL: Test timed out");
        $finish;
    end

endmodule

