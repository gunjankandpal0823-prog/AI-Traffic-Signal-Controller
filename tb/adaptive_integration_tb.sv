
`timescale 1ns/1ps

module adaptive_integration_tb;

    reg clk = 0;
    reg reset = 1;
    reg emergency = 0;

    reg [2:0] traffic_density_a = 0;
    reg [2:0] traffic_density_b = 0;

    reg ped_request_a = 0;
    reg ped_request_b = 0;
    reg ped_grant_done = 0;

    wire [2:0] ns_light_a, ew_light_a;
    wire [2:0] ns_light_b, ew_light_b;
    wire ped_grant_a, ped_grant_b;

    integer errors = 0;
    integer a_start, b_start;
    integer a_duration, b_duration;
    integer expected_a, expected_b;

    amtgc_top #(
        .MIN_GREEN_TIME(5),
        .MAX_GREEN_TIME(15),
        .GREEN_EXTENSION(2),
        .YELLOW_TIME(3),
        .RED_TIME(2),
        .GREEN_WAVE_DELAY(3)
    ) dut (
        .clk(clk),
        .reset(reset),
        .emergency(emergency),
        .traffic_density_a(traffic_density_a),
        .traffic_density_b(traffic_density_b),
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

    function integer expected_green;
        input integer density;
        integer value;
        begin
            value = 5 + density * 2;
            if (value > 15)
                value = 15;
            expected_green = value;
        end
    endfunction

    task measure_a;
        output integer start_cycle;
        output integer duration;
        integer cycles;
        begin
            wait (ns_light_a == 3'b001);
            start_cycle = $time / 10;
            cycles = 0;

            while (ns_light_a == 3'b001) begin
                @(negedge clk);
                if (ns_light_a == 3'b001)
                    cycles = cycles + 1;
            end

            duration = cycles;
        end
    endtask

    task measure_b;
        output integer start_cycle;
        output integer duration;
        integer cycles;
        begin
            wait (ns_light_b == 3'b001);
            start_cycle = $time / 10;
            cycles = 0;

            while (ns_light_b == 3'b001) begin
                @(negedge clk);
                if (ns_light_b == 3'b001)
                    cycles = cycles + 1;
            end

            duration = cycles;
        end
    endtask

    task run_density_case;
        input integer density_a;
        input integer density_b;
        begin
            // Reset the prototype between combinations.
            @(negedge clk);
            reset = 1;
            emergency = 0;
            ped_request_a = 0;
            ped_request_b = 0;
            ped_grant_done = 0;
            traffic_density_a = density_a;
            traffic_density_b = density_b;

            repeat (2) @(negedge clk);
            reset = 0;

            fork
                measure_a(a_start, a_duration);
                measure_b(b_start, b_duration);
            join

            expected_a = expected_green(density_a);
            expected_b = expected_green(density_b);

            $display(
                "Density A=%0d B=%0d | A green=%0d expected=%0d | B green=%0d expected=%0d",
                density_a, density_b,
                a_duration, expected_a,
                b_duration, expected_b
            );

            if (a_duration != expected_a) begin
                $display("FAIL: Junction A adaptive duration");
                errors = errors + 1;
            end else begin
                $display("PASS: Junction A adaptive duration");
            end

            if (b_duration != expected_b) begin
                $display("FAIL: Junction B adaptive duration");
                errors = errors + 1;
            end else begin
                $display("PASS: Junction B adaptive duration");
            end

            if (a_duration < 5 || a_duration > 15 ||
                b_duration < 5 || b_duration > 15) begin
                $display("FAIL: Green safety limit");
                errors = errors + 1;
            end

            $display(
                "Green-wave start difference = %0d cycles",
                b_start - a_start
            );

            if ((b_start - a_start) == 3)
                $display("PASS: Green-wave delay");
            else begin
                $display("FAIL: Green-wave delay");
                errors = errors + 1;
            end
        end
    endtask

    initial begin
        $display("=== Adaptive AMTGC Integration Test ===");

        // Five different density combinations.
        run_density_case(0, 0);
        run_density_case(1, 7);
        run_density_case(3, 5);
        run_density_case(7, 0);
        run_density_case(7, 7);

        // Check emergency all-red.
        @(negedge clk);
        emergency = 1;
        repeat (2) @(negedge clk);

        if (ns_light_a == 3'b100 &&
            ew_light_a == 3'b100 &&
            ns_light_b == 3'b100 &&
            ew_light_b == 3'b100) begin
            $display("PASS: Both junctions all-red during emergency");
        end else begin
            $display("FAIL: Emergency all-red");
            errors = errors + 1;
        end

        emergency = 0;

        // Check that simultaneous pedestrian requests are
        // served alternately after each grant completes.
        ped_request_a = 1;
        ped_request_b = 1;

        wait (ped_grant_a == 1);
        $display("PASS: First pedestrian grant to A");

        @(negedge clk);
        ped_grant_done = 1;
        @(negedge clk);
        ped_grant_done = 0;

        wait (ped_grant_b == 1);
        $display("PASS: Next pedestrian grant to B");

        @(negedge clk);
        ped_grant_done = 1;
        @(negedge clk);
        ped_grant_done = 0;

        wait (ped_grant_a == 1);
        $display("PASS: Arbiter alternates back to A");

        ped_request_a = 0;
        ped_request_b = 0;

        if (errors == 0)
            $display("=== ALL ADAPTIVE INTEGRATION TESTS PASSED ===");
        else
            $fatal(1, "Integration test failures: %0d", errors);

        $finish;
    end

    initial begin
        #100000;
        $fatal(1, "FAIL: Simulation timeout");
    end

endmodule
