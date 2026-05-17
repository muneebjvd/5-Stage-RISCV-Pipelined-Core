`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 05/19/2025 06:11:58 PM
// Design Name: 
// Module Name: controlUnit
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


module controlUnit(
input [6:0] opcode,
output reg [1:0] aluOp, 
output reg branch, memtoread, memtoreg, memtowrite, regwrite, pcsrc, aluSrc 
    );
    always @(*) begin
       case (opcode) 
       //R type
       7'b0110011:  begin
        aluOp = 2'b10;
        branch= 0;
        memtoread = 0;
        memtoreg = 0;
        memtowrite = 0;
        regwrite = 1;
        pcsrc = 0;
        aluSrc = 0 ;
        end
        // i type
         7'b0010011:  begin
         aluOp = 2'b10;
         branch= 0;
         memtoread = 0;
         memtoreg = 0;
         memtowrite = 0;
         regwrite = 1;
         pcsrc = 0;
         aluSrc = 1 ;
         end
         // load type
         7'b0000011:  begin
         aluOp = 2'b00;
         branch= 0;
         memtoread = 1;
         memtoreg = 1;
         memtowrite = 0;
         regwrite = 1;
         pcsrc = 0;
         aluSrc = 1 ;
         end 
         // store type
         7'b0100011:  begin
         aluOp = 2'b00;
         branch= 0;
         memtoread = 0;
         memtoreg = 0;
         memtowrite = 1;
         regwrite = 0;
         pcsrc = 0;
         aluSrc = 1 ;
         end 
         // branch typr
         7'b1100011:  begin
         aluOp = 2'b01;
         branch= 1;
         memtoread = 0;
         memtoreg = 0;
         memtowrite = 0;
         regwrite = 0;
         pcsrc = 0;
         aluSrc = 0 ;
         end  
         // jump typr
         7'b1100111:  begin
         aluOp = 2'b00;
         branch= 0;
         memtoread = 0;
         memtoreg = 0;
         memtowrite = 0;
         regwrite = 1;
         pcsrc = 1;
         aluSrc = 0 ;
         end         
        endcase
       end      

endmodule
