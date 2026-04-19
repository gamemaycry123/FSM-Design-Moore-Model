// Code your testbench here
// or browse Examples
`timescale 1ns/1ps

module moore_fsm_tb;

    reg clk;
    reg reset;
    reg x;
    wire y;

    // Instantiate the FSM
    moore_fsm uut (
        .clk(clk),
        .reset(reset),
        .x(x),
        .y(y)
    );

    // Clock generation (10ns period)
    always #5 clk = ~clk;

    initial begin
        // Initialize signals
        clk = 0;
        reset = 1;
        x = 0;

        // Apply reset
        #10;
        reset = 0;

        // Test sequence: 1 0 1 → should detect
        #10 x = 1;
        #10 x = 0;
        #10 x = 1;

        // Additional patterns
        #10 x = 1;
        #10 x = 0;
        #10 x = 1;  // detect again

        #10 x = 0;
        #10 x = 0;
        #10 x = 1;
        #10 x = 0;
        #10 x = 1;  // detect again

        // Finish simulation
        #20;
        $finish;
    end

    // Monitor values
    initial begin
        $monitor("Time = %0t | x = %b | y = %b", $time, x, y);
    end

endmodule