module writeDataRF_mux(input [31:0] in1,in2,in3,in4 ,input [1:0] WDRFS,output reg [31:0] out);
always@(in1,in2,in3,in4,WDRFS)begin
	out=0;
	if(WDRFS==0)
		out=in1;
	else if(WDRFS==1)
		out=in2;
	else if(WDRFS==2)
		out=in3;
	else if(WDRFS==3)
		out=in4;
	



end
endmodule