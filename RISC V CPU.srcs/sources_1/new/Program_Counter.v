`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 10/01/2025 09:47:08 PM
// Design Name: 
// Module Name: Program_Counter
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
module Program_Counter(
    input clk,
    input rst,                
    input [31:0] PC_in,
    output reg [31:0] PC_out
);
    always @(posedge clk) 
	begin
        if (rst) 
		PC_out <= 32'b0;
        else 
		PC_out <= PC_in;
    	end
endmodule