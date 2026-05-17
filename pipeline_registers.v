`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 06/15/2025 08:29:25 PM
// Design Name: 
// Module Name: pipeline_registers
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

`timescale 1ns / 1ps

module IF_ID_Register(
    input clk, reset,
    input [31:0] instr_in, pc_plus_4_in,
    output reg [31:0] instr_out, pc_plus_4_out
);
    always @(posedge clk or negedge reset) begin
        if (!reset) begin
            instr_out <= 32'b0;
            pc_plus_4_out <= 32'b0;
        end else begin
            instr_out <= instr_in;
            pc_plus_4_out <= pc_plus_4_in;
        end
    end
endmodule

module ID_EX_Register(
    input clk, reset,
    input [31:0] rs1_data_in, rs2_data_in, imm_in, pc_plus_4_in,
    input [4:0] rd_addr_in,
    input [3:0] alu_ctrl_in,
    input [1:0] alu_op_in,
    input reg_write_in, mem_to_reg_in, mem_read_in, mem_write_in, alu_src_in, branch_in,
    output reg [31:0] rs1_data_out, rs2_data_out, imm_out, pc_plus_4_out,
    output reg [4:0] rd_addr_out,
    output reg [3:0] alu_ctrl_out,
    output reg [1:0] alu_op_out,
    output reg reg_write_out, mem_to_reg_out, mem_read_out, mem_write_out, alu_src_out, branch_out
);
    always @(posedge clk or negedge reset) begin
        if (!reset) begin
            rs1_data_out <= 32'b0;
            rs2_data_out <= 32'b0;
            imm_out <= 32'b0;
            pc_plus_4_out <= 32'b0;
            rd_addr_out <= 5'b0;
            alu_ctrl_out <= 4'b0;
            alu_op_out <= 2'b0;
            reg_write_out <= 1'b0;
            mem_to_reg_out <= 1'b0;
            mem_read_out <= 1'b0;
            mem_write_out <= 1'b0;
            alu_src_out <= 1'b0;
            branch_out <= 1'b0;
        end else begin
            rs1_data_out <= rs1_data_in;
            rs2_data_out <= rs2_data_in;
            imm_out <= imm_in;
            pc_plus_4_out <= pc_plus_4_in;
            rd_addr_out <= rd_addr_in;
            alu_ctrl_out <= alu_ctrl_in;
            alu_op_out <= alu_op_in;
            reg_write_out <= reg_write_in;
            mem_to_reg_out <= mem_to_reg_in;
            mem_read_out <= mem_read_in;
            mem_write_out <= mem_write_in;
            alu_src_out <= alu_src_in;
            branch_out <= branch_in;
        end
    end
endmodule

module EX_MEM_Register(
    input clk, reset,
    input [31:0] alu_result_in, rs2_data_in, pc_plus_4_in,
    input [4:0] rd_addr_in,
    input reg_write_in, mem_to_reg_in, mem_read_in, mem_write_in, branch_in, zero_in,
    output reg [31:0] alu_result_out, rs2_data_out, pc_plus_4_out,
    output reg [4:0] rd_addr_out,
    output reg reg_write_out, mem_to_reg_out, mem_read_out, mem_write_out, branch_out, zero_out
);
    always @(posedge clk or negedge reset) begin
        if (!reset) begin
            alu_result_out <= 32'b0;
            rs2_data_out <= 32'b0;
            pc_plus_4_out <= 32'b0;
            rd_addr_out <= 5'b0;
            reg_write_out <= 1'b0;
            mem_to_reg_out <= 1'b0;
            mem_read_out <= 1'b0;
            mem_write_out <= 1'b0;
            branch_out <= 1'b0;
            zero_out <= 1'b0;
        end else begin
            alu_result_out <= alu_result_in;
            rs2_data_out <= rs2_data_in;
            pc_plus_4_out <= pc_plus_4_in;
            rd_addr_out <= rd_addr_in;
            reg_write_out <= reg_write_in;
            mem_to_reg_out <= mem_to_reg_in;
            mem_read_out <= mem_read_in;
            mem_write_out <= mem_write_in;
            branch_out <= branch_in;
            zero_out <= zero_in;
        end
    end
endmodule

module MEM_WB_Register(
    input clk, reset,
    input [31:0] alu_result_in, read_data_in, pc_plus_4_in,
    input [4:0] rd_addr_in,
    input reg_write_in, mem_to_reg_in,
    output reg [31:0] alu_result_out, read_data_out, pc_plus_4_out,
    output reg [4:0] rd_addr_out,
    output reg reg_write_out, mem_to_reg_out
);
    always @(posedge clk or negedge reset) begin
        if (!reset) begin
            alu_result_out <= 32'b0;
            read_data_out <= 32'b0;
            pc_plus_4_out <= 32'b0;
            rd_addr_out <= 5'b0;
            reg_write_out <= 1'b0;
            mem_to_reg_out <= 1'b0;
        end else begin
            alu_result_out <= alu_result_in;
            read_data_out <= read_data_in;
            pc_plus_4_out <= pc_plus_4_in;
            rd_addr_out <= rd_addr_in;
            reg_write_out <= reg_write_in;
            mem_to_reg_out <= mem_to_reg_in;
        end
    end
endmodule
