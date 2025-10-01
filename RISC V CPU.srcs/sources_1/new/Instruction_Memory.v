`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 10/01/2025 09:49:04 PM
// Design Name: 
// Module Name: Instruction_Memory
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
module Instruction_Memory(input clk,
                       input reset,
                       input [31:0] read_address,
                       output reg [31:0] instruction_out);
  reg [31:0] I_Mem[63:0];
  integer k;
  
  initial begin
      I_Mem[0]=32'b00000000000000000000000000000000;
      I_Mem[4]=32'b0000000_11001_10000_000_01101_0110011;
      I_Mem[8]=32'b0100000_00011_01000_000_00101_0110011;
      I_Mem[12]=32'b0000000_00001_00010_111_00001_0110011;
      I_Mem[16]=32'b0000000_00001_00011_110_00100_0110011;
      
      I_Mem[20]=32'b000000000011_10101_000_10110_0010011;
      I_Mem[24]=32'b000000000001_01000_110_01001_0010011;
      
      I_Mem[28]=32'b000000001111_00101_010_01000_0000011;
      I_Mem[32]=32'b000000000011_00011_010_01001_0000011;
      
      I_Mem[36]=32'b0000000_01111_00101_010_01100_0100011;
      I_Mem[40]=32'b0000000_01110_00110_010_01010_0100011;
      
      I_Mem[44]=32'h00948663;
  end
  
  always @(posedge clk or  posedge reset)
    begin
//       if(reset)
//         begin
//           for (k=0;k<64;k=k+1)begin
//             I_Mem[k]<=32'b00;
//           end
//         end
//           else
            instruction_out<=I_Mem[read_address >> 2];
    end 
endmodule