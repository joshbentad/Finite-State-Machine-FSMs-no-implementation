`timescale 1ns / 1ps

module dual_sequence_detector (
    clk,
    reset,
    x,
    y
);

    input clk;
    input reset;
    input x;
    output y;

    reg y;
    reg [2:0] current_state, state_next;

    // 6 States (S0 to S5)
    parameter S0 = 0; // Idle / Reset
    parameter S1 = 1; // Saw '0'
    parameter S2 = 2; // Saw '01'
    parameter S3 = 3; // Saw '1'
    parameter S4 = 4; // Saw '10'
    parameter S5 = 5; // Saw '100'


    always @(posedge clk or posedge reset) begin
        if (reset)
            current_state <= S0;
        else
            current_state <= state_next;
    end

  
    always @(*) begin
        state_next = current_state;
        y = 1'b0;

        case (current_state)
            S0: begin
                if (x) begin state_next = S3; y = 1'b0; end 
                else   begin state_next = S1; y = 1'b0; end 
            end
            S1: begin
                if (x) begin state_next = S2; y = 1'b0; end 
                else   begin state_next = S1; y = 1'b0; end 
            end
            S2: begin
                if (x) begin state_next = S3; y = 1'b0; end 
                else   begin state_next = S1; y = 1'b1; end 
            end
            S3: begin
                if (x) begin state_next = S3; y = 1'b0; end 
                else   begin state_next = S4; y = 1'b0; end 
            end
            S4: begin
                if (x) begin state_next = S3; y = 1'b0; end 
                else   begin state_next = S5; y = 1'b0; end 
            end
            S5: begin
                if (x) begin state_next = S3; y = 1'b1; end 
                else   begin state_next = S1; y = 1'b0; end 
            end
            default: begin
                state_next = S0;
                y = 1'b0;
            end
        endcase
    end

endmodule
