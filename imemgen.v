`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 06/03/2025 12:38:47 PM
// Design Name: 
// Module Name: imemgen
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


module imemgen(
input [31:0] instr,
output reg [31:0] imm
       );

     wire [6:0] opc = instr[6:0];

    always @(*) begin
     imm = 32'b0;
    case (opc)
7'b0010011,
7'b0000011,
7'b1100111:
   imm = {{20{instr[31]}}, instr[31:20]};
7'b0100011:
    imm = {{20{instr[31]}}, instr[31:25], instr[11:7]};
7'b1100011:
   imm = {{19{instr[31]}}, instr[31], instr[7], instr[30:25], instr[11:8], 1'b0};
7'b1101111:
   imm = {{11{instr[31]}}, instr[31], instr[19:12], instr[20], instr[30:21], 1'b0};
 default:
   imm = 32'b0;
  endcase
  end

endmodule

