`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 06/15/2025 08:34:07 PM
// Design Name: 
// Module Name: hazard_detection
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


module HazardDetectionUnit(
    input [4:0] rs1,
    input [4:0] rs2,
    input [4:0] ex_rd,
    input ex_mem_read,
    output reg stall
);

    always @(*) begin
        if (ex_mem_read && ((ex_rd == rs1) || (ex_rd == rs2)))
            stall = 1'b1; // Stall the pipeline
        else
            stall = 1'b0; // No stall needed
    end
endmodule