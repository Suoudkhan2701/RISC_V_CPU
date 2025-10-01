`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 10/01/2025 10:10:25 PM
// Design Name: 
// Module Name: tb_top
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
`timescale 1ns/1ps

module tb_top;

  reg clk;
  reg reset;

  // Instantiate CPU
  top uut (
    .clk(clk),
    .reset(reset)
  );

  // Clock: 10 time unit period
  initial clk = 0;
  always #5 clk = ~clk;

  // Reset and simulation control
  initial begin
    reset = 1;
    #10;
    reset = 0;

    #1000; // Run simulation for 1000 time units
    $finish;
  end

  // Monitor PC and instruction
  initial begin
    $monitor("Time=%0t | PC=%h | Instr=%h", $time, uut.PC_top, uut.instruction_top);
  end

endmodule