`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 05/19/2025 06:03:15 PM
// Design Name: 
// Module Name: 2x1Mux
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////
module mux2x1( input [31:0] a, 
input[31:0] b, 
input sel, 
 output reg [31:0] out);
  always @ (*) begin
    if (sel==0)
      out = a;
    else
      out = b;
    end
endmodule


