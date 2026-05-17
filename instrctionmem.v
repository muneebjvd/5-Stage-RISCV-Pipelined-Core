`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 06/03/2025 09:33:38 AM
// Design Name: 
// Module Name: instrctionmem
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

module instrctionmem(
    input [31:0] pc,
    output reg [31:0] instruction
);
    reg [(1024*8) -1: 0] IM;
    integer i;
    initial begin
        // R-type instructions
        IM[0*8 +: 32] = 32'b0000000_00001_00010_000_00011_0110011; // add x3, x2, x1
        IM[4*8 +: 32] = 32'b0100000_00011_00010_000_00100_0110011; // sub x4, x2, x3
        IM[8*8 +: 32] = 32'b0000000_00100_00011_110_00101_0110011; // or x5, x3, x4
        
        // I-type instructions
        IM[12*8 +: 32] = 32'b000000000101_00010_000_00110_0010011; // addi x6, x2, 5
        IM[16*8 +: 32] = 32'b000000000110_00011_111_00111_0010011; // andi x7, x3, 6
        
        // Load/Store instructions
        IM[20*8 +: 32] = 32'b000000000100_00001_010_01000_0000011; // lw x8, 4(x1)
        IM[24*8 +: 32] = 32'b0000000_01000_00010_010_00100_0100011; // sw x8, 4(x2)
        
        // Branch instructions
        IM[28*8 +: 32] = 32'b0000000_00011_00100_000_01000_1100011; // beq x4, x3, 8
        IM[32*8 +: 32] = 32'b0000000_00101_00110_001_01100_1100011; // bne x6, x5, 12
        
        // Fill rest with nops
        for (i = 36; i < 128; i = i + 4)
            IM[i*8 +: 32] = 32'b0000000_00000_00000_000_00000_0010011; // addi x0, x0, 0 (nop)
    end

    always @(*) begin
        instruction = IM[pc*8+:32];
    end
endmodule