`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 10/01/2025 09:50:09 PM
// Design Name: 
// Module Name: Reg_File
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
module Reg_File(
    input         clk,
    input         reset,       
    input         RegWrite,
    input  [4:0]  Rs1,
    input  [4:0]  Rs2,
    input  [4:0]  Rd,
    input  [31:0] Write_data,
    output [31:0] read_data1,
    output [31:0] read_data2
);
    reg [31:0] Registers [31:0];
  
    initial begin
      Registers[0]=0;
      Registers[1]=4;
      Registers[2]=2;
      Registers[3]=24;
      Registers[4]=4;
      Registers[5]=1;
      Registers[6]=44;
      Registers[7]=4;
      Registers[8]=2;
      Registers[9]=1;
      Registers[10]=23;
      Registers[11]=4;
      Registers[12]=90;
      Registers[13]=10;
      Registers[14]=20;
      Registers[15]=30;
      Registers[16]=40;
      Registers[17]=50;
      Registers[18]=60;
      Registers[19]=70;
      Registers[20]=80;
      Registers[21]=80;
      Registers[22]=90;
      Registers[23]=70;
      Registers[24]=60;
      Registers[25]=65;
      Registers[26]=4;
      Registers[27]=32;
      Registers[28]=12;
      Registers[29]=34;
      Registers[30]=5;
      Registers[31]=10;
      
    end
    integer i;

    always @(posedge clk) begin
//         if (reset) begin
//             for (i = 0; i < 32; i = i + 1) Registers[i] <= 32'b0;
//         end else begin
      begin
          if (RegWrite && (Rd != 5'b0)) Registers[Rd] <= Write_data;
            Registers[0] <= 32'b0; 
        end
    end

    assign read_data1 = (Rs1 == 5'b0) ? 32'b0 : Registers[Rs1];
    assign read_data2 = (Rs2 == 5'b0) ? 32'b0 : Registers[Rs2];
endmodule