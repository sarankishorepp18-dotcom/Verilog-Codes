`timescale 1ns/1ps

module traffic_light_controller_tb;

    reg clock;
    wire red, yellow, green;

    // Instantiate the design under test (DUT)
    traffic_light_controller dut (
        .clock(clock),
        .red(red),
        .yellow(yellow),
        .green(green)
    );

    // Clock: 10 ns period
    initial begin
        clock = 0;
        forever #5 clock = ~clock;
    end

    // Simulation control and output display
    initial begin
        $monitor("Time=%0t | clock=%b | red=%b yellow=%b green=%b",
                 $time, clock, red, yellow, green);

        #60;
        $finish;
    end

endmodule 