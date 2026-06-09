
module Qreg(input clk,ldq,srst,input [9:0] in,output reg [9:0] out);
	always@(posedge clk)begin
		if(srst)
			out<=0;
		else if(ldq)
			out<=in;


	end




endmodule