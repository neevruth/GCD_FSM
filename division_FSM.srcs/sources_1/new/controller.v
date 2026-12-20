`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/20/2026 11:51:18 PM
// Design Name: 
// Module Name: controller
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


module controller(lda,ldb,sel1,sel2,sel_in,done,lt,gt,eq,start,clk);
input lt,gt,eq,start,clk;
output reg lda,ldb,sel1,sel2,sel_in,done;
reg [2:0] state;
parameter s0 = 3'b000, s1 = 3'b001, s2 = 3'b010,s3 = 3'b011,s4 = 3'b100,s5 = 3'b101;

always @(posedge clk) begin 
case(state)
s0 : if(start) state <= s1;
s1 : state <=s2;
s2 : if(lt) state <= s3;
     else if(gt) state <=s4;
     else if(eq) state <= s5;
 s3 : if(lt) state <= s3 ;
      else if(gt) state <= s4;
      else if(eq) state <= s5;
 s4 : if(lt) state <= s3;
      else if(gt) state <= s4;
      else if(eq) state <= s5;
 s5 : if(done) state <= s5;
 default : state <= s0;
 endcase
 end
 
 always @(*)begin 
 case(state) 
 s0 : begin sel_in = 0; lda =1 ; ldb = 0; done =0; end 
 s1 : begin sel_in =0 ; lda =0 ; ldb =1 ; end
 s2 :  if(eq) begin done =1; lda =0 ; ldb =0; end
            else if(lt) begin sel1 =0; sel2 = 1; sel_in =1; 
                       #1 lda = 0; ldb = 1; end
            else if(gt) begin sel1 = 1; sel2 =0 ;sel_in =1;
            #1 lda =1 ; ldb =0; end 
 s3 : if(eq)  begin done =1; lda =0 ; ldb =0; end
        else if(lt) begin sel1 =0; sel2 = 1; sel_in =1; 
                       #1 lda = 0; ldb = 1; end
            else if(gt) begin sel1 = 1; sel2 =0 ;sel_in =1;
            #1 lda =1 ; ldb =0; end 
            
 s4 : if(eq)  begin done =1; lda =0 ; ldb =0; end
       else if(lt) begin sel1 =0; sel2 = 1; sel_in =1; 
                       #1 lda = 0; ldb = 1; end
            else if(gt) begin sel1 = 1; sel2 =0 ;sel_in =1;
            #1 lda =1 ; ldb =0; end 
 s5 : begin #1 done = 1; lda =0; ldb =0; sel1 =0; sel2 = 0; end
 default : begin lda =0 ; ldb =0 ; end 
 endcase 
 end                          
endmodule
