module pcounter(input clk,rst,pen,input [31:0] in,output reg [31:0] out);
	always@(posedge clk,posedge rst)begin
		if(rst)
			out<= 32'b0;
		else if(pen)
			out<=in;

	end


endmodule
