module pcSrcMux(input [31:0] in1,in2,in3, input[1:0] pcSrc,output reg [31:0] out);
always@(in1,in2,in3,pcSrc)begin
	out=0;
	if(pcSrc==0)
		out=in1;
	if(pcSrc==1)
		out=in2;
	if(pcSrc==2)
		out =in3;



end




endmodule
