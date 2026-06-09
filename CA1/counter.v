module counter(input clk,srst,ld,cen,output cout,output reg [3:0]out);
always@(posedge clk)begin
	if(srst)
		out<=0;
	else if(ld)
	   out<=4'b0001;
	else if(cen)
		out<=out+1;



	end

assign cout=out[3]&out[2]&out[1]&out[0];
endmodule
