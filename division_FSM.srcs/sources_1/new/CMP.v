`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/20/2026 08:40:01 PM
// Design Name: 
// Module Name: CMP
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


module CMP(lt,gt,eq,aout,bout);
input [15:0]aout,bout;
output lt,gt,eq;
assign lt = aout < bout;
assign gt = aout > bout;
assign eq = aout == bout;
endmodule
