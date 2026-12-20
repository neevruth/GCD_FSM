`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/20/2026 08:23:29 PM
// Design Name: 
// Module Name: GCD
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


module GCD(lda,ldb,data_in,sel1,sel2,sel_in,lt,gt,eq,clk);
input sel1,sel2,sel_in,clk,lda,ldb;
input [15:0] data_in;
output lt,gt,eq;

wire [15:0] aout,bout,sub_out,X,Y,bus;


MUX mux3(bus,sub_out,data_in,sel_in);
MUX mux1(X,aout,bout,sel1);
MUX mux2(Y,aout,bout,sel2);

pipo P(aout,bus,lda,clk);
pipo Q(bout,bus,ldb,clk);

CMP C(lt,gt,eq,aout,bout);
SUB S(sub_out,X,Y);

endmodule
