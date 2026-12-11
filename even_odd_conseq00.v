`timescale 1ns / 1ps

module even_odd_conseq00(clk, reset, x, y);
input clk, reset, x;
output wire y;

parameter S0 = 0;
parameter S1 = 1;
parameter S2 = 2;
parameter S3 = 3;
parameter S4 = 4;
parameter S5 = 5;

reg [2:0] current_state, next_state;

assign y = (current_state == S4);

always @(posedge clk or posedge reset) begin
    if(reset)
        current_state <= S0;
    else
    current_state <= next_state;
  end

always @(*) begin
    next_state = current_state;
    case (current_state)
    S0: next_state = (x) ? S1:S2;
    S1: next_state = (x) ? S0 : S5;
            S2: next_state = (x) ? S1 : S3;
            S3: next_state = (x) ? S4 : S3;
            S4: next_state = (x) ? S3 : S4;
            S5: next_state = (x) ? S0 : S4;
default: next_state = S0;
    endcase
   end
endmodule