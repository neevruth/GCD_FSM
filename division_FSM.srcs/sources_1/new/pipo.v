`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/20/2026 08:39:39 PM
// Design Name: 
// Module Name: pipo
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


module pipo(aout,data_in,lda,clk);
input [15:0]data_in;
input lda,clk;
output reg [15:0]aout;

always @(posedge clk)begin 
if(lda) aout <= data_in;
end
endmodule
