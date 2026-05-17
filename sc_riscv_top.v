`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 06/14/2025 02:58:11 PM
// Design Name: 
// Module Name: sc_riscv_top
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

module sc_riscv_top;

    reg clk;
    reg reset;

    sc_riscv_datapath uut (
        .clk(clk),
        .reset(reset)
    );
    
    
endmodule
