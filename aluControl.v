`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 06/04/2025 07:40:51 PM
// Design Name: 
// Module Name: aluControl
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
module aluControl(
input func7,
input [2:0] funct3,
input [1:0] aluOp,
output reg [3:0] aluCtrl
);
always@ (aluOp or func7 or funct3) begin
    case({aluOp, func7, funct3})
       //R Types
    6'b10_0_000: aluCtrl <= 4'b0000; 
    6'b10_1_000: aluCtrl <= 4'b0001; 
      6'b10_0_100: aluCtrl <= 4'b0010; 
    6'b10_0_110: aluCtrl <= 4'b0011; 
    6'b10_0_111: aluCtrl <= 4'b0100; 
    6'b10_0_001: aluCtrl <= 4'b0101;
     6'b10_0_101: aluCtrl <= 4'b0110; 
     6'b10_1_101: aluCtrl <= 4'b0111; 
    6'b10_0_010: aluCtrl <= 4'b1000; 
     6'b10_0_011: aluCtrl <= 4'b1001; 
        //I Types
    6'b11_0_000: aluCtrl <= 4'b0000; 
     6'b11_0_100: aluCtrl <= 4'b0010; 
    6'b11_0_110: aluCtrl <= 4'b0011; 
     6'b11_0_111: aluCtrl <= 4'b0100;
    6'b11_0_001: aluCtrl <= 4'b0101; 
    6'b11_0_101: aluCtrl <= 4'b0110; 
    6'b11_1_101: aluCtrl <= 4'b0111; 
      6'b11_0_010: aluCtrl <= 4'b1000; 
    6'b11_0_011: aluCtrl <= 4'b1001; 
      //LnS TYPEs
    6'b00_0_000: aluCtrl <= 4'b0000; 
    6'b00_0_001: aluCtrl <= 4'b0000; 
     6'b00_0_010: aluCtrl <= 4'b0000; 
      //B Types
    6'b01_0_000: aluCtrl <= 4'b1010; 
    6'b01_0_001: aluCtrl <= 4'b1011; 
    6'b01_0_100: aluCtrl <= 4'b1100; 
      6'b01_0_101: aluCtrl <= 4'b1101; 
    6'b01_0_110: aluCtrl <= 4'b1110; 
    6'b01_0_111: aluCtrl <= 4'b1111;  
 endcase
 end
endmodule