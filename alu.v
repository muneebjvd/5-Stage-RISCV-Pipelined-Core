`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 05/19/2025 07:11:27 PM
// Design Name: 
// Module Name: alu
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
    module alu(
input [31:0] in1,in2,
input [3:0] ctrl,
output reg [31:0] out,
output reg z
 );
    always@(*) begin
     case (ctrl)
4'b0000: out = in1+in2; 
4'b0001: out = in1-in2;
4'b0010: out = in1^in2; 
4'b0011: out = in1|in2; 
4'b0100: out = in1&in2; 
4'b0101: out = in1<<in2;  
4'b0110: out = in1>>in2; 
4'b0111: out = in1>>>in2; 
4'b1000: out = (in1<in2)?32'd1:32'd0; 
4'b1001: out = (in1<in2)?32'd1:32'd0;  
4'b1010: z= (in1==in2); 
4'b1011: z= (in1!=in2); 
4'b1100: z= (in1<in2); 
4'b1101: z= (in1>=in2); 
4'b1110: z= (in1<in2);  
4'b1111: z= (in1>=in2); 
    default: begin out = 32'b0; 
     z = 1'b0;
   end
 endcase
 end
endmodule

