module Breg(input clk,ldB,srst,input [9:0] bin,output reg [9:0] bout);
	always@(posedge clk)begin
		if(srst)
			bout<=0;
		else if(ldB)
			bout<=bin;


	end




endmodule
