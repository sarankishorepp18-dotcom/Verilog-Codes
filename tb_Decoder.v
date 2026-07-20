`timescale 1ns/1ps

module tb_Decoder;

    // Testbench signals
    reg [2:0] Input;
    wire [7:0] Output;

    // Instantiate the Unit Under Test (UUT)
    Decoder uut (
        .Input(Input),
        .Output(Output)
    );

    // Apply test inputs
    initial begin

        Input = 3'b000; #100;
        Input = 3'b001; #100;
        Input = 3'b010; #100;
        Input = 3'b011; #100;
        Input = 3'b100; #100;
        Input = 3'b101; #100;
        Input = 3'b110; #100;
        Input = 3'b111; #100;

        $stop;

    end

endmodule