module inst_oldpc_regs(input clk,rst,writeEn,input [31:0] pc,inst,output reg [31:0] oldpc,instOut);
	always@(posedge clk,posedge rst)begin
		/*if(rst)begin
		oldpc<=0;
		instOut<=0;
		
		end*/
		if(writeEn)begin
		oldpc<=pc;
		instOut<=inst;
		
		end
		

	end
		









endmodule
