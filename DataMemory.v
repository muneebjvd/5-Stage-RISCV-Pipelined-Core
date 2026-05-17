`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 06/03/2025 09:57:39 AM
// Design Name: 
// Module Name: DataMemory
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



module DataMemory(
    input clk,
    input rst,
    input MemRead,
    input MemWrite,
    input [2:0] funct3,
    input [31:0] addr,
    input [31:0] write_data,
    output reg [31:0] read_data
);
    reg [7:0] DM [0:1023];
    integer i;
    
    always @(posedge clk or negedge rst) begin
        if (!rst) begin
            for (i = 0; i < 1024; i = i + 1)
                DM[i] <= i[7:0];
        end
        else begin
            if (MemWrite) begin
                case (funct3)
        3'b000: DM[addr] <= write_data[7:0];
                3'b001: begin
                  DM[addr]   <= write_data[7:0];
                  DM[addr+1] <= write_data[15:8];
                    end
                    3'b010: begin
                  DM[addr]   <= write_data[7:0];
                   DM[addr+1] <= write_data[15:8];
                  DM[addr+2] <= write_data[23:16];
                  DM[addr+3] <= write_data[31:24];
              end
             endcase
           end
          end
         end
    
    always @(*) begin
        if (MemRead) begin
          case (funct3)
         3'b000: read_data = {24'b0, DM[addr]};
         3'b001: read_data = {16'b0, DM[addr+1], DM[addr]};
         3'b010: read_data = {DM[addr+3], DM[addr+2], DM[addr+1], DM[addr]};
           default: read_data = 32'b0;
            endcase
           end
        else begin
            read_data = 32'b0;
     end
    end
endmodule
