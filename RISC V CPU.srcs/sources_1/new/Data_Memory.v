`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 10/01/2025 09:55:36 PM
// Design Name: 
// Module Name: Data_Memory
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
module Data_Memory(input clk,
                   input reset,
                   input MemWrite,
                   input MemRead,
                   input[31:0] read_address,
                   input[31:0] Write_data,
                   output[31:0] MemData_out);
  reg [31:0] D_Memory [63:0];
  integer k;
  
  always @(posedge clk or posedge reset)
    begin
      if (reset)
        begin
          for(k=0; k<64; k=k+1)begin
            D_Memory[k] <= 32'b00;
          end
        end
      else if(MemWrite) begin
        D_Memory[read_address[5:0] >> 2] <= Write_data;
      end
    end
  assign MemData_out = (MemRead) ? D_Memory[read_address >> 2] : 32'b00;
endmodule
