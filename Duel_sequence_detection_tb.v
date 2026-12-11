`timescale 1ns / 1ps

module dual_sequence_detector_tb;

    reg clk;
    reg reset;
    reg x;
    wire y;

    // Instantiate the Unit Under Test (UUT)
    dual_sequence_detector uut (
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

        // Hold reset active
        #20;
        reset = 0;
        @(negedge clk);

        // Explicitly step through test vectors on the negative edge 
        // so inputs are stable well before every positive clock edge.
        
        // Test Sequence 1: 0 -> 1 -> 0 (Should trigger y=1 on the final 0)
        x = 0; @(posedge clk);
        x = 1; @(posedge clk);
        x = 0; @(posedge clk); 

        // Test Sequence 2: 1 -> 0 -> 0 -> 1 (Should trigger y=1 on the final 1)
        x = 1; @(posedge clk);
        x = 0; @(posedge clk);
        x = 0; @(posedge clk);
        x = 1; @(posedge clk); 

        // Return to 0
        x = 0; @(posedge clk);
        x = 0; @(posedge clk);

        // Finish simulation
        #50;
        $finish;
    end

    // Monitor console output
    initial begin
        $monitor("Time = %0t ns | reset = %b | x = %b | y = %b | current_state = %0d", 
                 $time, reset, x, y, uut.current_state);
    end

endmodule
