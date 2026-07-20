`timescale 1ns/1ps

module frequency_scaling_tb;

reg clk;
reg rst;
wire clk_out;

frequency_scaling uut (
    .clk(clk),
    .rst(rst),
    .clk_out(clk_out)
);

always #5 clk = ~clk;   // 100 MHz clock (10 ns period)

initial begin
    clk = 0;
    rst = 1;
    #20 rst = 0;

    #500;
    $stop;
end

endmodule