`timescale 1ns / 1ps

module conseq_sequence_tb;

    reg clk;
    reg reset;
    reg x;
    wire y;

    // Instantiate the Unit Under Test (UUT)
    conseq_sequence uut (
        .clk(clk),
        .reset(reset),
        .x(x),
        .y(y)
    );

   
    always #5 clk = ~clk;

    initial begin
       
        clk = 0;
        reset = 1;
        x = 0;

     
        #20;
        reset = 0;
        @(posedge clk);

        
        x = 1; @(posedge clk); 
        x = 1; @(posedge clk); 
        x = 1; @(posedge clk); 
        x = 1; @(posedge clk); 
        x = 0; @(posedge clk); 

       
        x = 0; @(posedge clk); 
        x = 0; @(posedge clk); 
        x = 0; @(posedge clk);
        x = 0; @(posedge clk); 
        x = 1; @(posedge clk); 

    
        #50;
        $finish;
    end

   
    initial begin
        $monitor("Time = %0t ns | reset = %b | x = %b | y = %b | current_state = %0d", 
                 $time, reset, x, y, uut.current_state);
    end

endmodule
