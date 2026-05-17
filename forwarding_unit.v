`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 06/15/2025 08:33:06 PM
// Design Name: 
// Module Name: forwarding_unit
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




module ForwardingUnit(
    input [4:0] rs1_ex,
    input [4:0] rs2_ex,
    input [4:0] mem_rd,
    input [4:0] wb_rd,
    input mem_reg_write,
    input wb_reg_write,
    output reg [1:0] forwardA,
    output reg [1:0] forwardB
);

    always @(*) begin
        // ForwardA
        if ((rs1_ex != 0) && (rs1_ex == mem_rd) && mem_reg_write)
            forwardA = 2'b10; // Forward from MEM stage
        else if ((rs1_ex != 0) && (rs1_ex == wb_rd) && wb_reg_write)
            forwardA = 2'b01; // Forward from WB stage
        else
            forwardA = 2'b00; // No forwarding
        
        // ForwardB
        if ((rs2_ex != 0) && (rs2_ex == mem_rd) && mem_reg_write)
            forwardB = 2'b10; // Forward from MEM stage
        else if ((rs2_ex != 0) && (rs2_ex == wb_rd) && wb_reg_write)
            forwardB = 2'b01; // Forward from WB stage
        else
            forwardB = 2'b00; // No forwarding
    end
endmodule
