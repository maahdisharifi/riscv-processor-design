module aluOut_reg(input clk,rst,input [31:0] in,output reg[31:0] out);
	always@(posedge clk,posedge rst)begin
		if(rst)
			out<=0;

		else out<=in;



	end
	




endmodule
