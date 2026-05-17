`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 06/13/2025 08:50:34 PM
// Design Name: 
// Module Name: riscv_tb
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

module sc_riscv_tb;
  reg clk;
  reg reset;
  
  // IF Stage
  wire [31:0] pc_out;
  wire [31:0] instr_if;
  
  // ID Stage
  wire [31:0] instr_id;
  wire [31:0] rs1_D, rs2_D;
  wire [31:0] imm_out_id;
  
  // EX Stage
  wire [31:0] alu_result_ex;
  wire [31:0] rs1_data_ex, rs2_data_ex;
  
  // MEM Stage
  wire [31:0] alu_result_mem;
  wire [31:0] read_data_mem;
  
  // WB Stage
  wire [31:0] write_data_wb;
  
  // Control Signals
  wire stall;
  wire [1:0] forwardA, forwardB;

  sc_riscv_datapath dut (
    .clk(clk),
    .reset(reset)
  );

  // Assign internal signals to testbench wires
  assign pc_out = dut.pc_out;
  assign instr_if = dut.instr;
  assign instr_id = dut.instr_id;
  assign rs1_D = dut.rs1_data;
  assign rs2_D = dut.rs2_data;
  assign imm_out_id = dut.imm_out_id;
  assign alu_result_ex = dut.alu_result_ex;
  assign rs1_data_ex = dut.rs1_data_ex;
  assign rs2_data_ex = dut.rs2_data_ex;
  assign alu_result_mem = dut.alu_result_mem;
  assign read_data_mem = dut.read_data_mem;
  assign write_data_wb = dut.write_data_wb;
  assign stall = dut.stall;
  assign forwardA = dut.forwardA;
  assign forwardB = dut.forwardB;

  always #5 clk = ~clk;
  
  initial begin
    
    clk = 1;
    reset = 0; 
    #20;
    reset = 1; 
    
    // Run for enough cycles to see pipeline behavior
    #200;
    $finish;
  end
  

endmodule