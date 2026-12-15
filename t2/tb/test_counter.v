`timescale 1ns/1ps

module test_counter ();

reg clk, rst_n;

wire [3:0] count;

counter ICOUNTER(
.clk_i(clk),
.rst_n_i(rst_n),
.count_o(count)
);

//Generador de rellotge
// clock = 1GHz
always #0.5 clk = !clk;

initial begin
  clk <= 1'b0;
  rst_n <= 1'b0;
  #20 rst_n <= 1'b1;      
  #1000 $finish();        
end

 
endmodule
