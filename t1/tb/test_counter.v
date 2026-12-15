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
always #10 clk = !clk;

initial
 begin
  clk <= 1'b0;
  rst_n <= 1'b0;
  #455 rst_n <= 1'b1;
  #4000 $finish();
 end
 
endmodule
