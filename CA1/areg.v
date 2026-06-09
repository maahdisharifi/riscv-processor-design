module Areg(input clk,ldA,srst,input [9:0] ain,output reg [9:0] aout);
	always@(posedge clk)begin
		if(srst)
			aout<=0;
		else if(ldA)
			aout<=ain;


	end




endmodule
