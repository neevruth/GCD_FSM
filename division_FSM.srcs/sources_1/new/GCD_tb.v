`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/20/2026 09:06:07 PM
// Design Name: 
// Module Name: GCD_tb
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


module GCD_tb();
reg [15:0] data_in;
reg clk,start;
wire done;
wire [15:0] A,B;
assign A = G.aout;
assign B = G.bout;
GCD G(lda,ldb,data_in,sel1,sel2,sel_in,lt,gt,eq,clk);
controller C(lda,ldb,sel1,sel2,sel_in,done,lt,gt,eq,start,clk);


initial begin 
start = 1'b0;
clk = 1'b0;
#3 start = 1'b1;
#500 $finish;
end

always #5 clk = ~clk;
initial 
begin 
#13 data_in = 143;
#10 data_in = 78;
end 

initial 
begin
$monitor ($time,"%d %b %d",G.sub_out,done,G.aout);
$dumpfile("GCD.vcd");
$dumpvars(0,GCD_tb);
end
endmodule
