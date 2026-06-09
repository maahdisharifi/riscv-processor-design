module aluIn2Mux(input [31:0] in1,in2,input aluSrc,output reg [31:0] out);
always@(in1,in2,aluSrc)begin
	if(aluSrc)
		out=in2;
	else
		out=in1;



end




endmodule
