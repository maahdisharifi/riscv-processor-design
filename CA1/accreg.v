module accreg(input clk,ldacc,srst,input [10:0] in,output reg [10:0] out);
	always@(posedge clk)begin
		if(srst)
			out<=0;
		else if(ldacc)
			out<=in;


	end




endmodule
