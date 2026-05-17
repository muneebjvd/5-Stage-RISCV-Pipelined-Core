`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 05/19/2025 05:42:50 PM
// Design Name: 
// Module Name: regfile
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
module regfile(
    input clk,
    input rst,
    input [4:0] rs_1,
    input [4:0] rs_2,
    input [4:0] rd_addr,       
    input [31:0] din,
    input reg_wr,
    output [31:0] rs_1_d,
    output [31:0] rs_2_d
);

    reg [31:0] regs [0:31];
    integer i;
    assign rs_1_d = regs[rs_1];
    assign rs_2_d = regs[rs_2];
    always @(posedge clk or negedge rst) begin
        if (!rst) begin                        
            for (i = 0; i < 32; i = i + 1) begin
                regs[i] <= i; 
            end
            regs[0]<= 32'd0;
        end 
        else if (reg_wr && (rd_addr != 5'b0)) begin
            regs[rd_addr] <= din;
        end
    end

endmodule
