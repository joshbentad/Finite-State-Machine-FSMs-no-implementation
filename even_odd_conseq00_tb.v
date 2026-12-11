`timescale 1ns / 1ps

module even_odd_conseq00_tb;

    // Inputs
    reg clk;
    reg reset;
    reg x;

    // Outputs
    wire y;

    // Instantiate the Unit Under Test (UUT)
    even_odd_conseq00 uut (
        .clk(clk),
        .reset(reset),
        .x(x),
        .y(y)
    );

    // Clock generation: 10ns period (5ns high, 5ns low)
    always #5 clk = ~clk;

    initial begin
        // Initialize Inputs
        clk = 0;
        reset = 1;
        x = 0;

        // Hold reset active for 20ns
        #20;
        reset = 0;
        @(posedge clk);

        // Test Path 1: Navigate to S4 (where y = 1)
        // Transition: S0 -> (x=0) -> S2 -> (x=0) -> S3 -> (x=1) -> S4
        x = 0; @(posedge clk); // S0 -> S2
        x = 0; @(posedge clk); // S2 -> S3
        x = 1; @(posedge clk); // S3 -> S4 (y should be 1 here)

        // Test behavior while in S4:
        x = 0; @(posedge clk); // S4 -> S4 (y stays 1)
        x = 1; @(posedge clk); // S4 -> S3 (y drops back to 0)

        // Reset to test an alternate path
        reset = 1; 
        #10;
        reset = 0; 
        @(negedge clk);

        // Test Path 2: Alternate route to S4
        // Transition: S0 -> (x=1) -> S1 -> (x=0) -> S5 -> (x=0) -> S4
        x = 1; @(posedge clk); // S0 -> S1
        x = 0; @(posedge clk); // S1 -> S5
        x = 0; @(posedge clk); // S5 -> S4 (y should be 1 here)

        // Finish simulation
        #50;
        $finish;
    end

    // Monitor console output to track states and output
    initial begin
        $monitor("Time = %0t ns | reset = %b | x = %b | y = %b | current_state = %0d", 
                 $time, reset, x, y, uut.current_state);
    end

endmodule
