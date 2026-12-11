`timescale 1ns / 1ps

module conseq_sequence(clk, reset, x, y);
    input wire clk, reset, x;
    output reg y;

    parameter S0 = 0;
    parameter S1 = 1;
    parameter S2 = 2;
    parameter S3 = 3;
    parameter S4 = 4;
    parameter S5 = 5;
    parameter S6 = 6;

    reg [2:0] current_state, state_next;

    always @(posedge clk or posedge reset) begin
        if(reset)
            current_state <= S0;
        else
            current_state <= state_next;
    end

    always @(*) begin
        state_next = current_state;
        y = 1'b0;

        case (current_state)
            S0: begin
                if (x) begin state_next = S1; y = 1'b0; end
                else   begin state_next = S4; y = 1'b0; end
            end
            S1: begin
                if (x) begin state_next = S2; y = 1'b0; end
                else   begin state_next = S4; y = 1'b0; end
            end
            S2: begin
                if (x) begin state_next = S3; y = 1'b1; end // Saw '111' -> y = 1
                else   begin state_next = S4; y = 1'b0; end
            end
            S3: begin
                if (x) begin state_next = S3; y = 1'b1; end // Overlapping '111...' -> y = 1
                else   begin state_next = S4; y = 1'b0; end
            end
            S4: begin
                if (x) begin state_next = S1; y = 1'b0; end
                else   begin state_next = S5; y = 1'b0; end
            end
            S5: begin
                if (x) begin state_next = S1; y = 1'b0; end
                else   begin state_next = S6; y = 1'b1; end // Saw '000' -> y = 1
            end
            S6: begin
                if (x) begin state_next = S1; y = 1'b0; end
                else   begin state_next = S6; y = 1'b1; end // Overlapping '000...' -> y = 1
            end
            default: begin
                state_next = S0;
                y = 1'b0;
            end
        endcase
    end

endmodule

