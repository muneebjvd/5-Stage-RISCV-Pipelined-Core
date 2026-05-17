`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 06/13/2025 08:44:03 PM
// Design Name: 
// Module Name: sc_riscv_datapath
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


module sc_riscv_datapath (
    input clk,
    input reset
);

    // IF Stage Signals
    wire [31:0] pc_in, pc_out, instr, pc_plus_4_if;
    
    // ID Stage Signals
    wire [31:0] instr_id, pc_plus_4_id;
    wire [31:0] rs1_data, rs2_data, imm_out_id;
    wire [1:0] alu_op_id;
    wire reg_write_id, mem_to_reg_id, mem_read_id, mem_write_id, alu_src_id, branch_id;
    
    // EX Stage Signals
    wire [31:0] rs1_data_ex, rs2_data_ex, imm_out_ex, pc_plus_4_ex;
    wire [4:0] rd_addr_ex;
    wire [3:0] alu_ctrl_ex;
    wire [1:0] alu_op_ex;
    wire reg_write_ex, mem_to_reg_ex, mem_read_ex, mem_write_ex, alu_src_ex, branch_ex;
    wire [31:0] alu_result_ex, alu_input2_ex;
    wire zero_ex;
    
    // MEM Stage Signals
    wire [31:0] alu_result_mem, rs2_data_mem, pc_plus_4_mem;
    wire [4:0] rd_addr_mem;
    wire reg_write_mem, mem_to_reg_mem, mem_read_mem, mem_write_mem, branch_mem, zero_mem;
    wire [31:0] read_data_mem;
    
    // WB Stage Signals
    wire [31:0] alu_result_wb, read_data_wb, pc_plus_4_wb;
    wire [4:0] rd_addr_wb;
    wire reg_write_wb, mem_to_reg_wb;
    wire [31:0] write_data_wb;
    
    // Control Signals
    wire pcsrc;
    
    // Hazard Detection Unit
    wire stall;
    
    // Forwarding Unit
    wire [1:0] forwardA, forwardB;
    
    // IF Stage
    pc pc1(
        .clk(clk),
        .rst(reset | stall),
        .address(pc_in),
        .pcout(pc_out)
    );
    
    instrctionmem im1(
        .pc(pc_out),
        .instruction(instr)
    );
    
    Adder ad1(
        .in(pc_out),
        .out(pc_plus_4_if)
    );
    
    IF_ID_Register if_id(
        .clk(clk),
        .reset(reset | stall),
        .instr_in(instr),
        .pc_plus_4_in(pc_plus_4_if),
        .instr_out(instr_id),
        .pc_plus_4_out(pc_plus_4_id)
    );
    
    // ID Stage
    regfile rf1(
        .clk(clk),
        .rst(reset),
        .rs_1(instr_id[19:15]),
        .rs_2(instr_id[24:20]),
        .rd_addr(rd_addr_wb),
        .din(write_data_wb),
        .reg_wr(reg_write_wb),
        .rs_1_d(rs1_data),
        .rs_2_d(rs2_data)
    );
    
    imemgen ig1(
        .instr(instr_id),
        .imm(imm_out_id)
    );
    
    controlUnit cu1(
        .opcode(instr_id[6:0]),
        .aluOp(alu_op_id),
        .branch(branch_id),
        .memtoread(mem_read_id),
        .memtoreg(mem_to_reg_id),
        .memtowrite(mem_write_id),
        .regwrite(reg_write_id),
        .pcsrc(pcsrc),      
        .aluSrc(alu_src_id)
    );
    
    HazardDetectionUnit hdu(
        .rs1(instr_id[19:15]),
        .rs2(instr_id[24:20]),
        .ex_rd(rd_addr_ex),
        .ex_mem_read(mem_read_ex),
        .stall(stall)
    );
    
    ID_EX_Register id_ex(
        .clk(clk),
        .reset(reset),
        .rs1_data_in(rs1_data),
        .rs2_data_in(rs2_data),
        .imm_in(imm_out_id),
        .pc_plus_4_in(pc_plus_4_id),
        .rd_addr_in(instr_id[11:7]),
        .alu_ctrl_in(alu_ctrl_ex), // Will be updated by ALU Control
        .alu_op_in(alu_op_id),
        .reg_write_in(reg_write_id),
        .mem_to_reg_in(mem_to_reg_id),
        .mem_read_in(mem_read_id),
        .mem_write_in(mem_write_id),
        .alu_src_in(alu_src_id),
        .branch_in(branch_id),
        .rs1_data_out(rs1_data_ex),
        .rs2_data_out(rs2_data_ex),
        .imm_out(imm_out_ex),
        .pc_plus_4_out(pc_plus_4_ex),
        .rd_addr_out(rd_addr_ex),
        .alu_ctrl_out(alu_ctrl_ex),
        .alu_op_out(alu_op_ex),
        .reg_write_out(reg_write_ex),
        .mem_to_reg_out(mem_to_reg_ex),
        .mem_read_out(mem_read_ex),
        .mem_write_out(mem_write_ex),
        .alu_src_out(alu_src_ex),
        .branch_out(branch_ex)
    );
    
    // EX Stage
    aluControl ac1(
        .func7(instr_id[30]),
        .funct3(instr_id[14:12]),
        .aluOp(alu_op_ex),
        .aluCtrl(alu_ctrl_ex)
    );
    
    ForwardingUnit fu(
        .rs1_ex(instr_id[19:15]),
        .rs2_ex(instr_id[24:20]),
        .mem_rd(rd_addr_mem),
        .wb_rd(rd_addr_wb),
        .mem_reg_write(reg_write_mem),
        .wb_reg_write(reg_write_wb),
        .forwardA(forwardA),
        .forwardB(forwardB)
    );
    
    mux3x1 forwardA_mux(
        .a(rs1_data_ex),
        .b(alu_result_mem),
        .c(write_data_wb),
        .sel(forwardA),
        .out(alu_input1_ex)
    );
    
    mux3x1 forwardB_mux(
        .a(rs2_data_ex),
        .b(alu_result_mem),
        .c(write_data_wb),
        .sel(forwardB),
        .out(forwardB_out)
    );
    
    mux2x1 mux1(
        .a(forwardB_out),
        .b(imm_out_ex),
        .sel(alu_src_ex),
        .out(alu_input2_ex)
    );
    
    alu alu1(
        .in1(alu_input1_ex),
        .in2(alu_input2_ex),
        .ctrl(alu_ctrl_ex),
        .out(alu_result_ex),
        .z(zero_ex)
    );
    
    shiftLeft sl1(
        .inp(imm_out_ex),
        .out(branch_offset_ex)
    );
    
    EX_MEM_Register ex_mem(
        .clk(clk),
        .reset(reset),
        .alu_result_in(alu_result_ex),
        .rs2_data_in(forwardB_out),
        .pc_plus_4_in(pc_plus_4_ex),
        .rd_addr_in(rd_addr_ex),
        .reg_write_in(reg_write_ex),
        .mem_to_reg_in(mem_to_reg_ex),
        .mem_read_in(mem_read_ex),
        .mem_write_in(mem_write_ex),
        .branch_in(branch_ex),
        .zero_in(zero_ex),
        .alu_result_out(alu_result_mem),
        .rs2_data_out(rs2_data_mem),
        .pc_plus_4_out(pc_plus_4_mem),
        .rd_addr_out(rd_addr_mem),
        .reg_write_out(reg_write_mem),
        .mem_to_reg_out(mem_to_reg_mem),
        .mem_read_out(mem_read_mem),
        .mem_write_out(mem_write_mem),
        .branch_out(branch_mem),
        .zero_out(zero_mem)
    );
    
    // MEM Stage
    DataMemory dm1(
        .clk(clk),
        .rst(reset),
        .MemRead(mem_read_mem),
        .MemWrite(mem_write_mem),
        .funct3(instr_id[14:12]),
        .addr(alu_result_mem),
        .write_data(rs2_data_mem),
        .read_data(read_data_mem)
    );
    
    MEM_WB_Register mem_wb(
        .clk(clk),
        .reset(reset),
        .alu_result_in(alu_result_mem),
        .read_data_in(read_data_mem),
        .pc_plus_4_in(pc_plus_4_mem),
        .rd_addr_in(rd_addr_mem),
        .reg_write_in(reg_write_mem),
        .mem_to_reg_in(mem_to_reg_mem),
        .alu_result_out(alu_result_wb),
        .read_data_out(read_data_wb),
        .pc_plus_4_out(pc_plus_4_wb),
        .rd_addr_out(rd_addr_wb),
        .reg_write_out(reg_write_wb),
        .mem_to_reg_out(mem_to_reg_wb)
    );
    
    // WB Stage
    mux2x1 mux2(
        .a(alu_result_wb),
        .b(read_data_wb),
        .sel(mem_to_reg_wb),
        .out(write_data_wb)
    );
    
    // Branch Handling
    assign pcsrc = branch_mem & zero_mem;
    
    mux2x1 mux3(
        .a(pc_plus_4_if),
        .b(alu_result_mem), // Branch target calculated in EX stage
        .sel(pcsrc),
        .out(pc_in)
    );
    
endmodule
