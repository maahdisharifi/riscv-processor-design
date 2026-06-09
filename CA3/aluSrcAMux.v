module aluSrcAMux(input[31:0] in1,in2,in3 ,input[1:0] aluSrcA,output reg[31:0] out);
	always@(*)begin
		out =0;
		if(aluSrcA==0) out=in1;
		else if(aluSrcA==1) out=in2;
		else if(aluSrcA==2) out=in3;




	end







endmodule
