`timescale 1ns/1ns

module counter (
            clk_i,
            rst_n_i,
            count_o
            );

input	clk_i,		//Clock signal.
      rst_n_i;		//Asynchronous reset signal. Active low.

output[3:0] count_o;	//Counter's output.

reg [3:0]   count_o;

always @(posedge clk_i or negedge rst_n_i)
   if (!rst_n_i) count_o <=  4'h0;
   else count_o <= count_o + 4'h1;

endmodule
