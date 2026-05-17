`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 05/19/2025 05:16:24 PM
// Design Name: 
// Module Name: pc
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


module pc(
  input clk, rst,
  input [31:0] address,
  output  [31:0] pcout
    );
    reg [31 :0] pcmem;
    always@ (posedge clk) begin
    if(!rst) begin
     pcmem <= 32'b0;
    end
    else begin
    pcmem<=address; 
    end  
    end
    assign pcout=pcmem;
endmodule
