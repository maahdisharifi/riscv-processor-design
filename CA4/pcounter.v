module pcounter(input clk,rst,stall,input [31:0] in,output reg [31:0] out);
	always@(posedge clk,posedge rst)begin
		if(rst)
			out<= 32'b0;
		else if(stall)
			out<=out;
		else
			out<=in;

	end


endmodule
