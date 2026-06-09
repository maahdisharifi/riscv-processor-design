module aluSrcBMux(input[31:0] in1,in2,in3 ,input[1:0] aluSrcB,output reg[31:0] out);
	always@(*)begin
		out =0;
		if(aluSrcB==0) out=in1;
		else if(aluSrcB==1) out=in2;
		else if(aluSrcB==2) out=in3;




	end







endmodule
